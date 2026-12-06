# Santa’s Checkwriter — Part II

## From Checkwriting to Checkbook Management

By Tom Browder (@tbrowder)

### More work for Santa’s elves

Following the successful initial development of the Raku Checkwriter
module, Santa’s finance department decided that merely producing
checks was not enough.

One of the accounting elves pointed out that every check written also
required an entry in the appropriate check register. Furthermore,
deposits had to be recorded, balances maintained, and mistakes
corrected.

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

The unusual characters at the bottom of a U.S. bank check are part of
a system known as Magnetic Ink Character Recognition (MICR).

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

### Separating public and private data

One of the important design decisions was to keep all personal banking
information outside the publicly distributed Raku module.

The proposed directory structure for an individual user looks
something like this:

```
~/.checkwriter/
    accounts/
        account-1/
        account-2/
        account-3/
    fonts/
```

That arrangement allows a single installation of Checkwriter to handle
multiple bank accounts while keeping private account information
separate from the public source code.

It also allows users to supply their own fonts without modifying the
distributed module.

For demonstration purposes, Santa has kindly provided a fictitious
account at the North Pole Bank & Trust.

The account owner is:

```
Santa Claus Industries
1 Snow Hill Way
North Pole
```

The sample check uses zeros for both the routing and account numbers
and is intended solely for demonstration.

### Dollars and cents

Financial calculations are an excellent application of Raku’s rational
number capabilities.

Consider:

```raku
my $payment = 123.45;
my $deposit = 500.00;
my $balance = 1000.00;

$balance -= $payment;
$balance += $deposit;

say $balance.fmt('%.2f');
```

The result is:

```
1376.55
```

Raku’s ordinary decimal literals are particularly convenient for such
calculations because they normally produce rational numbers rather
than binary floating-point numbers.

For the permanent storage of U.S. monetary transactions, another
attractive approach is to use integer cents.

Both approaches help avoid the familiar problems associated with
binary floating-point arithmetic.

### Writing amounts in words

Another interesting task is converting numerical amounts into their
written equivalents.

For example:

| Amount | Written amount |
| --- | --- |
| $10.00 | TEN AND NO/100 |
| $10.03 | TEN AND 3/100 |
| $125.37 | ONE HUNDRED TWENTY-FIVE AND 37/100 |

That conversion is handled programmatically, eliminating another
opportunity for human error.

### The check register

Santa’s accounting elves also need a convenient way to record
financial transactions.

A companion PDF check register has already been designed with the
following columns:

- Check number
- Date
- Description
- Payment
- Deposit
- Balance

The register’s layout is controlled by JSON configuration data,
allowing its dimensions to be adjusted without changing the drawing
code.

The register is intended to support both U.S. Letter and A4 paper.

The next step is to incorporate the register-generation code into the
Checkwriter distribution.

### Automating the register

Ideally, writing a check should require entering its information only
once.

The proposed sequence is:

1. Enter or import the check information.
2. Validate the information.
3. Generate the check PDF.
4. Record the issued check in the account’s transaction register.
5. Calculate the new balance.
6. Generate an updated register PDF when requested.

Deposits, electronic payments, bank charges, interest payments, and
other transactions should also be accommodated without requiring the
generation of a check.

The system must distinguish between generating a check for review and
actually issuing it. Otherwise, printing a replacement copy could
accidentally produce a duplicate register entry.

### A little Raku object-oriented programming

A possible starting point for representing a register transaction is:

```raku
enum TransactionKind <
    Payment
    Deposit
>;

class Transaction {
    has Date            $.date is required;
    has Str             $.description is required;
    has TransactionKind $.kind is required;
    has UInt            $.cents is required;
    has Str             $.check-number = '';

    method balance-change(--> Int:D) {
        if $!kind == Deposit {
            return $!cents;
        }
        else {
            return -$!cents;
        }
    }
}
```

A deposit could then be represented as:

```raku
my $deposit = Transaction.new(
    date        => Date.today,
    description => 'Christmas toy sales',
    kind        => Deposit,
    cents       => 50000,
);

say $deposit.balance-change;
```

The result is 50000 cents, or $500.00.

The transaction class is illustrative of the proposed design rather
than an existing Checkwriter interface.

### Future improvements

Santa’s elves still have a considerable amount of work ahead of them.

Among the features being considered are:

- Integrated electronic check registers
- Interactive deposit entry
- Automatic check numbering
- Multiple bank accounts
- Account reconciliation
- Bulk check generation
- Import and export of transaction data
- Printable financial reports
- Additional bank-specific check layouts
- Automated testing on Linux, macOS, and Windows

The intention is not to create a complete accounting system, but
rather to provide a useful collection of tools for managing ordinary
checking accounts.

### Accessibility

There is another reason for developing Checkwriter that deserves
mentioning.

As we grow older, some of the simple tasks we once took for granted
become increasingly difficult. Writing legibly in the small spaces
provided on personal checks is one such task.

Computer-generated checks can make that task considerably easier.

And because Checkwriter is written in Raku and distributed as
open-source software, users are free to adapt it to their particular
needs.

Perhaps some of Santa’s elves will find other uses for the
PDF-generation techniques employed in the project.

### Conclusion

What started as a relatively simple project to print a bank check is
gradually becoming a more useful personal financial management tool.

It is also a practical demonstration of Raku’s suitability for
everyday programming tasks.

The source code is available at:

[https://github.com/tbrowder/Checkwriter](https://github.com/tbrowder/Checkwriter)

Suggestions, corrections, issue reports, and contributions are
welcome.

Merry Christmas to all, and to all a good Raku!
