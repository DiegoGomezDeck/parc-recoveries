# ViewData, surfaces in 3D from a table of numbers (1977)

**This recipe has moved to [Interim, `recoveries/alto/viewdata`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/viewdata), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `viewdata`. Its table of numbers is another one.

ViewData draws a table of numbers as a surface, and lets you look at it from another side: with the mouse you say where three corners of the table go, and how high the numbers rise.
Its [manual](https://xeroxparcarchive.computerhistory.org/_cd8_/altodocs/VIEWDATA.TTY!2) does not name its author. This recipe builds a disk with the program, of September 22, 1977, and a table to draw.

<img src="images/first-view.png" width="48%" alt="A surface with a peak in the middle, as ViewData draws it first"> <img src="images/new-view.png" width="48%" alt="The same surface from another side, and higher">

On the left, the first drawing. On the right, the same table from the corners that we clicked, with the peak higher.

**There is no Xerox software here**, only two scripts and these notes. The script downloads the program from the site that publishes it. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler.

```sh
./build-viewdata-pack.sh
```

It writes `viewdata.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## What was missing

The manual offers a sample, `Test.Data`. We did not find it in the archive, so `write-surface` writes one of ours: a peak with its ripples. It has the size that ViewData expects if you only press Return: 1,024 words that it skips,
and then 100 rows of 30 numbers. To draw your own table, write it as signed numbers of 16 bits, high byte first, and answer the questions with its size.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 1K of control RAM; we used its core with a small program of ours in place of its
windows. Set as an Alto I it draws the first view too. Load `viewdata.dsk` in drive 0. On the mouse of the Alto, RED is the left button, YELLOW the middle one and BLUE the right one.

1. Type `ViewData` and Return. Press Return four times: the name of the file, the header and the two sizes. It takes about a minute to draw.
2. For another view, click YELLOW. Then click RED on three corners, one after another round the table: we chose the left, the bottom and the right.
3. Last, click RED straight above the first corner: the higher, the taller the peak.
4. To zoom, click RED. Then click two opposite corners of the part that you want to see.

BLUE goes back to the whole. The three buttons at once offer to write the drawing as a Press file, for the printer. We did not try those two.

## Thanks

To the author of ViewData; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
