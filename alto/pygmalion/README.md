# Pygmalion, the program that gave us icons (1975)

**This recipe has moved to [Interim, `recoveries/alto/pygmalion`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/pygmalion), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `pygmalion`.

**Pygmalion runs again.** The disk was lost, and what survived is the listing printed in a thesis: 17 pages of Smalltalk-72. We typed them in, as they are, in [`pygmalion.txt`](pygmalion.txt), and with a patch of a few dozen lines the Smalltalk-72 of an Alto runs them.
It works out the factorial of 6, the example of the thesis, with the program printed there. It is the one that crashed the last time that anybody asked for it.
**And it learns.** With the mouse we showed it the factorial of 1 and of 2, step by step, and then it worked out the factorial of 3 by itself.

Pygmalion is by David Canfield Smith, from his thesis at Stanford. His advisers were Alan Kay, of PARC, and Kenneth Colby, of Stanford.

<img src="images/menu.png" width="48%" alt="The Alto's screen: Pygmalion's menu, its windows mouse value, remembered, smalltalk and mouse, and an icon with two empty boxes and a plus sign between them"> <img src="images/6-minus-1.png" width="48%" alt="Icons: a 6; a box that says false, with arrows to true and false; 6 times an empty box; 6 minus 1">

<img src="images/6-times-120.png" width="48%" alt="The same icons, now with 6 times 120"> <img src="images/720.png" width="48%" alt="A single icon with 720, and mouse value 720">

On top, an icon to add two numbers, chosen in the menu with the mouse, and the factorial of 6 on its way down: 6 is not 1, so it takes 1 away and will call itself. Below, the way back, 6 times 120, and the result, 720 in the icon that had the 6. The thesis has the same pictures on pages 177 to 183.

<img src="images/asking.png" width="48%" alt="Pygmalion says: need more instructions for false branch. Above, an icon with a 2, and a box that says false, with arrows to true and false"> <img src="images/remembered.png" width="48%" alt="The factorial of 2 half way: 2 times an empty box, 2 minus 1 already worked out as 1, and a second factorial icon with a 1. The window remembered shows the last two steps: Eval (9), store (10) value">

Pygmalion while it learns the factorial. On the left it meets a case that nobody has shown it, stops, and asks: "need more instructions for false branch". On the right it remembers what we do: the window "remembered" has the last two steps.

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

<img src="images/if.png" width="48%" alt="The Alto's screen: the definition initicons in Smalltalk-72, with many lines that say drawline and two numbers, and the names of the icons if, true branch and false branch"> <img src="images/table.png" width="48%" alt="The Alto's screen: the definition of table, in Smalltalk-72, with small pictures of hands and eyes among the words">

Two pieces of the code, read by Smalltalk-72 on the Alto and written by it again: the drawing of the icon `if`, and `table`, which keeps the icons by name.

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
| 170 | `(⇑[x])` in `neg`, in both | the same | It is right. It does not change the sign: it puts a negative number between parentheses. `draw` uses it for a point above the icon, and remembers `drawline 24 (‾72)` |
| 178 | a sign in a box, in both | `‽` | An empty box with `'s` printed over it: perhaps a character with no drawing, and then the `'s` of Smalltalk-72, which is a single character |

The signs: `☞` the hand, which quotes the next word; `◁` the eye, which looks for a word in the message; `⇒` then; `⇑` answers; `←` puts a value; `☺` the turtle.

## What we changed to run it

The listing stays as printed. Our changes are in a patch, [`patches/pygmalion.txt.patch`](patches/pygmalion.txt.patch), where you can see each one.

**The Smalltalk is newer.** Smith wrote for one of before 1975, and the one on our disk is of May 1975.
- Some words changed: `frame param` is now `frame's`, the colors of a border have names, and `mfindt` gives a vector and not a number.
- A vector now answers `map` by itself, before Smith's own class can.
- `false is vector` now counts as true, so we give `false` a better answer.
- The listing changes pieces of Smalltalk by their position. Those positions hold other things now. We looked for the new ones for the frames of the windows, and left out two changes to the printing of code and to files.

