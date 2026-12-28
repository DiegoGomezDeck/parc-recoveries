# Straw, photographs on the page (1980)

**This recipe has moved to [Interim, `recoveries/alto/straw`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/straw), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `straw`.

Straw opens a page that is ready to print, a Press file, and lets you take it apart: every word, line and picture can be chosen, moved, copied or deleted. Joe Maleson wrote it at Xerox PARC.
What made it special were its tools for photographs, ten years before Photoshop: you drag a corner to change the size, crop, turn the picture, or set its black and its white on a scale of grays. Each time, Straw makes the dots again.

Its manual, of August 1980, says that it "works on Altos or D-machines, but performance on Altos is not spectacular". The compiled Straw that survives came later and is only for the D-machines, the Dolphin and the Dorado.
With this recipe an Alto compiles it again.

<img src="images/page.png" width="48%" alt="A page with a row of commas, black and white over black bars, the word Dichromatic in Old English letters, and below a photograph of a ball"> <img src="images/contrast.png" width="48%" alt="The ball with a panel over it: two scales of grays, and a small white flag moved to the left">

<img src="images/brighter.png" width="48%" alt="The ball, brighter, with its light side all white"> <img src="images/crop.png" width="48%" alt="The same ball, cropped by its top right corner">

First, a page of 1980 with our photograph added, saved and opened again. Then the photograph alone: the panel of grays with the flag of the white moved, the brighter picture that comes out, and the same one cropped by a corner.

**There is no Xerox software here**, only a script, our changes, five small files of ours and these notes, with a photograph of ours to try. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## What was missing

- **The photographs.** The last sources had turned them off: "For now, this is a noop on Alto". The code for the Alto was still there, as a comment. We turned it on again, with a copy of each line of the screen in main memory.
- **The extended memory.** The sources follow long pointers into it, which Mesa cannot do on an Alto. We wrote that part again, `LongFSP`: it keeps its lists in main memory. The listing of July 1980 had a version for the Alto, called `XMAlloc`.
- **The copies on the screen.** They ask for them in the way of the Dorado. `AltoBlt`, ours, translates each one for the Alto.
- **A conversion of numbers.** `RealConvert`, for curves, is not in the archive as Straw used it. We wrote it.
- **Lines thinner than a dot.** Straw stopped on a page that had one. Now it draws them with one dot.
- **The checks.** With the switch of Xerox's own notes, which checks the limits of the numbers, cropping stops in the debugger. We compile without those checks.

## Build the pack

You need `bash`, `curl`, `tar`, `patch`, `shasum` and a C compiler. It downloads about 10 MB.

```sh
./build-straw-pack.sh
```

It writes `straw.dsk44`, a Diablo 44 pack with the sources, and checks that it has the sha256 it had for us.

## Compile it

It needs an Alto II with 3K of control RAM and its extended memory. We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2); we used its core with a small program of ours in place of its windows. It also runs on our own emulator, Interim.
Load `straw.dsk44` in drive 0, as a Diablo 44.

1. Type `Install` and Return. Answer `n` to the long dialog, give your name and a name for the disk, and answer `n` to the password. The Alto starts again.
2. Type `@compile-straw.cm@` and Return. It takes about 25 minutes on a real Alto, and less on an emulator without a speed limit.

## Use it

Type `Mesa.image Straw` and Return. A list shows the Press files of the disk: click one with RED, the left button. `yyy-t.press` is a page of 1980, and `sphere.press` is our photograph.
A page with a photograph takes more than a minute, and so does each change: wait until the picture is complete.

- **Choose something**: BLUE, the right button, on it.
- **Move it**: click with RED the place where it should go, and press CTRL-X.
- **Copy, delete, bring back**: CTRL-C, CTRL-D and CTRL-U.
- **Add another file to the page**: CTRL-I, and click its name with RED.
- **Change the grays**: YELLOW, the middle button, inside the photograph. In the panel, drag the black flag or the white flag with RED, and move the pointer out of the panel.
- **Change the size**: drag a corner of the photograph with BLUE. An edge stretches it.
- **Crop**: the same, a little inside the corner or the edge, where the pointer shows a square with an arrow.
- **Turn it**: more inside, where the pointer is a small arrow, press BLUE and release it. At the top right corner it turns 90 degrees.
- **Save**: CTRL-O, a name that ends in `.press`, and Return.
- **Leave**: CTRL-Q.

A photograph keeps its black and its white in the file only if it also says how to print it, with an angle and a number of lines. Without that, PARC's code saves it and the next time it opens black. Ours says it.

We did all of this on ContrAlto 2. We did not print the pages.

## Thanks

To Joe Maleson and Doug Wyatt; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, the changes, our files and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
