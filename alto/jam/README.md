# JaM, before PostScript (1981)

**This recipe has moved to [Interim, `recoveries/alto/jam`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/jam), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `jam`.

JaM is a small language that keeps everything on a stack and draws. John Warnock and Martin Newell made it at Xerox PARC. The Computer History Museum
[calls it "the predecessor to PostScript"](https://computerhistory.org/blog/postscript-a-digital-printing-press/): Warnock left in 1982 to found Adobe with Charles Geschke.
If you know PostScript you can already read it: `.moveto`, `.translate`, `.rotate`, `.dup`, `.exch`, `.def`.

This recipe puts it on a pack for an emulated Xerox Alto. The screen says `JaM of 10-Feb-81`.

<img src="images/tree.png" width="48%" alt="The word TREE drawn with smaller TREEs">
<img src="images/rays.png" width="48%" alt="120 rays around a point">

The program `tree.jam`, and the 120 rays of the example below.

**There is no Xerox software here**, only a script, a list of addresses and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-jam-pack.sh
```

It writes `jam.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. The files it adds to the operating system are in `jam-files`.

## What we found on the way

**It needs an Alto II with 3K of control RAM.** It is written in Mesa 6. With 1K the screen stays blank.

**It needs `MesaFont.strike`.** Without that font it falls into Swat, the debugger. The museum keeps it in another folder, Stanford's.

**The programs around it are of other versions.** The `.jam` files next to JaM's own sources write procedures between braces, `{ }`, a later form that
this version does not read. It wants `( ) .cvx`. We use a `util.jam` that writes them so.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 3K of control RAM; we used its core with a small program of ours in place of its
windows. We also ran JaM, with other `.jam` files, on our own emulator, Interim. Load `jam.dsk` in drive 0.

Type `JaM` and Return, and wait for the `*`. You draw on the lower part of the screen.

These lines draw 120 rays around a point:

```
300 300 .translate
120 (0 0 .moveto 250 0 .drawto 3 .rotate) .cvx .rept
```

`tree.jam` is a program of PARC. It writes the word TREE, where each E is the T of a smaller TREE, on its side. Start the Alto again, type `JaM`, and then:

```
(util.jam) .run
(tree.jam) .run
20 230 .translate 2 2 .scale 6 tree
```

Loading `util.jam` takes about a minute. It prints a `*` for each line; wait until they stop before you type.

We have not tried printing, or the drawing commands that wait for the mouse.

## To read

- [The manual of JaM](https://xeroxparcarchive.computerhistory.org/indigo/jam/.JaMManual.press!1.pdf)
- [PostScript: a digital printing press](https://computerhistory.org/blog/postscript-a-digital-printing-press/), by the Computer History Museum

## Thanks

To John Warnock, Martin Newell and Doug Wyatt, whose name is on this version; to hsnaves, for [palo](https://github.com/hsnaves/palo) and
[alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