**Names that the listing uses and does not have.** We wrote the plain drawing functions: `penup`, `pendn`, `go`, `goto`, `up`, `right`, `black` and `white`. `opdone`, `opreturn`, `trace` and the file `xplot` are still missing, so "done", "return", "trace" and "plot" in the menu do not work. Do not click them. In the icon "remembered", three buttons only have `'...'`: that part was not written.

**Two faults when it draws the icons again.** They show when a program calls itself and comes back.
- To erase the icon of an operation, such as `*`, it draws the icon in white; to draw it, it writes the name; and to write the name, it erases the icon. As printed, that never ends. We changed the order of two lines.
- It drew every icon by its shape, also one that already showed its value, and that failed. Now it draws each one as it was, as in the figures of the thesis.

We do not know if Smith had these two faults, or if the older Smalltalk avoided them. The figures of the thesis come from another version: their menu has other words.

**Room.** The 89 definitions want about 14,000 words, and Smalltalk-72 starts with 6,600 free. Two lines get the rest: one removes a limit that keeps memory for animations, and `expand 200` takes 200 lines from the screen. Then we drop the editor of Smalltalk and a few more things that Pygmalion does not use. When Pygmalion has started, 4,884 words are free.
Pygmalion drew on 680 lines, and now there are 368, so we moved its windows: the menu lies along the top, and not down the left side.

**Two operations that failed.** They are `and` and `not`, and we do not know if they worked for Smith.
- `and` left out its second value: "5 and false" gave 5. We put a pair of parentheses around the operation, and now it gives false.
- `not` is in the menu, and the code uses a function with that name that is not in the listing. We wrote it, and now the icon shows its name too.

**What we have tried.** Every word of the menu, on Interim. All work except `repeat`, `done`, `return`, `trace` and `plot`. `repeat` was left half done: its code looks for a box "loop" inside the icon, and the listing draws the icon without one. `next` does nothing, as printed. If you draw outside the box of an icon and then delete that icon, the lines outside stay on the screen; its copies go away whole.

## Run it

The script makes a disk with Smalltalk-72 and Pygmalion. You need `bash`, `curl`, `tar`, `shasum`, `patch`, `python3` and a C compiler. It needs the folder `alto/shared` beside this one, so clone the whole repository.

```sh
./build-pygmalion-pack.sh
```

