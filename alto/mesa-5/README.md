# Mesa 5 (1979)

**This recipe has moved to [Interim, `recoveries/alto/mesa-5`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/mesa-5), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `mesa5`.

Mesa was the language of PARC for large programs, with modules, strong types and processes. This is the disk of a programmer of Alto/Mesa 5.0, of
November 1979: compiler, binder, debugger, Bravo 7.5 and Neptune, on two Diablo 44 packs.

<img src="images/tachy.png" width="400" alt="Black shapes drawn by a Mesa 5 program">

The program `tachy`, on Alto/Mesa 5.0.

**There is no Xerox software here**, only a script and these notes. The script downloads the files from the sites that publish them. The Computer
History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the packs

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler.

```sh
./build-mesa5-packs.sh
```

It writes `mesa5-dp0.dsk44` and `mesa5-dp1.dsk44`, and checks that they have the sha256 they had for us.

## What was in the way

The museum keeps this disk as one file, `Mesa5.bfs!1`: what CopyDisk, the Alto's program to copy disks, sent over the network. It is not an image that an
emulator can load, and it holds **two drives in one stream**, which `par`, the disk tool of palo, does not accept.

`split-two-drive-copydisk` reads each page's real disk address, where one bit says the drive, and writes one stream for each. Then `par`, compiled
for the 406 cylinders of the Diablo 44, turns them into two packs. The two drives are one file system, so they have to be loaded together.

## Use it

We ran it on an Alto II XM with 1K of control RAM, on [ContrAlto 2](https://github.com/jdersch/Contralto2) and on our own emulator, Interim. For ContrAlto 2 we used its core with a small
program of ours in place of its windows. On ContrAlto 2 set as an Alto I, `Mesa tachy` runs too.

1. Load `mesa5-dp0.dsk44` in drive 0 and `mesa5-dp1.dsk44` in drive 1, both as Diablo 44.
2. At the prompt type `Mesa tachy`: it starts Alto/Mesa 5.0 and a program that draws.
3. `Mesa` alone gives its prompt. `Compiler`, `Binder`, `Bravo` and `Neptune` start too.

On ContrAlto 2 we ran only `Mesa tachy`. We have not compiled a program.

## Thanks

To hsnaves, for [palo](https://github.com/hsnaves/palo); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
