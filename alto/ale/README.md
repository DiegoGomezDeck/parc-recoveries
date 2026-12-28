# ALE, plans of a house (1980)

**This recipe has moved to [Interim, `recoveries/alto/ale`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/ale), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `ale`.

ALE draws lines and labels to scale, in feet and inches, and prints them at so many sixteenths of an inch per foot. It came with a drawing, `Details.ale`, which
is the plan of a kitchen, with its walls, counters and a laundry shed. The archive names Sweet as the author of the program, in the fall of 1980, and of the drawing, in 1982.

This recipe puts both on a pack for an emulated Xerox Alto.

<img src="images/kitchen.png" width="400" alt="The plan of a kitchen, with walls, counters and dashed lines">

The drawing that came with ALE.

**There is no Xerox software here**, only a script, a list of addresses and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-ale-pack.sh
```

It writes `ale.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. The files it adds to the operating system are in `ale-files`.

## What we found on the way

**It needs an Alto II with 3K of control RAM.** With 1K it falls into Swat, the debugger.

**`ALE.run` is enough.** The folder also has `ALE.image`, the same program for those who had Mesa on their disk, and fonts that it does not need.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 3K of control RAM; we used its core with a small program of ours in place of its
windows. It also runs on our own emulator, Interim. Load `ale.dsk` in drive 0.

1. Type `ALE` and Return, and wait for the grid of dots.
2. Hold Ctrl and press `I`. It asks `Input from file:`.
3. Type `Details.ale` and Return. The plan appears.

Drawing takes both hands: the mouse for the points and the keyset, the five keys beside the keyboard, for commands such as Draw and Move. We have not tried that, or printing.

## To read

- [The commands of ALE](https://xeroxparcarchive.computerhistory.org/ivy/sweet/alto/ale/ALE.doc!1), in the archive of the museum

## Thanks

To Sweet; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
