# Poplar, text and endless lists (1979)

**This recipe has moved to [Interim, `recoveries/alto/poplar`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/poplar), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `poplar`. Its disk is the one of this recipe, already compiled, with one small file of ours more, `programs.txt`.

**This recipe builds on another one: [Mesa 5](../mesa-5/README.md).** The compiler and the binder that make Poplar come from its packs.

Poplar is a small language for working with text. You type an expression, and it shows its value. Jim Morris and Eric Schmidt wrote it at Xerox PARC in 1978. In July 1979 Philip Wadler changed it so that it works out a list only as far as somebody
looks at it. We did not find the program in the archives of PARC. What we found is its listing on paper, at the Computer History Museum. We copied the 109 pages, and an Alto compiled them again.

<img src="images/text.png" width="48%" alt="Poplar on the screen of the Alto: a sum, a sorted list, a sentence cut in words, a date written in another way and the lines of a file, each with its answer below"> <img src="images/endless.png" width="48%" alt="Poplar again: a list of all the numbers from 1, of which it answers the tenth, a sum with parentheses that it works out, and two small lists">

Left, a sum, a sorted list, a sentence cut into words, a date written another way, and the number of lines of a file. Right, the tenth element of a list that has no end, and a function of one line that reads a sum with parentheses and works it out.

## What was new

- **Lists without an end.** `(From _ (n: [n],,(n+1/From)); 1/From/10)` makes the list of all the numbers from 1, and answers `10`. Poplar writes only the elements that it needs. This is lazy evaluation. A note in the source marks the place: "the heart of lazy eval!".
- **Everything is an expression.** The [manual](https://xeroxparcarchive.computerhistory.org/indigo/cedar/documentation/.PoplarIntro.Bravo!1.html) says that its ideas come from LISP, SNOBOL, APL and Unix. A value goes into a function, its answer into the next one, and so on, from left to right:
  `"user.cm"/file/lines/length` reads a file, cuts it in lines and counts them.
- **Patterns that calculate.** A pattern does not only find a piece of text. It can also work with what it finds, and call itself.

The authors hoped to arrive at a language for the customers of Xerox, for the everyday work of an office. Of this one, the manual says that it is too difficult for a person who does not program.

## What was missing

**The program.** We copied the listing of July 1979 from the pictures of its pages, twice, and compared the two copies: apart from white space, they differed in one letter. Both copies were made with an AI, so the same mistake could be in both. No person has compared the whole text with the paper.

Of the 17 program modules that we compiled, 15 went through Xerox's compiler of June 1979 as they are printed, and so did the 8 with definitions. The other two needed small repairs, in [`patches`](patches): a dot that cannot be seen on the paper, in `eval.mesa`, and comments that the printer had broken
in two lines, in `eval.mesa` and `parse.mesa`. We also joined two long messages in `AFiles.mesa`.

**What the listing does not print.** Poplar used pieces of other programs. These are not the originals:

| Piece | What there is now |
|---|---|
| `ThreeWayCore`, `CoreDefs`, `OverviewDefs` | Ours. They read and write files. The originals came from the mail program Laurel, and those of 1979 are lost |
| `ControlDefs`, `StorageDefs` | Ours, with only what Poplar names |
| `EtherReport` | Ours, and it does nothing. The original is in the listing, but it needs definitions that we did not find. It told a machine at PARC that somebody was using Poplar |
| `TimeConvert` | PARC's own, of 1980, for the next version of Mesa. We adapted it to this one |
| `CheckPoint` | Left out. Because of this we do not expect `exec`, which runs another program and comes back, to work |

`FilePageUseDefs` and `FileSystemDefs` are not in the listing of 1979 either. We took them from the one of September 1978, pages 84 and 85.

## Build the pack

You need `bash`, `curl`, `tar`, `python3`, `patch`, `shasum` and a C compiler. The script needs the folders `alto/mesa-5` and `alto/shared` beside this one, so clone the whole repository.

```sh
./build-poplar-pack.sh
```

It writes `poplar.dsk44`, a Diablo 44 pack with the sources, and checks that it has the sha256 it had for us.

## Compile it

We compiled it on an Alto II with 3K of control RAM, and did not try to compile it with less. Once compiled, Poplar also runs with 1K. All this was on our own emulator, [Interim](https://github.com/DiegoGomezDeck/Interim), and on no other one. Load `poplar.dsk44` in drive 0, as a Diablo 44.

1. Type `Install` and Return. Answer `n` to the long dialog, give your name and a name for the disk, and answer `n` to the password. The Alto starts again.
2. Type `@compile-poplar.cm@` and Return. It takes about 19 minutes on a real Alto, and less on an emulator without a speed limit. The screen is black while it compiles.

## Use it

Type `Mesa Poplar` and Return, and wait for "Welcomes You". Type an expression and Return. `?` shows the commands, and `quit` leaves.

On the keyboard of the Alto, the key of the arrow that points left gives a value a name. It is `_` in these notes.

| Type | It answers |
|---|---|
| `[1,4,9,20]///plus` | `34` |
| `["beta","zero","alpha"]/sort` | `["alpha","beta","zero"]` |
| `"The quick brown fox"/{(word " "?*),!}` | `["The","quick","brown","fox"]` |
| `"23-Jan-78"/{[integer, "-"* word, "-"* integer]/([d,m,y]: m " " d ", 19" y)}` | `Jan 23, 1978` |
| `(From _ (n: [n],,(n+1/From)); 1/From/10)` | `10` |
| `(Eval _ {number \| (["("* Eval "+"*, Eval ")"*]/plus)}; "((6+2)+3)"/Eval)` | `11` |

The pointer of the mouse is a small gauge, which fills with the memory in use.

The manual describes another version. In this one an element of a list is `list/3`, and `*` after a pattern drops what it finds.

## What we saw fail, and what we did not try

- Element 100 of the endless list stops with "Internal overflow - register stack". Element 10 works.
- We tried about 45 expressions. We did not try `btopen`, `store`, `fetch`, `edit`, `exec`, `dir`, `delete` or `subst`, nor files of more than 4 KB.

## Whose it is

**The listing is the work of Jim Morris, Eric Schmidt and Philip Wadler, at Xerox PARC. It is not ours, and the MIT license of this repository does not cover it.** We copy it so that it is not lost. We found no copyright notice in it, looking at the text that the museum's machine read from the pages.
The scans are published by the Computer History Museum. [Its terms](https://computerhistory.org/terms/) do not allow commercial use, and ask for permission for what goes beyond fair use: read them before you use the text. This is what we read, and not legal advice. If the listing is yours and you want it out of here, tell us.

## To read

- [The listing of July 1979](https://archive.computerhistory.org/resources/access/text/2024/02/102805407-05-02-acc.pdf) and [the one of September 1978](https://archive.computerhistory.org/resources/access/text/2024/02/102805407-05-01-acc.pdf), at the Computer History Museum
- [The manual](https://xeroxparcarchive.computerhistory.org/indigo/cedar/documentation/.PoplarIntro.Bravo!1.html), of 1978, revised in December 1980 for a later version, in the archive of PARC

## Thanks

To Jim Morris, Eric Schmidt and Philip Wadler; to Paul McJones, who gave the listing to the Computer History Museum; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to PARC and the Computer History Museum, for the archives.

The script, the lists, the files in [`ours`](ours) and these notes are under the [MIT license](../../LICENSE). It does not cover the listing, or the files that the script downloads.
