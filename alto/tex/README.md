# TeX of Xerox PARC (1980), a partial backport to the Alto

**This recipe has moved to [Interim, `recoveries/alto/tex`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/tex), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demos `tex` or `network-tex`. The second one prints on a Dover.

Donald Knuth wrote the first TeX in 1978, for the machines of Stanford. At Xerox PARC, Doug Wyatt wrote it again in Mesa. The sources are in the archive, `[Cyan]<Tex>MesaTex79Sources`,
with changes until September 1980, but no compiled copy, and the files with the measures of the fonts are lost. With this recipe you compile TeX on the Alto itself, and it sets pages with formulas.

**It is a partial backport.** The sources that survive were finished for the Dolphin and the Dorado, the successors of the Alto. They name the Alto II XM too, but there the part that draws on the screen stops with an error: `AltoBitBlt not implemented`.
We wrote that part, and changed how a page is kept in memory; the rest is as PARC left it. An earlier version may have run on an Alto: we found nothing that says so.

<img src="images/mathematics.png" width="98%" alt="A printed page, Mathematics in Computer Modern, with the roots of a quadratic equation, a sum and an integral">

<img src="images/letters.png" width="98%" alt="A printed page, TeX on the Xerox Alto, in Times Roman, with a formula">

Two pages that TeX set on an Alto, printed on the Dover that [ContrAlto 2](https://github.com/jdersch/Contralto2) emulates. The first uses Computer Modern, Knuth's own letters, as they were in 1980; the second, the letters of the Alto.
The words are ours. The letters come from the files of Clover, a Dover laser printer in the offices of PARC.

<img src="images/preview.png" width="48%" alt="The Alto's screen, with the page of formulas and, below, what we typed"> <img src="images/compile.png" width="48%" alt="The Alto's screen while the compiler of Mesa works on TeX">

On the left, the Alto shows the page before it is printed. On the right, the Alto compiles TeX.

**There is no Xerox software here**, only two scripts, our changes to three of the sources, two documents and these notes. The main script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## What was missing

- **A compiled TeX.** The sources have 72 modules for Mesa 6. They compile and bind on the Alto, with one more file, `BcplOps.bcd`.
- **The page on the screen.** The source says of that part: "won't work on Alto". Its definitions are "for AltoIIXM and D-machines", but only the drawing of the D-machines, the Dolphin and the Dorado, was there. We wrote that of the Alto. It draws all the letters with one font, so ligatures and the signs of mathematics look wrong there; on paper they are right.
- **The pages in the memory.** TeX builds a page in the extended memory, one byte at a time, and on the emulated Alto it came out as garbage. We changed it to write whole words.
- **The measures of the fonts.** `tex-metrics`, a script of ours, makes them again: those of Computer Modern from files of December 1980 in a newer format, and those of Times Roman, Helvetica and Hippo from the fonts of the printer, `Spruce.Fonts` of Clover, of June 1984.
- **The files of macros.** `basic.tex` is lost too, so our documents say everything that they need.

## Build the pack

You need `bash`, `curl`, `tar`, `patch`, `python3`, `shasum` and a C compiler. It downloads about 40 MB.

```sh
./build-tex-pack.sh
```

It writes `tex.dsk44`, a Diablo 44 pack with the sources, and checks that it has the sha256 it had for us.

## Compile it

It needs an Alto II with 3K of control RAM and its extended memory. We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2); we used its core with a small program of ours in place of its windows. It also runs on our own emulator, Interim.
Load `tex.dsk44` in drive 0, as a Diablo 44.

1. Type `Install` and Return. Answer `n` to the long dialog, give your name and a name for the disk, and answer `n` to the password. The Alto starts again.
2. Type `@compile-tex.cm@` and Return. It compiles the 72 modules and joins them, which takes about 40 minutes on a real Alto, and less on an emulator without a speed limit.

## Use it

1. Type `Mesa.image Tex` and Return, and wait for the `*`.
2. Type `\input demo` and Return, and then `\input math` and Return. Each page appears on the screen, in half a minute or so.
3. Type `\end` and Return. TeX leaves the pages in `demo.press`.

Type `Type math.tex` to see how it is written. It is the TeX of 1979: `\:a=TR10` names a font, and `$$` begins a formula. In `math.tex` a subscript is a byte with the value 1.

## Print it

The printer is another Alto on the same network, with Spruce, Xerox's print server, and a Dover, which ContrAlto 2 turns into a PDF file. It needs the fonts of Clover, which come with ContrAlto 2.

| | TeX | Printer |
|---|---|---|
| Alto | Alto II, 3K of control RAM | Alto II, 1K of control RAM |
| Host address, in octal | 101 | 102 |
| Drive 0 | `tex.dsk44`, as a Diablo 44 | [`spruce-server.dsk`](https://raw.githubusercontent.com/jdersch/Contralto2/158729572672b2c39f45021a352ae6a5a37c71a2/Contralto/Disks/spruce-server.dsk) |
| Trident 0 | | `spruce-server.dsk300`, from `spruce-server-t300.zip` |

1. In ContrAlto 2, enable printing for the printer.
2. On the printer type `Spruce Server` and Return.
3. On the Alto of TeX type `Empress 102'#/H demo.press` and Return. It answers `Transmission proceeding...Done`, and in about a minute the printer says `Printing Complete`.

There are three sheets: the two pages, and one of Spruce. That one says that it changed each Computer Modern font for the same one. We do not know why it does; the letters are right.

The small program of ours joins the two Altos with a cable. What we know about networks in ContrAlto 2 itself is in [the recipe of the Gateway](../gateway/README.md).

## Thanks

To Donald Knuth, for TeX and Computer Modern; to Doug Wyatt; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts, the documents and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