It writes `pygmalion.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. Smalltalk comes from the disk `animation.dsk` of ContrAlto 2. One of its files, `asmall.sv`, has a damaged description that stops our tool, so the script copies the 17 files of `smalltalk-files` to a new pack.
`split-listing` cuts the listing in seven files, with the characters that the Alto used in 1975.

It runs on our own emulator, Interim, where we took the pictures, and on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto I, where we used its core with a small program of ours in place of its windows. There we only asked for the factorial of 3.

Load `pygmalion.dsk` in drive 0. Give the date as `12/18 1200` and type `smalltalk`. At the `->`, type

```
filin ALLDEFS
```

and Return. The screen goes white for about two minutes. Type `junta` and Return, even if you do not see it, and wait for `Welcome to SMALLTALK [May 5]`.

From here on the Down arrow runs a line; Return only starts another. For `←` press the Left arrow. The window is at the bottom, and most of it is below the screen, so you type these lines without seeing them well:

```
mem 109 ← 0 - 512
expand 200
filin 'start.st'
```

The last one reads all of Pygmalion, with the screen white. An Alto needs about ten minutes, so run your emulator as fast as it goes. When the prompt is back, type

```
init
```

and Pygmalion draws its screen. Now the mouse decides. Click a word of the menu with the left button, and the window "mouse" says what each button does next: click `+`, for example, and then a free place on the screen. To type, keep the mouse over the window "smalltalk".

## Show it a program

This is what Pygmalion is for. Here you show it how to double a number. The left button of the mouse is the first line of the window "mouse", the middle one the second, and the right one the third. Wait for the `ok` in the window "smalltalk" after each step: a click that comes too soon is lost.

1. **An icon.** Click `create`, then two corners of a small box at the left of the free space, all with the left button, and the right button to quit.
2. **Its name.** Click `constant`, type `'double'` and the Down arrow. The window "mouse value" shows what the mouse carries. Click `name`, then the icon with the middle button, and quit with the right one, away from it.
3. **A number.** Click `constant`, type `5` and the Down arrow, and put it in the icon with the middle button. Click `show`, and the icon with the middle button, to see the value and not the name.
4. **Start.** Click `body`, and the icon with the left button. It asks if you want it saved in memory: `n` and the Down arrow. On top it says "remembering...".
5. **Do it once.** Click `+` and a free place at the right. Now, over an icon, the left button takes its value and the middle one leaves what the mouse carries. Take the 5, and leave it in one box of the `+` and then in the other. Click `eval`, and the edge of the `+`: it says 10, and the mouse already carries it. Leave it in your icon.
6. **Stop.** Click `remember`, and press the left button.

That was the program. Put `21` in the icon, as in step 3, click `eval`, and then the icon. It does the steps again, alone, and leaves 42.

<img src="images/double-taught.png" width="48%" alt="An icon with 5, and another one that says 5 plus 5. On top, remembering"> <img src="images/double-of-21.png" width="48%" alt="The icon now has 42">

The factorial is longer, because it has two cases and calls itself. These are the differences:

- Say `y` when `body` asks if you want it saved in memory. The program will look for it there, by its name, when it calls itself.
- `if` brings a box with a question and two arrows. Work out `=`, leave the answer in the box of the question, and `eval` the whole `if`: click it outside its three boxes. It stops, and asks for the branch that it does not know.
- When you have shown a branch, `remember` and stop. To go back to the main program, click `body` and the icon again, move the mouse away, and wait for a second `ok`. The first time, stop there too. The second time press the middle button, "suspend": "stop" takes away the last thing in the list, which the first time is the question, and the second time a step of yours.
- Start with a 1. Then put a 2, and `eval`: it asks for the other branch. There, bring a second factorial from memory: `constant`, `'factorial'`, `memory`, and a free place with the right button. Give it the 2 minus 1, and `eval` it. It already knows that case.

It remembers the same steps as the code printed in the thesis. With a 3 it then runs alone, and says 6.

## Draw an icon, and keep it

<img src="images/houses.png" width="48%" alt="An icon with a small house drawn over it, and three copies of the house beside it"> <img src="images/not.png" width="48%" alt="The icon of the operation not, with a box that says false">

An icon can look as you like. Click `shape`, and an icon with the left button: Pygmalion starts to remember. Click `draw`, the icon again, and then the corners of your drawing with the left button; the middle one ends a line, and the right one quits. Stop with `remember`. Now `copy` the icon: the copies have the shape that you drew. The house took eleven clicks.

To keep an icon, with its value and its program, click `disk`, the icon with the middle button, and type a file name, such as `'fact.st'`. To bring it back, click `disk`, a free place with the left button, and type the name. We saved the factorial that we had shown it, deleted it, brought it back, and it still said 6 for 3. The file is written in Smalltalk, like the factorial below.

`change` moves an icon, makes it larger, or puts it inside another one. `text` writes on the screen. `exit` goes back to Smalltalk, and `init` returns.

If Pygmalion stops, and there is a small hat in the middle of the window "smalltalk", it has met an error and waits: keep the mouse there, type `done` and the Down arrow.

## The factorial of 6

[`factorial.txt`](factorial.txt) is the code that Pygmalion remembered while Smith showed it the factorial of 6, printed on page 183-B of the dissertation. We only changed the places of the icons, for our screen. With the mouse over "smalltalk", type each line and the Down arrow. This is the factorial of 3:

```
filin 'factorial.st'
constant 3
store (6) value
Eval (6)
```

The first makes an icon called "factorial", the sixth of Pygmalion's icons: the menu and the four windows are the first five. If you have made others, its number is higher. The next two put a 3 in it, by way of "mouse value". The last one evaluates it, and you see every step: it takes seven or eight minutes on an Alto, and at the end the icon says 6.

With `constant 6` in place of `constant 3` it takes about twenty minutes, calls itself five times and gives 720. The memory is enough for it. We also saw 24 for 4, and 120 for 5.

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
