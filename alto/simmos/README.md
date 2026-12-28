# SimMOS, trying a chip before making it (1980)

**This recipe has moved to [Interim, `recoveries/alto/simmos`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/simmos), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `simmos`. Its disk is a little different.

**This recipe builds on another one: [JaM](../jam/README.md).** SimMOS runs inside JaM, and its script starts from the pack of that recipe.

SimMOS takes the list of the transistors of a chip and says what comes out for what goes in, before anybody makes it. Martin Newell, who had made the Utah teapot and, with John Warnock, JaM, wrote it at Xerox PARC.
It comes from MOSSIM, which Randy Bryant wrote for Lynn Conway's course on chips, at MIT in the fall of 1978. A version by Chris Terman was used to check the design of the Scheme-79 microprocessor, and Newell started from that one.

Nothing in SimMOS was broken. What nobody had put together was the disk, with the JaM that it wants, and beside it we found a circuit to try it on: **a chip of 581 transistors, `bobrow.sim`, that has some wires loose.**

<img src="images/chip.png" width="98%" alt="Hundreds of small squares, black and white: a regular block of ten rows in the middle, and others around it, along the edges of the chip">

`bobrow.sim`: the 581 transistors, each in the place that the file gives. In black the enhancement ones, which open and close; in white the depletion ones, which bring the power. The drawing is ours.

<img src="images/register.png" width="48%" alt="The Alto's screen: a gate, and then a register where the digits 1101 move one place to the right in each cell"> <img src="images/loose.png" width="48%" alt="The Alto's screen: six rows of digits that go into the chip, and six that come out, two of them all X">

SimMOS on the Alto. On the left, a register of our own: `1101` moves one place in each cell. On the right, the chip, with two outputs that are only `X`.

**There is no Xerox software here**, only a script, a list of addresses, three small programs of ours and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler. The script needs the folders `alto/jam` and `alto/shared` beside this one, so clone the whole repository.

```sh
./build-simmos-pack.sh
```

It writes `simmos.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. It has all of the JaM recipe, and the files of `simmos-files` and `mesa-files`.

## What we found on the way

**It needs an Alto II with 3K of control RAM**, as JaM does.

**It needs another JaM.** The `JaM.Run` of the other recipe is one closed program. SimMOS is added to a `JaM.bcd`, which runs on Mesa. The one kept beside SimMOS fails with `.badbcdfile`; the one of January 1981, in the folder `<JaM>`, works.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 3K of control RAM; we used its core with a small program of ours in place of its
windows. It also runs on our own emulator, Interim. Load `simmos.dsk` in drive 0, and type:

```
Mesa JaM (SimUtil.jam).run (SimMOS.jam).run
```

It takes about two and a half minutes. Wait for `SimMOS` and `>>>` before you type.

**A gate of three transistors.** Each `etrans` is a switch: its first name opens it, and it joins the other two. The `dtrans` brings the power.

```
(a) (GND) (out) etrans (b) (GND) (out) etrans (out) (out) (VDD) dtrans
(ins) [ (a) (b) ] .def (outs) [ (out) ] .def (a) (0011) .def (b) (0101) .def
ins outs arraysim ins arraystrings outs arraystrings
```

It answers `1000 = out`: 1 only when `a` and `b` are 0. It is a NOR gate.

**A shift register.** `Shift.jam` is ours, made as the manual tells. Simulate it with the same last line, `ins outs arraysim ins arraystrings outs arraystrings`:

```
(Shift.jam) .run
```

**The chip.** `Chip.jam`, ours, reads `bobrow.sim` and says what goes into it. It takes more than a minute to read, and then more than two to simulate, with the same line:

```
(Chip.jam) .run
```

`.quit` leaves SimMOS.

## The chip with loose wires

`bobrow.sim` is among Newell's test files, with the date of March 1981. It has 426 enhancement transistors and 155 depletion ones. Nothing beside it says what the chip was for, or who made it. The name could be of Daniel Bobrow, of PARC, but that is a guess.

What goes in by `In1`, `In4` and `TransIn` comes out nine clocks later, `TransIn` turned over. But `Out2` is always 0, and `Out3` and `InvalidOut` are always `X`, which is not known. In the list of transistors we found why:

- node 96, which brings the power to 20 transistors, is not joined to `VDD`;
- nothing drives node 1898, the gate before `Out3`;
- five pairs of nodes on the way to `InvalidOut` are not joined.

`Wires.jam`, ours, joins them. The manual says that this is what JaM is for: "incremental changes to a circuit". Load it after `Chip.jam`, and simulate again:

```
(Wires.jam) .run
```

<img src="images/joined.png" width="48%" alt="The same rows, now with digits in all the outputs">

Now `Out2` and `Out3` also give, nine clocks later, what went in. `InvalidOut` gives an answer too, but we do not know if it is the right one.

We do not know if the chip had these faults or only this file: the manual says that files like this one usually came from a program that read the drawing of the chip. If you know what the chip was, please tell us, with an issue in this repository.

## To read

- [The manual of SimMOS](https://xeroxparcarchive.computerhistory.org/indigo/da/simmos/.SimMOS.press!1.pdf), of December 1980. The history of the first lines comes from it.
- [Lynn Conway's course at MIT, 1978](https://ai.eecs.umich.edu/people/conway/VLSI/MIT78/MIT78.html)

## Thanks

To Martin Newell; to Randy Bryant and Chris Terman; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto;
to PARC and the Computer History Museum, for the archive.

The scripts, our programs and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
