# Mesa 6 (1980)

**This recipe has moved to [Interim, `recoveries/alto/mesa-6`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/mesa-6), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `mesa6`.

Alto/Mesa 6.0, of October 1980, with its compiler, binder and debugger, on a Diablo 44 pack that an Alto can read.

<img src="images/triangles.png" width="400" alt="Triangles drawn by a Mesa 6 program">

The program `triangles`, on Alto/Mesa 6.0.

**There is no Xerox software here**, only a script and these notes. The script downloads the files from the sites that publish them. The Computer
History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler.

```sh
./build-mesa6-pack.sh
```

It writes `mesa6.dsk44`, and checks that it has the sha256 it had for us.

## What was in the way

The museum's `Mesa6-14.bfs!4` is a pack of **14 sectors per track**. The disks of the Alto have 12: this one was made for the later machines of PARC
that emulated an Alto. We know of no emulated Alto that starts from it.

So the script does not convert the pack: it formats a new one of 12 sectors, puts the Alto's operating system on it, from another public pack, and copies
the files one by one. It leaves out five that belong to the old pack itself, such as its directory and its map of pages.

## Use it

We ran it on an Alto II XM with 1K of control RAM, on [ContrAlto 2](https://github.com/jdersch/Contralto2) and on our own emulator, Interim. For ContrAlto 2 we used its core with a small
program of ours in place of its windows. On ContrAlto 2 set as an Alto I, `Mesa PressOut triarithimpl triangles` runs too.

1. Load `mesa6.dsk44` in drive 0, as a Diablo 44.
2. The operating system has to be installed once: type `Install`, answer `n` to the long dialog, Return to your name and to the name of the disk, and `n` to the password. The Alto starts
again.
3. Type `Mesa PressOut triarithimpl triangles`: a Mesa 6 program that draws.

We did those steps on both emulators. Draw and Neptune start on Interim. Bravo and Sil do not: they fall into Swat, the debugger, and we have not looked for
the cause.

## Thanks

To hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
