#!/usr/bin/env raku

=begin comment

Importing into WordPress.com

1. Create a new post in WordPress.com.

2. Enter the title printed by the script.

3. Add a Markdown block by typing /markdown.

4. Copy the contents of the generated .wordpress.md file into that
   block.

5. Preview the article, check its images and formatting, and save it
   as a draft or publish it.  The script prepares the article but does
   not upload it or its images. I couldn't execute a Raku test here
   because Rakudo isn't installed in this environment.

My suggestion for a future version: Add a --publish option using the
WordPress REST API, allowing a Raku program to create a draft directly
on your WordPress.com site. That would eliminate the manual
copy-and-paste step.

=end comment

# Prepare CommonMark text for a WordPress.com Markdown block.
# No external Raku modules required.

sub usage(--> Str) {
    return q:to/USAGE/;
    Usage: markdown-to-wordpress.raku input.md [output.md]

    Creates input.wordpress.md when output.md is omitted.
    Prints the extracted article title for entry into WordPress.
    The original Markdown file is never overwritten.
    USAGE
}

if @*ARGS.elems < 1 or @*ARGS.elems > 2 or @*ARGS[0] eq '--help' {
    print usage();
    exit(@*ARGS.elems == 1 && @*ARGS[0] eq '--help' ?? 0 !! 2);
}

my $source = @*ARGS[0].IO;
unless $source.f && $source.r {
    note "Cannot read input file: $source";
    exit 1;
}

my $target = @*ARGS.elems == 2
    ?? @*ARGS[1].IO
    !! ($source.Str.ends-with('.md')
        ?? $source.Str.substr(0, $source.Str.chars - 3) ~ '.wordpress.md'
        !! $source.Str ~ '.wordpress.md').IO;

if $source.absolute eq $target.absolute {
    note 'Input and output must be different files.';
    exit 1;
}

if $target.e {
    note "Output already exists (refusing to overwrite): $target";
    exit 1;
}

my $content = $source.slurp(:enc<utf8>);
$content = $content.subst("\r\n", "\n", :g).subst("\r", "\n", :g);
$content = $content.subst(/^ \x[FEFF] /, '');
my @lines = $content.lines;
my $title = '';

# Handle simple YAML front matter, without an external YAML parser.
# Only the `title:` field is read; the whole metadata block is removed.
if @lines.elems && @lines[0] eq '---' {
    my $end = Nil;
    for 1 ..^ @lines.elems -> $i {
        if @lines[$i] eq '---' or @lines[$i] eq '...' {
            $end = $i;
            last;
        }
    }
    if $end.defined {
        for @lines[1 ..^ $end] -> $line {
            if $line ~~ /^ 'title:' \s* (.*) $/ {
                $title = ~$0;
                $title = $title.trim;
                if $title.chars >= 2
                    && (($title.starts-with('"') && $title.ends-with('"'))
                        or ($title.starts-with("'") && $title.ends-with("'"))) {
                    $title = $title.substr(1, $title.chars - 2);
                }
                last;
            }
        }
        @lines = @lines[$end + 1 .. *];
    }
}

my @body;
my $in-fence = False;
my $fence-char = '';
my $fence-length = 0;
my $heading-removed = False;
my @local-images;

for @lines -> $original-line {
    my $line = $original-line;

    # Keep fenced-code whitespace intact and recognize closing fences.
    my $trimmed = $line.trim-leading;
    my $indent = $line.chars - $trimmed.chars;
    if $indent <= 3 && ($trimmed.starts-with('```') || $trimmed.starts-with('~~~')) {
        my $character = $trimmed.substr(0, 1);
        my $length = 0;
        for $trimmed.comb -> $glyph {
            last unless $glyph eq $character;
            $length++;
        }
        if !$in-fence {
            $in-fence = True;
            $fence-char = $character;
            $fence-length = $length;
        }
        elsif $character eq $fence-char && $length >= $fence-length
            && $trimmed.substr($length).trim eq '' {
            $in-fence = False;
        }
        @body.push($line);
        next;
    }

    unless $in-fence {
        $line = $line.subst(/ \h+ $ /, '');
        if !$heading-removed && $line ~~ /^ '# ' (\S.*) $/ {
            my $heading = ~$0;
            if !$title.chars {
                $title = $heading;
                $heading-removed = True;
                next;
            }
            elsif $heading eq $title {
                $heading-removed = True;
                next;
            }
        }
        # Warn about relative Markdown images; these are not uploaded.
        for $line.match(/ '![' <-[\]]>* '](' ( <-[) ]>+ ) ')' /, :g) -> $match {
            my $url = ~$match[0];
            $url = $url.trim;
            if $url.starts-with('<') && $url.ends-with('>') {
                $url = $url.substr(1, $url.chars - 2);
            }
            $url = $url.split(/\s+ '"'/)[0];
            unless $url.starts-with('https://') || $url.starts-with('http://')
                || $url.starts-with('data:') || $url.starts-with('/') {
                @local-images.push($url);
            }
        }
    }
    @body.push($line);
}

while @body.elems && @body[0].trim eq '' { @body.shift; }
while @body.elems && @body[*-1].trim eq '' { @body.pop; }

my $result = @body.join("\n") ~ "\n";
$target.spurt($result, :enc<utf8>);

say "Title: " ~ ($title.chars ?? $title !! '(not found; enter in WordPress)');
say "WordPress Markdown: $target";
if @local-images.elems {
    note 'WARNING: Local image references require uploading to WordPress and updating the links:';
    for @local-images.unique -> $image {
        note "  $image";
    }
}
