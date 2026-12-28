# Screen fonts of the Xerox Alto

**This page has moved to [Interim, `recoveries/alto/wallpapers/fonts`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/wallpapers/fonts), where it goes on. This copy does not change any more.**

[All the wallpapers](../README.md)

<img src="images/words.png" width="48%" alt="Words and characters in the fonts of the Alto"> <img src="images/names.png" width="48%" alt="108 fonts, each writing its own name">
<img src="images/everything.png" width="48%" alt="14,543 characters of the fonts of the Alto"> <img src="images/big.png" width="48%" alt="77 characters, some of them very big">

The letters that the Alto showed on its screen were drawn dot by dot at PARC. These four pictures take them as they are in the files.

| Picture | Dots | What it shows |
|---|---|---|
| `words.png` | 1212 x 1616 | Words of the Alto and 260 single characters, at three times their size |
| `names.png` | 606 x 808 | 108 fonts, each writing its own name: exactly one screen of the Alto, at its real size |
| `everything.png` | 1818 x 2424 | The 14,543 characters of 154 fonts, from the biggest to the smallest, at their real size |
| `big.png` | 606 x 808 | 77 characters of 56 fonts, at three times their size |

## Build them

```sh
./build-font-wallpapers.sh
```

It downloads the 154 fonts, checks each one, and writes the four pictures. It takes less than a minute. You need `bash`, `curl`, `shasum` and `python3` with Pillow and NumPy.

To make your own, edit [`words.layout`](words.layout) or [`big.layout`](big.layout). A line says the row and the column, how many rows and columns it takes, the font and the text:

```
3 1 1 4 Cream12 Smalltalk
```

A character that is not a letter goes as `#` and its code: `#38` is `&`. A line `band 7` makes row 7 white on black. [`names.layout`](names.layout) has a line for each line of the picture.

## Where the fonts come from

From the [directory of screen fonts](https://xeroxparcarchive.computerhistory.org/indigo/altofonts/.index.html) of Indigo, a file server of PARC; most of the files were put there by Lyle Ramshaw in 1980. The list is in [`font-files`](font-files).
There are two formats, and [`alto_font.py`](alto_font.py) reads both:

- `.strike`: all the characters side by side in one long bitmap, and a table that says where each one starts
- `.al`: a small bitmap for each character, up to 16 dots wide; a wider character goes on in another one. It is the format of Bravo

Where a font has both we took the `.strike`, and compared the two for the characters of `big.png`. They are equal, or the `.al` lacks up to three columns at the side.

## What you may notice

- Each font writes its name with its own characters. In Hippo it comes out in Greek, in Cyrillic with Russian letters, and in TitanLegal the 1 is a bracket. The fonts that lack the letters, or that would say nothing, show some of their characters: Logo, Music, Sigma and others.
- TimesRomanD72, TimesRoman36 and Helvetica36, the biggest ones, are of 1981 and exist only as `.strike`. They are in the directory of the Alto, but we have no proof that an Alto showed them.
- We left out the fonts that arrived in 1985 and 1987: too late to be sure that they are of the Alto. Also two folders, EightBit and RoundedWidths, with other versions of the same fonts.
- Two of the 154 are copies: LPT10 is AMTeX10 with another name, and Helvetica7 is in two folders.
