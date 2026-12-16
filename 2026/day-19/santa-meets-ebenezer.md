# Santa Meets Ebenezer Scrooge

## Some Christmas Thoughts on the Future of Raku

By Tom Browder (@tbrowder)

<!-- ![Santa and his aging elves consider the challenges facing the Raku community while the Mr. Scrooge looks on.](santa-meets-ebenezer.jpg) -->

### An unexpected visitor

Santa and his elves were happily working on their latest Raku project
when an unexpected visitor appeared outside the workshop.

It was the famous Mr. Ebenezer Scrooge!

He stood quietly observing the elves as they wrote Raku code,
generated PDF documents, tested their software, and prepared their
latest distributions for publication.

Finally, Mr. Scrooge spoke.

“Santa, you and your elves seem to be having a wonderful time with
this Raku language. But where are all the other programmers? Isn't your tech
department growing? I'm not keen to invest in a fading endeavor!”

Santa looked around the workshop. It was a rather uncomfortable question.

### An aging community

Many of us in the Raku community have been programming for several
decades. Some of us remember punched cards, paper tape, mainframe
computers, and the introduction of personal computers.

We have accumulated a considerable amount of programming experience,
and that experience is a valuable resource.

But we are also getting older.

Who will maintain our modules when we are no longer able to do so? Who
will write the next generation of Raku libraries, improve the
compiler, maintain the documentation, and introduce the language to
new programmers?

The Raku community needs to think seriously about its future
membership.

This is not a criticism of older programmers. Indeed, this author is
one of them! Rather, it is a recognition that the long-term health of
any programming language depends on attracting successive generations
of users and contributors.

### How well-known is Raku?

