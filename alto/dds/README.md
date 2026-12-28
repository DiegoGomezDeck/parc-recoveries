# DDS, a file manager with the mouse (1980)

**This recipe has moved to [Interim, `recoveries/alto/dds`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/dds), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `dds`.

The Executive of the Alto lists the names of the files, and little more. DDS, the Descriptive Directory System, puts them in a window: you sort them, choose them by a part of the name, read them where they are, and
delete them, rename them or open them in Bravo, with the mouse. It also draws what fills the disk. Its [manual](https://xeroxparcarchive.computerhistory.org/indigo/altosource/ALTOUSERSHANDBOOK.DM!2_/.DDS.bravo.html), a chapter of the Alto User's Handbook, calls it "a front end for the Alto file system".

This recipe builds a disk with DDS 1.18.1, of August 26, 1980, Bravo, and some memos and recipes to put in order.

<img src="images/chart.png" width="48%" alt="The disk as a bar, where each file is as tall as its pages"> <img src="images/contents.png" width="48%" alt="Three memos, with their texts under their names">

On the left, the whole disk: each file is as tall as the pages that it takes. On the right, only the memos, with what they say, after we deleted one.

**There is no Xerox software here**, only a script, these notes and some memos and recipes of ours. The script downloads the programs from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-dds-pack.sh
```

It writes `dds.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 1K of control RAM and as an Alto I; we used its core with a small program of ours in place of its
windows. Load `dds.dsk` in drive 0. On the mouse of the Alto, RED is the left button, YELLOW the middle one and BLUE the right one.

Point with the circle. RED turns a word on, and BLUE turns it off. DDS works when you take the pointer back down to the files. While the pointer is an hourglass it does not listen to the buttons, and that can take a minute.

1. Type `Dds` and Return. Wait for the list of files.
2. Click RED on `(chart)`, in the first line of `Show`, and take the pointer down to the files. BLUE on `(chart)` brings the list back.
3. Click RED on `Selspec`, type `*.memo` and take the pointer down. `4 files are selected`.
4. Click RED on `contents`, in the second line of `Show`, and go down to read them. RED at the left edge of the list brings up the rest. BLUE on `contents` brings the list back.
5. Click RED on the line of `Garden-old.memo`, which marks it, then on `<Delete>`, at the top, and press Return. Three memos are left.

`<Quit>` and Return leave DDS.

## What to know

- The date is wrong: without a network, the Alto has nobody to ask.
- `<Send to ...>` and `<Empress/[...]>` need servers. We did not try them, nor `<Rename as ...>`.
- The manual is of an older version, 1.12, and does not give the names of the authors.

## Thanks

To the authors of DDS; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, the memos and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
