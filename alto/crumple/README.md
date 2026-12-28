# Crumple, small and secret files (1977)

**This recipe has moved to [Interim, `recoveries/alto/crumple`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/crumple), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `crumple`.

Crumple writes a file again with fewer bits, and can lock it with a key of nine characters. If the key is wrong, it answers:

> MY GOD!  YOU CAN'T BELIEVE HOW SORRY I AM
> but I can't uncrumple Secret.txt-CY

This recipe builds a disk with Crumple II, of November 1, 1977, Bravo, and a letter that says where the biscuits are.

<img src="images/locked.png" width="48%" alt="The letter, locked: a page of signs without meaning"> <img src="images/sorry.png" width="48%" alt="MY GOD! YOU CAN'T BELIEVE HOW SORRY I AM, but I can't uncrumple Secret.txt-CY">
<img src="images/back.png" width="48%" alt="The file has been successfully un-crumpled. Do you want to call BRAVO?"> <img src="images/letter.png" width="48%" alt="The letter in Bravo">

The letter, locked; the answer to a wrong key; the answer to the right one; and the letter in Bravo. The images show the top of the screen.

**There is no Xerox software here**, only a script, these notes and a letter of ours. The script downloads the programs from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-crumple-pack.sh
```

It writes `crumple.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 1K of control RAM and as an Alto I; we used its core with a small program of ours in place of its
windows. Load `crumple.dsk` in drive 0.

1. Type `Crumple Secret.txt` and Return. `File is compressed to 57.7% of original size`, in a new file, `Secret.txt-CR`. Return leaves Crumple.
2. Type `Crumple/c Secret.txt` and Return, to lock it. It asks `ARE YOU ABSOLUTELY SURE ABOUT ENCRYPTION?`: press Return. Type a key of nine characters, such as `alto-1973`. It starts at the ninth, without Return. The new file is `Secret.txt-CY`. Return leaves Crumple.
3. Type `Type Secret.txt-CY` and Return to look at it. The space bar answers `More?`
4. Type `Delete Secret.txt` and Return.
5. Type `Crumple Secret.txt-CY` and Return, and a wrong key: `alto-1974`.
6. The same command, with your key. It asks if you want to call Bravo: press Return, and in a minute or two you can read the letter.

## What we do not know

We found neither its manual nor its source, so we do not know who wrote it, nor its method. The program says `NEW CYPHER` beside its date. Do not trust it with a real secret.

## Thanks

To the author of Crumple; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, the letter and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