One way to look at that question is to look ate usage indices. Two
respected ones are the [TIOBE Index (TI)](https://www.tiobe.com) and the
IEEE Spectrum magazine's list of top programming languages..

In the TI for December 2026 Perl is number 15 but Raku is not in the
top 100.  Note one encouraging statement from the TIOBE Index is that
thre is"a gradual shift in software development from Windows to
Linux." That's particularly good because Raku is not well supported on
Windows.

In general, the Spectrum lists Python as the most used language, Perl
midway, and Raku as a niche language.

### Where are the younger programmers?

Scrooge continued: “Surely there must be thousands of young
programmers looking for an interesting and powerful programming
language. Why aren't more of them here?”

That is a good question. Although we should be cautious about drawing
conclusions without reliable demographic data, the apparent scarcity
of younger Raku contributors is a concern. We should be making greater
efforts to introduce Raku to:

- High school and university students
- Computer science instructors
- Beginning programmers
- Young software developers
- Participants in programming clubs
- Students in engineering, mathematics, and the sciences

Raku has many features that make it an interesting language for
teaching programming. Its native Unicode support, grammars, rational
arithmetic, flexible object system, and expressive syntax offer
opportunities to explore programming concepts that are less readily
accessible in some other languages.

A Raku blog has a slide show [here]() that tries to show
some of the practical reasons to use Raku for young
progammers (or "coders" as youngsters say these days).

Perhaps we should be developing more instructional material
specifically for younger programmers.

And perhaps we should be asking younger programmers what they want
from Raku rather than assuming we already know.

### The packaging problem

Scrooge wandered over to an elf who was preparing a new Raku module
for publication. “Why,” he asked, “does every elf seem to have a
slightly different way of packaging a Raku module?”

Another uncomfortable question!

We have some excellent tools available to help create and maintain
Raku distributions, particularly App::Mi6 and Mi6::Helper.
Nevertheless, the community could benefit from greater agreement on
what constitutes a well-prepared Raku distribution.

A recommended distribution structure might look something like this:

```text
My-Module/
    .github/
        workflows/
            linux.yml
            macos.yml
            windows.yml
    docs/
        README.rakudoc
    examples/
    lib/
    resources/
    t/
        0-load-test.t
    xt/
    Changes
    LICENSE
    META6.json
    README.md
    dist.ini
```

Not every distribution needs every directory or file, of course.
However, a reasonably consistent structure would make it easier for
programmers to understand, test, maintain, and contribute to
unfamiliar Raku distributions.

Among the practices worth encouraging are:

- Accurate and complete META6.json files
- Clearly identified software licenses
- Consistent version numbering
- Useful README files
- Working examples
- Automated testing
- Separate extended and integration tests
- Testing on Linux, macOS, and Windows where practical
- Visible continuous integration status badges
- Clearly documented dependencies
- Properly maintained change histories

Tools such as App::Mi6 and Mi6::Helper can help automate much of that
work. Why should every new Raku module author have to rediscover the
same packaging techniques?

### TIMTOWTDI versus standardization

One of the features I particularly enjoy about Raku is its philosophy:

**There Is More Than One Way To Do It.**

**TIMTOWTDI!**

That philosophy encourages experimentation, creativity, and
accommodation of different programming styles and abilities.

But there is an important distinction between flexibility in writing
software and consistency in distributing software.  We can encourage
programmers to express themselves freely in their Raku code while
simultaneously encouraging sound, recognizable packaging practices.

Standardization of distribution infrastructure need not imply
standardization of programming style.  Indeed, by automating the
routine aspects of packaging, we give programmers more time to enjoy
the creative aspects of Raku.

### The problem of abandoned modules

Scrooge discovered another interesting feature of the Raku
ecosystem. Some modules that appear attractive to prospective users
have not been maintained for years.

Of course, an old module is not necessarily a bad module. Some
software continues to work perfectly well without frequent changes.
But prospective users need better ways to distinguish between stable
software and abandoned software.

Useful information might include:

- Date of the most recent release
- Date of the most recent repository activity
- Current automated test results
- Supported operating systems
- Availability of an active maintainer
- Known compatibility problems
- Download statistics, where reliably available

Our excellent [Raku.land](https://raku.land/) website could become an
even more valuable resource by helping users make such distinctions.

We should also consider how to facilitate the adoption of orphaned
distributions, with appropriate respect for their original authors and
licenses.

### Where are the working programmers?

Scrooge had another question. “Why do I hear so much about what Raku
can do, but so little about what people are actually doing with it?”

We in the Raku community sometimes seem to spend a great deal of time
talking to one another.  We discuss language features, compiler
internals, syntax, performance, and the finer points of programming.

Those discussions are valuable.  But how often do we communicate with
programmers who are not already using Raku?

There are many working programmers who might benefit from Raku without
necessarily abandoning their existing programming languages.

Consider some of the practical applications:

- Processing text files
- Automating repetitive office tasks
- Generating PDF documents
- Managing software repositories
- Processing financial data
- Producing reports
- Validating structured data
- Performing scientific calculations
- Managing system administration tasks
- Parsing complicated file formats

We do not need to convince a Python, Perl, JavaScript, or C++
programmer to abandon a familiar language.  We need only demonstrate
that Raku may be a particularly good tool for solving some of that
programmer's problems.

### Show, don't just tell

The first two articles in this series describe Checkwriter, a
practical Raku application for producing bank checks and, eventually,
managing check registers.

It is not a revolutionary application.
It does not require artificial intelligence, a complicated web
framework, or an enormous computing infrastructure.
It solves a relatively ordinary problem.

And that is precisely why such projects are important.
We need more articles demonstrating how Raku can solve everyday
problems.

A useful collection of practical Raku articles might include complete
working programs, sample input, sample output, installation
instructions, and explanations of why Raku was chosen.

The Raku Advent Calendar is an excellent vehicle for such articles.
But Christmas comes only once a year!

We should be publishing such material throughout the year, and in
places where programmers outside the Raku community are likely to
encounter it. Our geniuses like the following should be being
invited to academic symposia:

- Anton Antonov
- Anton Shitov
- Dr. ?

### Making the first hour with Raku a good one

Imagine a working programmer who has just discovered Raku.

What happens next?

Can that programmer easily install a current version of Rakudo?

Can a simple program be written and executed within a few minutes?

Can a useful module be located, installed, and tested?

Can the programmer find a working example without spending an hour
searching through documentation?

Can a new distribution be created and tested with a few simple
commands?

The first hour of a programmer's experience with Raku may determine
whether there will ever be a second hour.

We should periodically examine the installation, documentation, and
module-development experience from the perspective of a completely new
user.

What seems obvious to an experienced Raku programmer may be quite
mysterious to a newcomer.

### Artificial intelligence and Raku

There is another opportunity that deserves our attention.

Artificial intelligence tools are increasingly being used by working
programmers.

Unfortunately, perhaps because Raku is less widely used than many other
programming languages, AI-generated Raku code can contain errors,
obsolete techniques, and even syntax borrowed from other languages.

One way the Raku community can help is by publishing more
high-quality, publicly accessible Raku code and documentation.

Well-tested examples, consistent packaging, accurate documentation,
and explanations of common programming techniques can benefit both
human programmers and the tools they use.

We should also encourage programmers to report and correct errors in
AI-generated Raku examples.

AI is not a substitute for understanding Raku, but it can be a useful
assistant when used with appropriate care.

### A Christmas wish list for Raku

Santa sat down and began preparing another Christmas list.  This one
was not a list of toys.  It was a list of things he would like to see
the Raku community accomplish:

1. Make a deliberate effort to attract younger programmers.
2. Encourage experienced programmers to mentor newcomers.
3. Develop community-recommended packaging practices.
4. Improve and promote App::Mi6 and Mi6::Helper.
5. Encourage automated testing across major operating systems.
6. Improve the discoverability of actively maintained modules.
7. Facilitate the adoption of abandoned distributions.
8. Publish more practical programming examples throughout the year.
9. Reach out to working programmers outside the Raku community.
10. Make the installation and initial learning experience as simple as possible.
11. Encourage the publication of high-quality Raku code and documentation.
12. Welcome constructive criticism and new ideas.
13. Loosen Zef/Fez to allow deleting old or unacceptable modules
14. Make Raku.land better

None of those objectives requires a fundamental change to the Raku
language.  They require cooperation, organization, communication, and
a willingness to look beyond our existing community.

### What can each of us do?

We need not wait for a committee, a foundation, or a new
organizational structure.  Each of us can make a contribution.

We can improve the documentation of one of our modules, add a working
example, help a newcomer, write an article, repair an abandoned
distribution, or introduce a colleague to Raku.

Those of us who have been programming for many years have a
particularly valuable opportunity to pass along our experience.

And younger programmers may bring new perspectives, new applications,
and new ideas that we have not considered.

We need both.

### Perhaps Scrooge Had a Point

Santa looked at Scrooge and smiled.
“You know, some of your criticisms are quite reasonable.”

Scrooge looked surprised.  He had expected an argument.

Instead, Santa invited him into the workshop, offered him a cup of hot
chocolate, and asked whether he would like to learn Raku.

Scrooge hesitated.

“Does it run on Linux?”

“Of course,” said Santa.

“And Windows?”

“Yes, sometimes.”

“And macOS?”

“Yes!”

“Can I use hyphens in my variable names?”

Santa smiled again.

Scrooge pulled up a chair.

Perhaps the Raku community had just acquired another programmer.

### Summary

The greatest threat to Raku may not be a competing programming
language, a missing language feature, or an insufficiently optimized
compiler. It may be that too few people know what a remarkable
programming language we already have. Let us work together to change
that.

Sometimes a little devil's advocacy is exactly what a community needs.

Merry Christmas to all, and to all a good Raku!

Epilogue
--------

Don't forget the "reason for the season:" ✝

As I always end these jottings, in the words of Charles Dickens' Tiny
Tim, "**may God bless Us, Every one!**" [1]

Footnotes
---------

1. *A Christmas Carol*, a short story by Charles Dickens (1812-1870),
   a well-known and popular Victorian author whose many works include
   *The Pickwick Papers*, *Oliver Twist*, *David Copperfield*, *Bleak
   House*, *Great Expectations*, and *A Tale of Two Cities*.
