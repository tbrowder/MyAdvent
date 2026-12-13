#!/usr/bin/env raku

use Text::Markdown;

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

my $md-file = "day-19/
