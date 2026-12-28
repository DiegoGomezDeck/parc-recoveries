# Repairing the disk of Stanford (1981)

**This recipe has moved to [Interim, `recoveries/alto/stanford-disk`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/stanford-disk), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demos `stancsl` or `icarus`.

A disk pack of the Computer Science Department of Stanford, which had Altos given by Xerox. It is very probably the disk of the photos in
"The Xerox Alto Computer", the article by Thomas A. Wadlow in BYTE of September 1981, or a sibling of it: its Neptune shows the same heading,
`Stanford / CSD`, and the file names that can be read in the photo are all on it.

The image is public, in the collection of [bitsavers](http://www.bitsavers.org/), but every command that we typed hung it. The recipe repairs that.

<img src="images/damaged.png" width="48%" alt="The damaged disk, hung after typing Neptune">
<img src="images/repaired.png" width="48%" alt="Neptune open on the repaired disk">

The damaged disk, hung after typing `Neptune`, and the repaired one.

**There is no Xerox software here**, only a script and these notes. The script downloads the files from the sites that publish them. The Computer
History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `gzip`, `python3` and `shasum`.

```sh
./build-stanford-pack.sh
```

It writes `stanford.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. The script:

1. Downloads `stancsl.dsk`, the damaged image, from the mirror of bitsavers in [alto_files](https://github.com/hsnaves/alto_files), by hsnaves.
2. Downloads another version of the Executive, `executive.run!12`, from the museum.
3. Writes over the damaged words those of the other version, with `repair-pack-sector`.

## What was broken

The Executive is the program that reads the commands. In this image 106 words of its page 14, in sector 42 of the pack, are garbage. It starts and
asks for the user's name, and then hangs on the first command.

The rest of that page, and the pages around it, are the same as in version 12 of the museum but for the addresses of some statics, which moved. Three
of them are in the damaged words. We saw two move in code that is not damaged (1034 to 1052, and 1046 to 1064, in octal). The third, 1121 to 1132, is
**a deduction**: in this file, static 1132 points where the procedure of 1121 would be if it had moved like its neighbours.

So this is a repair, not the original page. We know of no other copy of this version of the Executive to compare it with.

## Use it

We ran it on an Alto II XM with 1K of control RAM, on [ContrAlto 2](https://github.com/jdersch/Contralto2) and on our own emulator, Interim. For
ContrAlto 2 we used its core with a small program of ours in place of its windows. On ContrAlto 2 set as an Alto I we logged in and opened Neptune too. Load `stanford.dsk` in drive 0.

1. Wait for `User Name:`, about 40 seconds. It looks for a server on the network first.
2. With no server, any name and any password will do: `alan` and Return for both.
3. It says `Unable to authenticate` and, after about half a minute, shows its prompt, `>`.
4. Type `Neptune` and Return for the file manager of the photo. `Quit` leaves it.

Draw, Icarus (`icarus2`), Laurel, Markup, Sil and Bravo start too. We used Draw and Neptune, and only started the others, all of
that on Interim. On ContrAlto 2 we logged in and opened Neptune.

The pack has no file for Swat, the debugger, so a program that fails hangs and shows nothing.

## Thanks

To Al Kossow, for bitsavers; to hsnaves, for alto_files; and to PARC and the Computer History Museum, for the archive.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
