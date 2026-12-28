# Beads, squeezing a chip (1979)

**This recipe has moved to [Interim, `recoveries/alto/beads`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/beads), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `beads`.

**This recipe builds on another one: [Mesa 5](../mesa-5/README.md).** The compiler and the binder that make Beads come from its packs.

Will Crowther wrote the first adventure game, *Colossal Cave Adventure*. At Xerox PARC he wrote Beads. It takes a loose drawing of the transistors and wires of a piece of a chip, and brings them together
until the rules of the factory do not let them be any nearer. The smaller a chip is, the less it costs.

You see it work: it squeezes the drawing from top to bottom, then from side to side, and starts again, and it bends the wires where that helps.

<img src="images/inverters-loose.png" width="48%" alt="A loose drawing: gray lines, black lines that cross them, and black squares at the corners"> <img src="images/inverters-squeezed.png" width="48%" alt="The same pieces, now one against the other, and larger on the screen">

<img src="images/cell-loose.png" width="48%" alt="A larger drawing, with many lines and white between them"> <img src="images/cell-squeezed.png" width="48%" alt="The same drawing, with hardly any white">

Above, two inverters, just after the first squeeze and after a minute. Below, a cell of 14 transistors, near the start and at the end, three and a half minutes later. When a drawing gets smaller, Beads shows it larger: the inverters went from 168 x 206 units to 42 x 39.
The pictures are the corner of the screen that Beads uses.

**There is no Xerox software here**, only a script, some lists, a command file of ours and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## What was missing

**The program.** The archive keeps the sources of Beads, in `beads23.dm`, of March 1980, but not the program. An Alto compiles it again with Xerox's own compiler. We changed nothing in PARC's sources.

**Which version.** Three things in the same folder do not work on an Alto. `beads24.dm`, of December 1980, needs parts of Cedar, which was for later machines. `bwires.dm`, a larger version of Wires, wants memory that an Alto does not have.
And the drawings of Wires, the program by Rob Fowler that finds the way for the wires before Beads squeezes them, stop this Beads with an error. We left Wires out.

## Build the pack

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler. The script needs the folders `alto/mesa-5` and `alto/shared` beside this one, so clone the whole repository.

```sh
./build-beads-pack.sh
```

It writes `beads.dsk44`, a Diablo 44 pack with the sources, and checks that it has the sha256 it had for us.

## Compile it

It needs an Alto II with 3K of control RAM: with 1K it falls into Swat, the debugger. We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2); we used its core with a small
program of ours in place of its windows. It also runs on our own emulator, Interim. Load `beads.dsk44` in drive 0, as a Diablo 44.

1. Type `Install` and Return. Answer `n` to the long dialog, give your name and a name for the disk, and answer `n` to the password. The Alto starts again.
2. Type `@compile-beads.cm@` and Return. It takes less than 15 minutes on a real Alto, and less on an emulator without a speed limit.

## Use it

1. Type `Mesa beads` and Return, and wait for `input file name=`.
2. Type `noop2` and Return. It is a drawing of Crowther's, of August 30, 1979: two inverters, one after the other.
3. Beads asks some questions. Type `nnmny`, and Return at the last one.
4. Watch it for about a minute. Light gray is metal. Where an almost black wire crosses a dark gray one there is a transistor. The black squares join two layers. When the drawing gets small, Beads shows it larger.
5. When it stops, RED, the left button, takes a point to the lower left corner, and YELLOW, the middle one, shows larger what is below it and to its left. BLUE, the right one, shows it all again.
6. `p` writes the drawing in a Press file, and `q` leaves it. It asks if you want to write a file: answer `n`. Then it asks for another drawing: Return alone goes back to the Executive.

Start Beads again for each drawing. A second one without leaving Beads falls into Swat, on ContrAlto 2 and on Interim. We do not know why.

`half` is a larger one, with 14 transistors and 101 wires. It takes about four minutes. Its file does not say what it is for. `bend` and `bend2` are small tests of the wires.

At the third question, `m` is the size of the picture. With `s`, larger, the memory runs out.

## To read

- [The files of Beads and Wires](https://xeroxparcarchive.computerhistory.org/indigo/beads/.index.html), in the archive of PARC
- [Will Crowther](https://en.wikipedia.org/wiki/William_Crowther_(programmer)), in Wikipedia
- [SimMOS](../simmos/README.md), another recipe, says if a chip will work before anybody makes it

## Thanks

To Will Crowther, and to Joe Maleson, who wrote the part that draws; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto;
to PARC and the Computer History Museum, for the archive.

The script, the lists and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
