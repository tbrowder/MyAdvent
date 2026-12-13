#!/usr/bin/env raku

use Text::Markdown;

my $filename = "santa-meets-ebenezer.md";
my $raw-md   = $filename.IO.slurp;

if not @*ARGS {
    print q:to/HERE/;
    Usage: {$*PROGRAM} <mode>

    modes
      1
        # from the Text::Markdown module
        # Using raw Markdown directly
        my $md = Text::Markdown.new($raw-md);
        say $md.render;

      2
        # Or alternatively
        my $md = parse-markdown($raw-md);
        say $md.to-html;

      3
        # Using file
        my $md = parse-markdown-from-file($filename);
        say $md;

    HERE
    exit;
}

my $mode = @*ARGS.pop;
unless $mode ~~ /1|2|3/ {
    print qq:to/HERE/;
    Error: arg was $mode
    Expected 1, 2, or 3
    HERE
    exit;
}

with $mode {
    when 1 {
        my $md = Text::Markdown.new($raw-md);
        say $md.render;
    }
    when 2 {
        my $md = parse-markdown($raw-md);
        say $md.to_html;
    }
    when 3 {
        use Text::Markdown;
        my $md = parse-markdown-from-file($raw-md);
        say $md;
    }

}



# my $md = parse-markdown-from-file($raw-md);
# say $md;

=finish

=begin comment
# from the Text::Markdown module
use Text::Markdown;
# Using raw Markdown directly
my $md = Text::Markdown.new($raw-md);
say $md.render;

# Or alternatively
my $md = parse-markdown($raw-md);
say $md.to_html;

# Using file
use Text::Markdown;
my $md = parse-markdown-from-file($filename);
=end comment
