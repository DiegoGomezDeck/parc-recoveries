# Mockingbird, a score editor (1982), backported from the Dorado to the Alto

**This recipe has moved to [Interim, `recoveries/alto/mockingbird`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/mockingbird), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `mockingbird`.

Severo Ornstein had watched his father, the composer Leo Ornstein, struggle to write down his music. At Xerox PARC he and John Maxwell made a program for it, Mockingbird, "a composer's amanuensis".
The composer played on a synthesizer, the notes appeared on the screen, and with the mouse they became a score, always shown as it would be printed.

**It is a backport: Mockingbird never was a program of the Alto.** It ran on the Dorado, a much faster machine that came after it, and its manual says that it will only run there.
With this recipe an Alto compiles PARC's own sources, with small changes of ours in three files. The scores open and you can edit them. There is no sound, and we could not make it print.

<img src="images/score.png" width="48%" alt="A dense piano score, with chords, groups of three and seven notes, and ties"> <img src="images/played.png" width="48%" alt="Für Elise as short bars of different lengths on the staves, without notes">

<img src="images/selected.png" width="48%" alt="A song in three four time, in white on black"> <img src="images/changed.png" width="48%" alt="The same song in black on white, with a half note in the second line">

`demo`, a score kept with the program, and Für Elise as somebody played it, before it became notes. Below, `ballgame` as it opens, all selected, and later, with one note of the second line changed to a half note.

**There is no Xerox software here**, only a script, our three changes and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## What we changed

- **The instructions.** The compiled Mockingbird that survives is for the Dorado and stops on an Alto. Xerox's compiler of Mesa 6 makes instructions of either machine, so the Alto compiles it again.
- **The memory.** The picture of the screen took the room that the scores needed. We moved it to the extended memory that the Alto II XM has. With that, the tables of notes keep the size PARC gave them.
- **White on black.** The names of the commands and the selected notes came out as black bars, because the Dorado copies pictures in another way. One line of CedarGraphics, the library that draws, asks for it as the Alto needs.
- **The synthesizer.** Mockingbird loaded microcode into the Dorado for a Yamaha CP-30. We took those two instructions out, and it says that the microcode is missing.

## Build the pack

You need `bash`, `curl`, `tar`, `patch`, `shasum` and a C compiler. It downloads about 40 MB.

```sh
./build-mockingbird-pack.sh
```

It writes `mockingbird.dsk44`, a Diablo 44 pack with the sources, and checks that it has the sha256 it had for us.

## Compile it

It needs an Alto II with 3K of control RAM and its extended memory. We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2); we used its core with a small program of ours in place of its windows. It also runs on our own emulator, Interim.
Load `mockingbird.dsk44` in drive 0, as a Diablo 44.

1. Type `Install` and Return. Answer `n` to the long dialog, give your name and a name for the disk, and answer `n` to the password. The Alto starts again.
2. Type `@compile-mockingbird.cm@` and Return. It takes more than an hour on a real Alto, and less on an emulator without a speed limit. `BeamImplB` alone takes more than four minutes: it has not stopped.

## Use it

Type `Mesa.image music.bcd ballgame` and Return. The score takes about two minutes to appear, and it is all selected, in white on black: press ESC.

- **Choose a note**: hold RED, the left button, on it for a second, and wait until it turns gray before you type.
- **Change it**: `2` makes it a half note, `4` a quarter note, and `d` deletes it.
- **Move it**: SHIFT and BLUE, the right button, near the note.
- **Add a note**: hold CTRL and BLUE on a clear place, and some signs appear. Move to the first one, a note, and release; then press BLUE where it goes.
- **Open another score**: RED under `FileIn`, type `demo` and Return, and RED on `FileIn`. If you changed something, it asks for a Return. The third one is `FuerElise`; it appears as bars, as Mockingbird showed what somebody had just played.
- **Leave**: RED on `Quit`, and Return if it asks.

We did all of this on ContrAlto 2.

## What does not work

- `PlayBack` and `Record` need the synthesizer.
- In Interim, `Print` had not finished after 14 minutes of the Alto, and with the score at the size of the paper it stops in the debugger. We do not know why.
- `FileOut` writes a file, but we have not opened it again.

## To read

- [Rediscovering "Mockingbird: A Composer's Amanuensis"](https://computerhistory.org/blog/rediscovering-mockingbird-a-composers-amanuensis/), of the Computer History Museum, with a film of the program on the Dorado. The story of Leo Ornstein comes from there.
- [The files of Mockingbird](https://xeroxparcarchive.computerhistory.org/_cd8_/mockingbird/.index.html) in the archive of PARC, with John Maxwell's manual, `manual.press`.

## Thanks

To John Maxwell and Severo Ornstein; to Doug Wyatt and the Computer Science Laboratory, for CedarGraphics; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files);
to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, the changes and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
