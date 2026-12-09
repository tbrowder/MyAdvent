#!/usr/bin/env raku

=begin comment


How to Run and Use

1. Run from the terminal: Execute

       raku md-to-wp.raku post.md --output-file=post-wp.html

  to generate the WordPress-ready file.

2. Paste into WordPress: Open the Gutenberg editor, switch to the Code
   editor (Ctrl+Shift+Alt+M or Cmd+Shift+Option+M), paste the
   generated output, and switch back to the Visual editor.

3. RakuDoc support: If your Markdown contains RakuDoc blocks (e.g.,
   ```rakudoc), you can add a second extraction pass using
   hilite($code, :rakudoc).

4. Fallback behavior: Because Hilite::Simple uses RakuAST to parse the
   snippet, ensure your Raku code blocks contain valid Raku syntax;
   incomplete snippets or pseudo-code may trigger a syntax error
   during highlighting.

=end comment

use v6.d;
use Hilite::Simple;
use Text::Markdown;

sub MAIN(Str $input-file where *.IO.f, Str :$output-file) {
    my $md = $input-file.IO.slurp;
    my @highlighted-blocks;

    # 1. Extract ```raku (or ```perl6) blocks and highlight them with Hilite::Simple
    $md ~~ s:g/ ^^ '```' [raku | perl6] \h* \n (.*?) \n '```' \h* $$ /{
        my $code = ~$0;
        my $html = hilite($code);
        # Wrap the inline-styled HTML inside a WordPress Custom HTML block
        @highlighted-blocks.push("<!-- wp:html -->\n$html\n<!-- /wp:html -->");
        "\n\nRAKUCODEBLOCKPLACEHOLDER{@highlighted-blocks.end}\n\n"
    }/;

    # 2. Convert the remaining Markdown to standard HTML
    my $html = parse-markdown($md);

    # 3. Wrap standard HTML elements in Gutenberg block comments
    $html ~~ s:g/ ('<p>' .*? '</p>') /<!-- wp:paragraph -->\n$0\n<!-- \/wp:paragraph -->\n/;
    $html ~~ s:g/ ('<h' (<[1..6]>) '>' .*? '</h' $0 '>') /<!-- wp:heading \{"level":$0\} -->\n$0\n<!-- \/wp:heading -->\n/;
    $html ~~ s:g/ ('<ul>' .*? '</ul>') /<!-- wp:list -->\n$0\n<!-- \/wp:list -->\n/;
    $html ~~ s:g/ ('<ol>' .*? '</ol>') /<!-- wp:list \{"ordered":true\} -->\n$0\n<!-- \/wp:list -->\n/;
    $html ~~ s:g/ ('<blockquote>' .*? '</blockquote>') /<!-- wp:quote -->\n$0\n<!-- \/wp:quote -->\n/;

    # Handle non-Raku fenced code blocks left as <pre><code> by Text::Markdown
    $html ~~ s:g/ ('<pre><code>' .*? '</code></pre>') /<!-- wp:code -->\n$0\n<!-- \/wp:code -->\n/;

    # 4. Restore the highlighted Raku blocks (stripping any <p> tags added around placeholders)
    $html ~~ s:g/ ['<!-- wp:paragraph -->' \s* '<p>']? 'RAKUCODEBLOCKPLACEHOLDER' (\d+) ['</p>' \s* '<!-- /wp:paragraph -->']? /@highlighted-blocks[+$0]/;

    # Clean up extra blank lines
    $html ~~ s:g/ \n ** 3..* /\n\n/;

    if $output-file {
        $output-file.IO.spurt($html);
        say "Saved WordPress markup to $output-file";
    } else {
        print $html;
    }
}
