# A letter, from curves to Bravo (FRED and PrePress)

**This recipe has moved to [Interim, `recoveries/alto/fred`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/fred), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `fred`.

At PARC the letters of a font were kept as curves, and the dots for each size and each printer came from them. FRED, by Patrick Baudelaire, draws
the curves. PrePress turns them into dots. Bravo, the editor, writes with the result. This recipe puts the three on one pack, so that you can draw a letter
and then write with it.

The programs say when they were made: FRED in January 1978, with a patch of April 1980; PrePress 2.5 in January 1982; Bravo 7.6 in September 1982.

<img src="images/curves.png" width="48%" alt="The letter D as curves in FRED">
<img src="images/frame.png" width="48%" alt="The letter D with its frame in FRED">
<img src="images/dots.png" width="48%" alt="The letter D as dots in PrePress">
<img src="images/bravo.png" width="48%" alt="The letter D written in Bravo">

A letter from curves to text: curves, frame, dots and Bravo.

**There is no Xerox software here**, only a script, a list of addresses, a settings file and these notes. The script downloads the files from the sites that
publish them. The Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-fred-pack.sh
```

It writes `fred.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. The script starts from `os20.16.empty.dsk`, a pack with the operating
system and little else from [alto_files](https://github.com/hsnaves/alto_files), and adds the files in `fred-files`.

## What we found on the way

**FRED does not run on a Diablo 44.** On a pack of that size it falls into Swat, the debugger. On a Diablo 31, with half the cylinders, it works.

**Bravo hangs if it lacks fonts.** Its fonts are named in `user.cm`, and it hung with one that named several that were not on the pack. `user.txt` is
our own `user.cm`: Times Roman, which is there, and `LETTER 36`, the font you are going to make. Bravo accepts that one missing.

**FRED loses clicks.** While it moves its menu or draws a line, it does not see the mouse. Go slowly.

## Use it

We ran it as an Alto II XM with 1K of control RAM, on [ContrAlto 2](https://github.com/jdersch/Contralto2) and on our own emulator, Interim. For ContrAlto 2 we used its core with a small
program of ours in place of its windows. On ContrAlto 2 set as an Alto I, FRED starts; we did not draw the letter there. Load `fred.dsk` in drive 0, as a Diablo 31.

On the mouse of the Alto, RED is the left button, YELLOW the middle one and BLUE the right one.

![The square of FRED with the letter D: points 1 to 7 of its outer edge, 8 to 14 of its inner edge, and its four sides](letter-d.svg)

1. Type `Fred` and Return.
2. Draw the stem. BLUE in the square starts a curve; RED at 1 and at 2; BLUE finishes it. Wait about 3 seconds before each new curve.
3. Draw the outer edge: BLUE, YELLOW at 2, RED at 3, 4, 5, 6 and 7, YELLOW at 1, BLUE. YELLOW joins a curve to the end of another, and the edge has to be closed.
4. Draw the inner edge the same way: BLUE, RED at 8 and 9, BLUE. Then BLUE, YELLOW at 9, RED from 10 to 14, YELLOW at 8, BLUE.
5. RED on *FONT* and on *Get SF file*. Type `LETTER.SF` and Return, then `Y`.
6. RED on *Define & Write* and on *Left & Right*. RED on the line L, YELLOW on the line R. Then *Top & Bottom*, with RED on T and YELLOW on B. Wait for each line to appear. *OK*.
7. *Width & Height*: type `500` and Return, twice. *OK*.
8. Press `F`, type `LETTER` and Return, and Return again. At *Character:* type a capital `D`. FRED answers `Outline composed of 2 closed curve(s)`.
9. *Main Menu*, *Quit*, `Y`, and Return.
10. At the Executive, type these commands:

    ```
    PrePress ReadSF LETTER.SF
    PrePress Convert 36/P 720/D 0/R
    PrePress Show
    PrePress MakeAL ACTemp/S LETTER36.AL/O
    Bravo/i
    ```

    `Show` draws your letter, larger; the space bar leaves it. `Bravo/i` has a blank screen for almost a minute, while it reads its fonts.
11. In Bravo press `i`, type `Design` and press Esc. RED on the D, then `l` and `2`: it is now the D that you drew.

Give that look only to letters you have drawn. The others are empty in this font, and vanish.

We have drawn only the D, not an alphabet, and we have not printed with the font.

## To read

- [The manual of FRED](https://xeroxparcarchive.computerhistory.org/ivy/fiala/bitblt/baudelaire/.index.html), of January 1976, in Patrick Baudelaire's files
- [The manual of PrePress](https://xeroxalto.computerhistory.org/_cd8_/altodocs/.prepress.press!2.pdf), of September 1980, which starts with an introduction to fonts

## Thanks

To Patrick Baudelaire and the authors of PrePress and Bravo; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files);
to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
