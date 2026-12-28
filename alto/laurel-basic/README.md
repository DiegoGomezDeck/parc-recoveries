# BASIC, and a kaleidoscope, inside the mail program (1983)

**This recipe has moved to [Interim, `recoveries/alto/laurel-basic`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/laurel-basic), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demos `basic` or `kal`.

Laurel, the mail program of Xerox PARC, had a command named `Run`. It ran other programs in the window where you wrote your letters. Around twenty of them survive with Laurel 6.1. One is
a whole BASIC, with its `FOR`, `GOSUB`, `INPUT` and `SIN`. Another is Kal, a kaleidoscope by Peter Arndt, which looks for new letters while it draws and asks "You have new mail; shall I stop?".
This recipe builds a disk with Laurel 6.1, of June 4, 1983, and those two programs.

<img src="images/basic.png" width="48%" alt="A BASIC program of three lines in the lower window of Laurel, listed and run"> <img src="images/kaleidoscope.png" width="48%" alt="The kaleidoscope, white on black, between the windows of Laurel">

On the left, a BASIC program where the letters are written. On the right, the kaleidoscope, a few minutes after it starts.

**There is no Xerox software here**, only a script and these notes. The script downloads the programs from the site that publishes them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-basic-pack.sh
```

It writes `basic.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## What was missing

Only a disk with all of it. The archive keeps the programs in [a folder of Laurel 6.1](https://xeroxparcarchive.computerhistory.org/indigo/dms/laurel/6.1/user/.index.html), with their sources in Mesa. The script puts Laurel, Basic and Kal
on a pack with the operating system, and a `Laurel.Profile` of one line.

The sources of this BASIC name those who edited them, Brotz, Hilton and Taft, but not who wrote it first.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 3K of control RAM; we used its core with a small program of ours in place of its
windows. Set as an Alto II with 1K, or as an Alto I, Basic answers `Sorry, your machine is incapable of running Basic, because there isn't enough memory`. Kal needs that memory too.
Load `basic.dsk` in drive 0. On the mouse of the Alto, RED is the left button. Point at the foot of the letters.

1. Type `Laurel` and Return. It takes a minute or two. It says `Login please`, for the mail; you do not need to.
2. Click RED on `Run`, type `Basic` and Esc. Wait until the program appears in the lower window.
3. Type slowly, or letters get lost:

   ```basic
   10 FOR I=1 TO 6
   20 PRINT I,I*I,SQR(I)
   30 NEXT I
   LIST
   RUN
   ```

4. Type `QUIT` and Return.
5. Click RED on `Run`, type `Kal` and Esc. The screen turns black and the drawing starts. Leave it: it changes all the time.
6. Type `q` and then `y` to stop it. It asks if it should save its parameters.

`HELP`, in Basic, lists its commands.

## What we did not try

- The question of Kal about new mail. It is in its source, but it needs a mail server.
- The other programs of the folder: a Chat, one that sorts lines, another that searches the mail.

## Thanks

To Peter Arndt, Douglas Brotz, Hilton, Edward Taft and the rest of the people of Laurel; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
