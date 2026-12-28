# UGH, an outline editor in the style of NLS (1976)

**This recipe has moved to [Interim, `recoveries/alto/ugh`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/ugh), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `ugh`. Its sample outline is another one.

Bill Duvall was a programmer in the laboratory of Douglas Engelbart, which made NLS, and one of
[the first two users of the ARPANET](https://computerhistory.org/blog/net-50-did-engelbart-s-mother-of-all-demos-launch-the-connected-world/), in 1969. He went to Xerox PARC, as several of them did, and there he wrote UGH.
Its [manual](https://xeroxparcarchive.computerhistory.org/_cd8_/altodocs/UGHDOC.TTY!2), of January 12, 1976, does not
sell it as research: it is a tool "for all of us programmers who are so badly addicted to this style of editor". Most commands are two letters, a verb and a thing, such as
**M**ove **S**ection. One hand points with the mouse; the other types the letters as chords on the keyset, five keys like those of a piano. A text is an outline, which folds and unfolds.
This recipe builds a disk with the version of November 11, 1980, and a small outline to work on.

<img src="images/unfolded.png" width="48%" alt="An outline in UGH"> <img src="images/folded.png" width="48%" alt="The same outline, folded to two levels">
<img src="images/picked.png" width="48%" alt="Move Section, with the section Hardware underlined"> <img src="images/moved.png" width="48%" alt="Hardware is now the last section">

An outline, and the same one folded to two levels. Then `Move Section`: a click picks Hardware with all that it has inside, and another says where it goes. The images show the top of the screen; the rest is empty.

**There is no Xerox software here**, only a script, these notes and our outline. The script downloads the program from the site that publishes it. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-ugh-pack.sh
```

It writes `ugh.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 1K of control RAM and as an Alto I; we used its core with a small program of ours in place of its
windows. Load `ugh.dsk` in drive 0. On the mouse of the Alto, RED is the left button.

1. Type `ugh` and Return.
2. Type `l`, `m`, then `alto.outline`, Esc and Esc again. This is `Load Mesa File`. It takes the blanks at the start of each line as levels.
3. Type `v`, `d`, `b` and Esc to see two levels. `v`, `c` and Esc shows them all again.
4. Type `m` and `s`, for `Move Section`. Click RED on `Hardware`, and RED twice on `Printing`: once to say where, once to confirm.
5. Type `w`, `m`, Esc and Esc to write the file. Type `q`, Esc and Esc to leave. `Type alto.outline` shows it with its sections in the new order.

### With the keyset

Every letter above can be a chord. Its number in the alphabet, in binary, says which keys go down together: the leftmost key is worth 16, and the next ones 8, 4, 2 and 1. In ContrAlto 2 they are F5 to F9.

| Letter | Keys | In ContrAlto 2 |
|---|---|---|
| `m`, 13 | 8 + 4 + 1 | F6 F7 F9 |
| `s`, 19 | 16 + 2 + 1 | F5 F8 F9 |

We did `Move Section` that way, without the keyboard. The manual ends with the table of the capitals and the digits, which need a button of the mouse too; we did not try those.

## What to know

- The manual is of 1976 and the program of 1980. `Load Mesa File` is not in the manual; we found it on the program.
- `Load File` wants a second file with the structure. Without it, it says `STRUCTURE FILE OPEN ERROR`, the manual explains.
- The largest text is about 32,000 characters.

## Thanks

To Bill Duvall; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, the outline and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
