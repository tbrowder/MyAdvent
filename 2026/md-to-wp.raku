#!/usr/bin/env raku

use v6.d;
use Hilite::Simple;
use Text::Markdown;
use Cro::HTTP::Client;

=begin comment

raku md-to-wp.raku post.md --output-file=post.html

=end comment


sub MAIN(
    Str $input-file where *.IO.f,
    Str  :$output-file,
    Bool :$publish = False,
    Str  :$wp-url   = %*ENV<WP_URL>   // '',
    Str  :$wp-user  = %*ENV<WP_USER>  // '',
    Str  :$wp-pass  = %*ENV<WP_PASS>  // '',
    Str  :$title,
    Str  :$status   = 'draft',
) {
    unless $input-file.IO.f {
        say "Usage: ";
        exit;
    }

    my $md = $input-file.IO.slurp;
    my @highlighted-blocks;

    # Extract top-level H1 (# Title) if --title wasn't passed on the command line
    my $post-title = $title;
    if !$post-title && $md ~~ s/ ^^ '#' \h+ (<-[\n]>+) \n+ // {
        $post-title = ~$0;
    }
    $post-title ||= $input-file.IO.basename;

    # 1. Extract ```raku / ```rakudoc blocks and highlight with Hilite::Simple
    $md ~~ s:g/ ^^ '```' (<[raku pel6 doc]>+) \h* \n (.*?) \n '```' \h* $$ /{
        my $lang = ~$0;
        my $code = ~$1;
        my $block;

        try {
            my $styled = $lang eq 'rakudoc'
                ?? hilite($code, :rakudoc)
                !! hilite($code);
            $block = "<!-- wp:html -->\n$styled\n<!-- /wp:html -->";
            CATCH {
                default {
                    # Fallback to a standard Gutenberg code block if RakuAST fails to parse
                    note "Warning: Hilite::Simple fallback triggered ({.message.lines.first})";
                    my $escaped = $code.trans(['&', '<', '>'] => ['&amp;', '&lt;', '&gt;']);
                    $block = "<!-- wp:code -->\n<pre class=\"wp-block-code\"><code>$escaped</code></pre>\n<!-- /wp:code -->";
                }
            }
        }

        @highlighted-blocks.push($block);
        "\n\nRAKUCODEBLOCKPLACEHOLDER{@highlighted-blocks.end}\n\n"
    }/;

    # 2. Convert remaining Markdown to HTML
    my $html = parse-markdown($md);

    # 3. Wrap standard HTML elements in Gutenberg block comments
    $html ~~ s:g/ ('<p>' .*? '</p>') /<!-- wp:paragraph -->\n$0\n<!-- \/wp:paragraph -->\n/;
    $html ~~ s:g/ ('<h' (<[1..6]>) '>' .*? '</h' $0 '>') /<!-- wp:heading \{"level":$0\} -->\n$0\n<!-- \/wp:heading -->\n/;
    $html ~~ s:g/ ('<ul>' .*? '</ul>') /<!-- wp:list -->\n$0\n<!-- \/wp:list -->\n/;
    $html ~~ s:g/ ('<ol>' .*? '</ol>') /<!-- wp:list \{"ordered":true\} -->\n$0\n<!-- \/wp:list -->\n/;
    $html ~~ s:g/ ('<blockquote>' .*? '</blockquote>') /<!-- wp:quote -->\n$0\n<!-- \/wp:quote -->\n/;
    $html ~~ s:g/ ('<pre><code>' .*? '</code></pre>') /<!-- wp:code -->\n$0\n<!-- \/wp:code -->\n/;

    # 4. Restore highlighted blocks
    $html ~~ s:g/ ['<!-- wp:paragraph -->' \s* '<p>']? 'RAKUCODEBLOCKPLACEHOLDER' (\d+) ['</p>' \s* '<!-- /wp:paragraph -->']? /@highlighted-blocks[+$0]/;
    $html ~~ s:g/ \n ** 3..* /\n\n/;

    # Save locally if requested, or print to stdout when not publishing
    if $output-file {
        $output-file.IO.spurt($html);
        say "Saved WordPress markup to $output-file";
    } elsif !$publish {
        print $html;
    }

    # 5. Optional REST API upload
    if $publish {
        die "Missing --wp-url, --wp-user, or --wp-pass (or WP_URL/WP_USER/WP_PASS env vars)"
            unless $wp-url && $wp-user && $wp-pass;

        my $endpoint = $wp-url.subst(/ '/' $ /, '') ~ '/wp-json/wp/v2/posts';
        my $client = Cro::HTTP::Client.new(
            auth => { username => $wp-user, password => $wp-pass }
        );

        my $resp = await $client.post(
            $endpoint,
            content-type => 'application/json',
            body => {
                title   => $post-title,
                content => $html,
                status  => $status,
            }
        );

        my $data = await $resp.body;
        say "Created post #{$data<id>} ({$data<status>}): {$data<link>}";

        CATCH {
            when X::Cro::HTTP::Error {
                my $err-body = await .response.body-text;
                die "WordPress API Error ({.response.status}): $err-body";
            }
        }
    }
}
