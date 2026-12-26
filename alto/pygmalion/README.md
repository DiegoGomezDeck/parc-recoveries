# Pygmalion, the program that gave us icons (1975)

[More recipes: other software of Xerox PARC, running again](../../README.md)

**This is the code of Pygmalion, copied from paper. It is not a program that runs, not yet.** The disk was lost, and what survives is the listing printed in a thesis: 17 pages of Smalltalk-72. We typed them in, and here they are, in [`pygmalion.txt`](pygmalion.txt).
The Smalltalk-72 of an Alto reads all of it, and it fits in the memory, if you give up part of the screen. Nobody has made it work again.

Pygmalion is by David Canfield Smith, from his thesis at Stanford. His advisers were Alan Kay, of PARC, and Kenneth Colby, of Stanford.

<img src="images/if.png" width="48%" alt="The Alto's screen: the definition initicons in Smalltalk-72, with many lines that say drawline and two numbers, and the names of the icons if, true branch and false branch"> <img src="images/table.png" width="48%" alt="The Alto's screen: the definition of table, in Smalltalk-72, with small pictures of hands and eyes among the words">

Pygmalion's code, read by Smalltalk-72 on the Alto and written by it again. On the left, the code that draws the icon of `if`, with its two arrows. On the right, `table`, which keeps the icons by name.

## What was new

