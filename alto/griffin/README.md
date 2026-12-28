# Griffin, color illustrations (1981)

**This recipe has moved to [Interim, `recoveries/alto/griffin`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/griffin), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `griffin`. Its disk has two more pictures.

Griffin draws illustrations made of lines, curves, filled areas and text, with the mouse and menus. They were meant to be printed in color, on PARC's
Puffin and Pimlico printers. The screen of the Alto is black and white, so each color appears there as a pattern. Its guide, by Maureen Stone, is of October 1981, and
this version of the program is of December.

This recipe puts it on a pack for an emulated Xerox Alto, with eight pictures from PARC. One of them, `AltoCover`, shows three Altos joined by a ring.

<img src="images/griffins.png" width="48%" alt="Three griffins drawn with Griffin">
<img src="images/altos.png" width="48%" alt="Three Altos joined by a ring">
<img src="images/cat.png" width="48%" alt="A cat drawn with Griffin">

Three of the pictures of PARC: griffins, three Altos on a ring, and a cat.

**There is no Xerox software here**, only a script, a list of addresses and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script. The pictures have authors too.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-griffin-pack.sh
```

It writes `griffin.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. The files it adds to the operating system are in
`griffin-files`. There are many more pictures [in the archive](https://xeroxparcarchive.computerhistory.org/indigo/griffin/pics/.index.html): add a line for each one you want, and the new
sha256 of the pack to the script.

## What we found on the way

**It needs an Alto II with 3K of control RAM.** The guide asks for "Mesa6 proms". With 1K the screen stays blank.

**It is slow.** The cat takes about two and a half minutes of the Alto's time; the others, more. It is not hung.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 3K of control RAM, and on our own emulator, Interim. For ContrAlto 2 we used its core with a
small program of ours in place of its windows. Load `griffin.dsk` in drive 0.

1. Type `Griffin` and Return. A row of menus appears at the top.
2. Press the left button on *Files*.
3. Press it on the name of a picture, such as *cat*, and then on *Restore*. In the other order Griffin asks for a name first.
4. Wait: it paints one shape after another, from the back to the front.
5. *Quit*, and *Yes*, leave the program.

We have opened pictures. We have not drawn new ones, saved them or printed them.

## To read

- [How to use Griffin](https://xeroxparcarchive.computerhistory.org/indigo/griffin/release/.HowToUseGriffin.press!2.pdf), by Maureen Stone, October 1981

## Thanks

To Maureen Stone and the other authors of Griffin and of its pictures; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to
Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
