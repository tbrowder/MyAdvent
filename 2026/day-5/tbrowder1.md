Santa's Checkwriter
===================

**Automating Check Writing**

Santa's finance departm4nt continued to modernize. It was updating the
check writing process to satisfy new legal requirements around the
world to increase the security of financial transactions.  In doing
so, the department required a method to automate check writing for
U.S.A. vendors, thus the birth of the new Raku *Checkwriter* module.
(which can also be used by private individuals),

NOTE: Other countries have greatly reduced check usage and to use one
is very expensive, so only Letter size check paper is provided for. If
other vendors need other sizes they should file an issue at
<https://github.com/tbrowder/Checkwriter>.

The first task was to design a check to be printed on the check paper
stock. And that required selection of the paper which would be Letter
sized and in two formats:

1. One check at the top of the page (for single check generation)
2. Three checks on the page (for bulk check generation)

Two sources of reasonably-priced suitable check paper were found:

1. [Office Depot](https://www.officedepot.com/)
2. [Check Depot](https://checkdepot.net/)

The elves tasked with the project started with the design of the
checks in the original check book form as the starting point of the
design to be used for the *Checkwriter* system. The existing
dimensions of the current bank-issued checks' bank routing number, the
Santa Claus bank account number, and check number were used for the
*Checkwriter* check design.  (Note all zeroes are shown in the sample
check to prevent theft.)

Fonts for the check's line of precise numerical data were investigated
for automatic reading accuracy, and one suitable printer with magnetic
ink source was selected from <https://renewabletoner.com>

    Canon LBP122dw imageCLASS Check
    Printer with 1 RT 071 MICR Cartridge  $265.00
    free shipping
    as of 2026-11-15

At the same time, non-magnetic ink was tested with the same font to be
used for other printers when necessary.

The font selected was the free and open-source Nimra-Regular.otf which
is now embedded with *Checkwriter*.

The ultimate test was to see if a vendor could successfully cash a
check produced by *Checkwriter* without the use of magnetic ink.

That was accomplished successfully, so the go/no-o test led to the
other parts of the project: making it easily usable by other people or
agencies.

You can see a copy of the sample check and register
format produced for Santa Claus
  [here](SantaCheck.pdf)
 and
  [here](check-register.pdf)

The *Checkwriter* module can now produce single checks, but it is
still under development. It will take some careful additions to do the
folowing:

1. Allow automated checkwriting with data coming
from the accounting equipment.
2. Allow automated data entry on the check
registers.

Summary
-------

The *Checkwriter* module can be a very merry gift to those who have
trouble writing clearly on very tiny personal checks. Pair it with a
signature stamp and check writing becomes a pleasure for old and young
alike.  Interested users are encouraged to observe the ongoing
development and file issues for fixes or improvements.

Epilogue
--------

Don't forget the "reason for the season:" ✝

As I always end these jottings, in the words of Charles Dickens' Tiny
Tim, "**may God bless Us, Every one!**" [1]

Footnotes
---------

1. *A Christmas Carol*, a short story by Charles Dickens (1812-1870), a well-known and popular Victorian author whose many works include *The Pickwick Papers*, *Oliver Twist*, *David Copperfield*, *Bleak House*, *Great Expectations*, and *A Tale of Two Cities*.