- **Icons.** Little drawings on the screen that hold values and code, and that you can use as a variable, a data structure, a function or a picture. Smith [gave them that name](https://en.wikipedia.org/wiki/David_Canfield_Smith), after the religious ones, which were believed to hold something of what they show.
- **Programming by example.** You do not write what to do. You work out one case on the screen, step by step, with real values, and Pygmalion remembers the steps: that is the program. If it later meets a case that you did not show, [it stops and asks you](https://mail.acypher.com/wwid/Chapters/01Pygmalion.html) what to do.
- **Everything in sight.** You see the result of each step at once, and you can correct it. The thesis says that the proper picture of such a program is a movie.

The [thesis](https://books.google.com/books?id=58U-AAAAIAAJ) lists the first two among its main innovations, on page v; the third is on pages 97 and 118. On page 95 it names the family of the program. Smith calls it a direct descendant of Alan Kay's FLEX machine. He also compares it to a button box for children that Radia Perlman had made on her own, and that remembered the steps of a turtle.

## What came after

By [Wikipedia's account](https://en.wikipedia.org/wiki/David_Canfield_Smith), Smith spent the year after the thesis at SRI, in the group of Douglas Engelbart. In 1976 he went to Xerox, where he was one of the six main designers of the screen of the Star. His first task there was to turn those icons for programmers into icons for an office: documents, folders, a mailbox. He says that the icons on every screen since then come from there.
The Star also gave us the desktop, the dialog box, and commands that are the same in every program, such as Move, Copy, Delete and Undo.

The other idea of Pygmalion came back at Apple. There Smith and Allen Cypher made [KidSim](https://hci.stanford.edu/seminar/abstracts/94-95/950519-cypher.html), where children make their own simulations and games by showing what each character does. It was later called Cocoa, and in 1999 it was sold as [Stagecast Creator](https://web.media.mit.edu/~lieber/Your-Wish/01-Smith.pdf). SIGCHI, the society of the people who study how we use computers, gave him [its award](https://archive.sigchi.org/awards/sigchi-award-recipients/) for a lifetime of practice.

## The last time it ran

Henry Lieberman, of MIT, [tells it](https://achrafkassioui.com/library/Henry%20Lieberman%20-%20A%20Creative%20Programming%20Environment,%20Remixed.pdf). He read the thesis, and later visited Smith at Xerox and asked to see the program. Smith had not used it for a long time. He put the older microcode back in an Alto, took an old disk
from the top of a shelf, and it started. It was slow, but it gave the factorial of 3. Then he asked it for the factorial of 6, and it crashed, and so did the head of the disk. There was no other copy.
Lieberman believes that nobody but Smith and himself was left who had seen it run.

Smith [wrote later](https://mail.acypher.com/wwid/Chapters/01Pygmalion.html) that it lived in 64 K bytes: the factorial of 3 worked, and with 4 the memory ran out. The thesis shows the factorial of 6, step by step.

Alan Kay [remembers](https://worrydream.com/EarlyHistoryOfSmalltalk/) Pygmalion as the largest program ever written in Smalltalk-72, and as the start of many systems of programming by example. The thesis says the same of its size, on the page before the listing.

## How far to trust the copy

The thesis was printed twice in 1975, with the same program and other line breaks. We copied the [report of June](https://archive.org/details/DTIC_ADA016811), Stanford memo AIM-260, pages 164 to 180, which is faint in places.
Then we compared the copy with the [dissertation of May](https://books.google.com/books?id=58U-AAAAIAAJ), pages 208 to 225, which Google Books scanned from the library of Stanford and is much sharper.

- It has 1163 lines and 89 definitions, with the line breaks of the report. A line that starts with `**` goes on from the one before, as printed.
- Two separate readings of the report agree in everything but one period, and some indentation. The comparison with the dissertation, page by page, changed nothing. Claude, an AI, did all three, so they can share a mistake. No person has checked the whole.
- Pages 164 and 180 agree, letter by letter, with clean pictures of the same pages of the book of 1977.
- The brackets match in the 89 definitions.

The dissertation settled the places where the report is faint: broken 4s, lost periods, letters half gone, and the blanks inside the texts of the menus. This is what is left:

| Page of the report | What we see | What we wrote | What we think |
|---|---|---|---|
| 164 | The change of the first lines has one more pair of parentheses around it in the dissertation | As in the report, and in the book | It does the same |
| 170 | `(⇑[x])` in `neg`, in both | the same | It should change a sign, and nobody printed a minus |
| 178 | a sign in a box, in both | `‽` | An empty box with `'s` printed over it: perhaps a character with no drawing, and then the `'s` of Smalltalk-72, which is a single character |

The signs: `☞` the hand, which quotes the next word; `◁` the eye, which looks for a word in the message; `⇒` then; `⇑` answers; `←` puts a value; `☺` the turtle.

## What it lacks to run

**Room on the screen.** The 89 definitions want about 14,000 words, and Smalltalk-72 starts with 6,600 free. But it has its own way out: `expand 200` takes 200 lines from the screen and gives their memory to the programs. On our disk that is not enough, because its Smalltalk keeps some memory for animations and sets a limit there. We remove the limit first, with one number in address 109.
All the definitions then fit at once, but Pygmalion draws on 680 lines, and there are 368. Its windows would have to move.

| Lines of screen | Words free | Free with the 89 definitions |
|---|---|---|
| 568, as it starts | 6648 | they do not fit |
| 368, after `expand 200` | 16998 | 3370 |
| 248, after `expand 320` | 20838 | 7210 |

We do not know how it fitted for Smith. His Smalltalk was older, `initall` deletes the functions of the start when it ends, and `plot` comes from a file the first time you use it.

**Names that the listing uses and does not have.** The file `xplot`; `trace`, `opdone` and `opreturn`, which the menu offers; and the plain drawing functions `penup`, `pendn`, `go`, `goto`, `up`, `right`, `black` and `white`. In the icon "remembered", three buttons only have `'...'`, so that part was not written.

**An older Smalltalk.** The listing changes pieces of Smalltalk itself by their position, as in its first line. In the Smalltalk of our disk, of May 1975, those positions hold other things.

## Read it on an Alto

The script makes a disk with Smalltalk-72 and the six files. You need `bash`, `curl`, `tar`, `shasum`, `python3` and a C compiler. It needs the folder `alto/shared` beside this one, so clone the whole repository.

```sh
./build-pygmalion-pack.sh
```

It writes `pygmalion.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. Smalltalk comes from the disk `animation.dsk` of ContrAlto 2. One of its files, `asmall.sv`, has a damaged description that stops our tool, so the script copies the 17 files of `smalltalk-files` to a new pack.
`split-listing` puts in the characters that the Alto used in 1975, and joins the lines cut by `**`. It leaves out the change of the first lines and the call of the last one, which starts the program.

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto I; we used its core with a small program of ours in place of its windows. It also works on our own emulator, Interim: the six files load together, and the words left are the same.

Load `pygmalion.dsk` in drive 0. Give the date as `12/18 1200` and type `smalltalk`. At the `->`, type

```
filin ALLDEFS
```

and Return. The screen goes white for about two minutes. Type `junta` and Return, even if you do not see it, and wait for `Welcome to SMALLTALK [May 5]`.

From here on the Down arrow runs a line; Return only starts another. The window is at the bottom, and most of it is below the screen, so you type the first lines without seeing them well. For `←` press the Left arrow, and for `☞`, Shift and the quote.

```
to dsoff ()
mem 109 ← 0 - 512
expand 200
☞disp ← dispframe 16 480 8 330 string 800
```

The first line keeps the screen on while it reads. The second removes the limit, and with it the animations. The third gives the memory of 200 lines to Smalltalk. The last opens a better window. Then read the six files, one after another; each takes from one to three minutes:

```
filin 'pygmalion1.st'
```

<img src="images/loaded.png" width="48%" alt="The Alto's screen: the names of the last twelve definitions, from opshape to initworld, and the number 3370">

The last part, read after the other five, and the words that are left.

It writes the name of each definition that it reads. When the prompt is back,

```
show blink
```

writes a definition again, as Smalltalk keeps it. `(mem 63) - mem 62` says how many words are free.

## To read

- The thesis, *Pygmalion: A Creative Programming Environment*: the [dissertation](https://books.google.com/books?id=58U-AAAAIAAJ) of May 1975, the sharper one, and the [report](https://archive.org/details/DTIC_ADA016811) of June
- [Pygmalion: An Executable Electronic Blackboard](https://mail.acypher.com/wwid/Chapters/01Pygmalion.html), by Smith, eighteen years later
- [David Canfield Smith](https://en.wikipedia.org/wiki/David_Canfield_Smith) in Wikipedia, for his life and the origin of the word "icon"
- [Pygmalion](https://feelingof.com/episodes/072/), three hours about the thesis in the podcast Future of Coding, 2024

## Whose it is

**The listing is the work of David Canfield Smith. It is not ours, and the MIT license of this repository does not cover it.** We copy it so that it is not lost. We found no copyright notice in the report of 1975: neither on the cover, the title page, the abstract and the preface, which we looked at, nor in the text that archive.org
read by machine. The cover has a stamp: "Approved for public release; Distribution Unlimited". The dissertation has no notice either, on its title page, the page of signatures or the preface, nor in the text that Google read by machine. We did not copy from the book of 1977, only compared two pages. This is what we saw, and not legal advice. If the listing is yours and you want it out of here, tell us.

## Thanks

To David Canfield Smith; to Henry Lieberman and Alan Kay, for telling the story; to hsnaves, for [palo](https://github.com/hsnaves/palo); to Josh Dersch, for ContrAlto and its disks; to Stanford, the DTIC, archive.org and Google Books, for the scans.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the listing, or the files that the script downloads.
