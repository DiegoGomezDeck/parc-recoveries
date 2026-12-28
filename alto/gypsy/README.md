# Running Gypsy (1975) again

**This recipe has moved to [Interim, `recoveries/alto/gypsy`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/gypsy), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `gypsy`.

Gypsy is the editor that Larry Tesler and Timothy Mott wrote at Xerox PARC in 1975 for the editors of Ginn, a publisher of textbooks.
It had cut, copy and paste, text selected by dragging the mouse, and no modes: a key always typed its letter.

We know of no published image of its disk. But the program is in the
[Xerox PARC archive](https://xeroxparcarchive.computerhistory.org/ivy/fiala/bitblt/mott/.index.html) of the Computer History Museum, with its
sources in BCPL. This recipe puts those files on a disk pack for an emulated Xerox Alto. The screen says
`G Y P S Y 8/17/75`.

<img src="images/file-cabinet.png" width="48%" alt="The file cabinet of Gypsy">
<img src="images/selected.png" width="48%" alt="Text selected in Gypsy">
<img src="images/cut.png" width="48%" alt="The text after a cut">
<img src="images/pasted.png" width="48%" alt="The text after a paste">

The file cabinet, and then text selected, cut and pasted.

**There is no Xerox software here**, only a script, a list of addresses and these notes. The script downloads the files from the sites that
publish them. The museum offers its files
["for non-commercial use only"](https://xeroxparcarchive.computerhistory.org/index.html), under
[its agreement](https://info.computerhistory.org/xerox-parc-archive): read it before you run the script.

## Build the pack

You need `bash`, `curl`, `python3`, `shasum` and a C compiler.

```sh
./build-gypsy-pack.sh
```

It writes `gypsy.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. The script:

1. Builds `par`, the disk tool of [palo](https://github.com/hsnaves/palo), by hsnaves, with a fixed creation time, so that the pack is always the same.
2. Downloads `music.dsk`, a pack of Smalltalk-72 that comes with [ContrAlto 2](https://github.com/jdersch/Contralto2), by Josh Dersch. It has
   the Alto's operating system of April 15, 1975.
3. Removes five of its music files, to make room.
4. Adds the ten files of Gypsy listed in `gypsy-files`.
5. Runs `prepare-pack-for-1975-os`, explained below.

## What we found on the way

**It needs the operating system of 1975.** On the three packs we tried with later systems, of about 1980, Gypsy did not start: a trap, or a blank screen.

**The free pages are in another file.** The system of 1975 reads its map of free pages from `sys.stat`. `par` updates only `DiskDescriptor`,
so the Alto saw 162 free pages, too few. We copy the map, and the last serial number, from one file to the other. Then it sees 1393.

**27 directory entries stop it.** As it starts, Gypsy checks the directory of the disk, `SysDir`. If the fifth word
of an entry is not 0, it calls `errck("unu")` and falls into Swat, the debugger. The check is in
its own source, `GCK.SR`. On `music.dsk` 27 entries fail it. We set that word to 0 in every file's entry, and Gypsy starts.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto I and as an Alto II with 1K of control RAM, and on our own
emulator, Interim, as an Alto I. For ContrAlto 2 we used its core with a small program of ours in place of its windows. Load `gypsy.dsk` in drive 0.

1. Answer the date with `12/18 1200` and Return.
2. Type `gypsy` and Return. The File Cabinet appears in about 15 seconds.
3. Press the left button on *Find*, over "An empty text document", and then on *Fetch*. The first time, each one takes a few seconds.
4. Type. Drag with the left button to select; what you type then takes the place of the selection.
5. Esc cuts, to the Waste Basket at the bottom. Shift+Esc pastes, as many times as you want.
6. Ctrl+B makes the selection bold. *File* saves the document.

We saw all of that work on Interim, where the text was there after leaving Gypsy and starting it again. On ContrAlto 2 we opened a document, typed,
selected, cut and pasted. We have not tried printing, the cassette or the keyset.

The [manual of April 1975](https://archive.org/details/bitsavers_xeroxaltomnTypescriptSystemApr75_537724) explains the rest. Its first page warns
that PARC's own copy was "for playing only".

## Thanks

To Larry Tesler and Timothy Mott; to PARC and the Computer History Museum, for the archive; to hsnaves, for palo; to Josh Dersch, for ContrAlto;
and to Al Kossow, for bitsavers.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
