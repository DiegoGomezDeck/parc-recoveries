# The chip of the optical mouse (1981)

**This recipe has moved to [Interim, `recoveries/alto/optical-mouse`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/optical-mouse), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `optical-mouse`.

**This recipe builds on another one: [The disk of Stanford](../stanford-disk/README.md).** Icarus, the program that draws chips, comes from its pack.

In 1980, the mice of PARC had a ball that got dirty. Richard Lyon drew by hand, on an Alto, a chip that sees: 16 light sensors and the logic that follows a pattern of dots, all on one piece of silicon.
To test the first one he wired it to the mouse port of his Alto. "When I got the cursor to move in all directions, I declared success."

Martin Haeberli drew a second one, and Xerox sold the optical mouse with its workstations. The archive of PARC keeps the drawing of a chip signed by the two. Here an Alto opens it again in Icarus, and SIF, another program of PARC, writes it in the format for making chips.

<img src="images/chip-in-icarus.png" width="48%" alt="Icarus on the Alto, with the whole chip in its lower window and the names of its signals"> <img src="images/eyes-in-icarus.png" width="48%" alt="Icarus with the 16 light sensors of the chip, from P11 to P44">

The Alto with the drawing open in Icarus: the whole chip, and its 16 light sensors, from `P11` to `P44`.

<img src="images/chip-black-and-white.png" width="48%" alt="The chip in black and white, with a pattern for each layer"> <img src="images/chip-color.png" width="48%" alt="The chip in colors, a color for each layer">

The same chip, drawn by a script of ours from the file that SIF wrote. **The colors are ours**, not PARC's: green is diffusion, red polysilicon, blue metal, yellow implant, and black the contacts. On the left, each layer has the pattern that Icarus gives it on the screen of the Alto; the size and the way the patterns mix are ours.

**There is no Xerox software here**, only some scripts, two lists, these notes and the pictures. The scripts download the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run them.

## What to look for

- Xerox PARC, VLSI Systems Design Area, in one corner, and the names of the authors, Richard F. Lyon and Martin P. Haeberli, in the opposite one.
- In another corner, `LYON` and `EYE` cross at the Y, and the O of Lyon is an eye.
- In the last one, a field of dots with a grid of 4 x 4 over it. We take it for the pad of the mouse, and what the chip sees of it.

PARC's own count, in a file beside the drawing, gives 2,213 transistors.

## What was missing

**A program that opens the drawing.** The archive has `NewMouseRev3.ic`, of December 1981, in the format of Icarus, but not Icarus. We found it on the disk of Stanford.

**The size.** The file does not say how large the chip is. SIF asks for it, and offers 2 microns for each unit of the design rules. With 2.5, the chip is 3.2 x 4.07 mm, the size that Lyon and Haeberli published for their second chip. So 2.5 is **a deduction**, and also that this is that chip.

## Build the pack

You need `bash`, `curl`, `gzip`, `tar`, `shasum`, a C compiler and `python3`, with [Pillow](https://python-pillow.org) for the pictures. The scripts need the folders `alto/stanford-disk` and `alto/shared` beside this one, so clone the whole repository.

```sh
./build-optical-mouse-pack.sh
```

It writes `optical-mouse.dsk`, a Diablo 31 pack with the drawing, Icarus and SIF, and checks that it has the sha256 it had for us.

## See the chip on the Alto

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), as an Alto II; we used its core with a small program of ours in place of its windows. Load `optical-mouse.dsk` in drive 0.
RED is the left button of the mouse, and BLUE the right one. In the menu, click a command with RED and press Esc.

1. Type `icarus2` and Return, and Return again to its question. The two windows appear in a few seconds.
2. `Get Drawing`, Esc, `NewMouseRev3` and Return. It takes about half a minute. The chip appears in the upper window as an empty frame.
3. Click `Top`, in the row between the windows, type `3` and Esc: now nearly all of the frame fits. In the same way, put `VisMag` at `5` and `Bot` at `8`.
4. Hold Space and click with BLUE inside the frame of the chip, a quarter of the way from its left side and halfway down. The small frame of the lower window moves there.
5. `Symbols`, Esc. The menu changes. `Visible`, Esc, and Esc again, for all the parts of the chip. Then `Outlines off` and Esc, only one. In about 40 seconds the lower window shows the 16 sensors.
6. For the whole chip, hold Space, click with BLUE in the middle of the frame, wait until it stops drawing, and put `Bot` at `5`. An Alto needs about six minutes to draw it. An emulator without a speed limit needs much less.

Do not press Esc more times than these: with nothing else to confirm, it deletes the chip from the screen. One more Esc brings it back. The file does not change unless you use `Save Drawing`.

## Make the pictures

SIF needs an Alto II with 3K of control RAM. With 1K it stops after the name of the file.

1. Type `sif` and Return. Answer `NewMouseRev3`, Return alone for the name of the new file, `1`, and `250/3`, which is 2.5 microns, each with Return.
2. It works for about two minutes without a word, and goes back to the Executive.
3. Close the emulator, so that it writes the pack, and run this beside it:

```sh
./draw-chip.sh optical-mouse.dsk
```

It takes the drawing out of the pack, as `optical-mouse.cif`, and writes `optical-mouse-black-and-white.png` and `optical-mouse-color.png`. The format, CIF, is the one of the book of Mead and Conway. We have not tried the file in other programs.

SIF also ran on our own emulator, Interim, and wrote the same drawing.

## To read

- [The optical mouse in the archive of PARC](https://xeroxparcarchive.computerhistory.org/phylum/omouse/.index.html), with its later versions
- [The Optical Mouse: Early Biomimetic Embedded Vision](https://research.google/pubs/the-optical-mouse-early-biomimetic-embedded-vision/), Richard F. Lyon tells the story; the words above are from there
- [Designing and Testing the Optical Mouse](https://dicklyon.com/tech/OMouse/DesigningTestingOMouse.pdf), by Lyon and Haeberli
- [Beads](../beads/README.md) and [SimMOS](../simmos/README.md), two other recipes about chips

## Thanks

To Richard F. Lyon and Martin P. Haeberli, for the chip; to Douglas Fairbairn and James Rowson, for Icarus, and to Martin Newell and Fitzpatrick (the files give only the surname), for SIF; to Al Kossow, for bitsavers; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files);
to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts, the lists and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the scripts download, or the chip that the pictures show.
