# Ledger, the accounts of a home (1981)

**This recipe has moved to [Interim, `recoveries/alto/ledger`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/ledger), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the room `network-ledger`. It prints the book on a Dover.

Sweet, of Xerox, worked on Mesa, the language of the Star, and wrote Ledger in it, for the checks of a home. You write a line for each check, in any order, and it makes the account book: the columns, the sums of each month and those of the year.

This recipe builds a disk with Ledger, of March 30, 1981, Mesa 6, Bravo, and three months of accounts of a family. We invented the family and its accounts.

<img src="images/checks.png" width="48%" alt="A list of checks: the number, the day, who got it, how much and for what"> <img src="images/book.png" width="48%" alt="January in Bravo, with its checks, its totals and the sum of each category">

On the left, what the family writes. On the right, what Ledger makes of it, in Bravo: January, with its totals.

**There is no Xerox software here**, only a script, these notes and the invented accounts. The script downloads the programs from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-ledger-pack.sh
```

It writes `ledger.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 3K and with 1K of control RAM, and as an Alto I; we used its core with a small program of ours in place of its
windows. Load `ledger.dsk` in drive 0.

1. Type `Type Home.data` and Return to see the checks. The space bar answers each `More?`
2. Type `Mesa Ledger` and Return. An arrow waits for a letter.
3. Type `b`, without Return. It asks for the file to read, `Home.data` and Return, and for the one to write, `Home.ledger` and Return. `Reading...Sorting...Writing...`
4. When the arrow is back, type `q` and Return to leave.
5. Type `Bravo/n Home.ledger` and Return to read the book.

In `Home.data`, `53.80 gr/12.50 toy (a kite)` is one check of 53.80: 12.50 for a kite, and the rest for groceries. An amount below zero is money that comes in. `-541 sal/110 tax/49 sav` is a salary of 700, of which 541 arrive.
To keep your own accounts, change `Home.data` in Bravo. The categories are in `user.cm`, under `[LEDGER]`.

## Print it

With `p` in place of `b`, Ledger makes the pages of the book for a laser printer, in a file such as `Home.press`: two pages for each month, with a column for each category. `Empress Home.press` sends them to the printer. Its address is in `user.cm`: `102#`, the one of ours.
On ContrAlto 2 we made the file, but did not print it. We printed it on the Dover of our own emulator, Interim, with Xerox's print server, Spruce, on a second Alto.

## What was missing

The program was in the [archive](https://xeroxparcarchive.computerhistory.org/ivy/sweet/alto/ledger/6.0/.index.html), with its source, but no disk with it. It needs Mesa 6 to run. The script takes Mesa from one disk and Bravo from the archive, and puts everything together.

## Thanks

To Sweet; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, the accounts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
