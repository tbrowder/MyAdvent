Santa's Checkwriter - Part 2
============================

**The Nitty Gritty Work**

	or

**From Check-writing to Accounting**

The *Checkwriter* system is working fine for one-off check creation,
but it needs to be finished into a complete, usable product in the
modern accounting process for personal or business use.

### More work for Santa’s elves

Following the successful initial development of the Raku Checkwriter
module to print a cashable check, Santa’s finance department knew that merely producing
checks was not enough.
As one of the accounting elves pointed out, every check written also
required an entry in the appropriate check register. Furthermore,
deposits had to be recorded, account balances maintained, and mistakes
corrected.

But the first step is to enhance *Checkwriter* to ensure
both personal and company use could go from check-writing
to managing and tracking all the data and stages of processing of
a single check.

Anatomy of a check
------------------

After a check is printed and ready for submission, it will
go through several stages in its journey to its
final entry in the accounting cycle:





Data will be kept in a relational database with
the following tables:


The C<checkwriter> binary now has more modes
of operation and associated dialogs:




###############################
# text below is mostly obsolete
Surely Raku could help with all of that!


### Why Raku?

Several features of Raku make it particularly attractive for a project
such as Checkwriter:

- Native Unicode support
- Rational arithmetic for monetary calculations
- Easily constructed classes
- Powerful regular expressions for input validation
- Named arguments and convenient command-line processing
- Readily available PDF-generation modules
- Flexible handling of configuration data

Another feature, particularly appreciated by this author, is the
ability to use hyphens in variable, method, and subroutine names.

For example:

```raku
my $check-number = 1290;
my $check-amount = 125.37;
my $payee = 'North Pole Hardware';
```

Such names make the code quite readable, even to some of Santa’s less
technically inclined elves.

### The anatomy of a check

Producing a check with a computer is somewhat more complicated than it
might first appear.

The various parts of a check include:

- The account owner’s name and address
- The bank’s name
- The check number
- The date
- The payee
- The amount in numerical form
- The amount in words
- The memo
- The signature area
- The machine-readable information at the bottom

Most of those items are relatively easy to place on a PDF page using
Raku’s PDF modules.

The last item, however, deserves special attention.

### MICR — Magnetic Ink Character Recognition

The E-13B character set is a standardized 14-character MICR font
used primarily on bank checks and payment documents in the
United States, Canada, the UK, Australia, and several other
countriesE-13B character set is a standardized 14-character MICR font
used primarily on bank checks and payment documents in the
United States, Canada, the UK, Australia, and several other
countries. See Wikipedia for much more detail.

In addition to the ten decimal digits, the E-13B character set
contains four special symbols. Conveniently, those symbols have
Unicode representations.

```raku
constant TRANSIT = "\x[2446]";
constant ON-US   = "\x[2447]";
constant AMOUNT  = "\x[2448]";
constant DASH    = "\x[2449]";
```

The symbols are:

| Symbol | Name |
| --- | --- |
| ⑆ | Transit |
| ⑇ | On-us |
| ⑈ | Amount |
| ⑉ | Dash |

The Checkwriter distribution includes the open-source Nimra MICR font.

Unlike ordinary text, MICR characters require careful
positioning. Consequently, Checkwriter provides diagnostic facilities
to examine the placement of individual characters.

Producing a visually attractive check and producing a reliably
machine-readable check are two somewhat different problems!

Although an experimental check printed without magnetic ink was
successfully processed, that experience does not guarantee acceptance
by other banks. Users should consult their financial institutions
before using self-printed checks.


Summary
-------


Epilogue
--------

Don't forget the "reason for the season:" ✝

As I always end these jottings, in the words of Charles Dickens' Tiny
Tim, "**may God bless Us, Every one!**" [1]

Footnotes
---------

1. *A Christmas Carol*, a short story by Charles Dickens (1812-1870), a well-known and popular Victorian author whose many works include *The Pickwick Papers*, *Oliver Twist*, *David Copperfield*, *Bleak House*, *Great Expectations*, and *A Tale of Two Cities*.
