# Bitmaps of the Xerox Alto

**This page has moved to [Interim, `recoveries/alto/wallpapers/bitmaps`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/wallpapers/bitmaps), where it goes on. This copy does not change any more.**

[All the wallpapers](../README.md)

<img src="images/bitmaps.png" width="60%" alt="Photographs, drawings and figures of games of the Alto">

What people drew and showed on the Alto, in an area of 4 x 4 of its screens: 2424 x 3232 dots. One dot of the picture is one dot of the Alto, and no piece is bigger than the rest.

## Build it

The picture has 32 pieces, listed in [`pieces`](pieces). Put them in a folder, each one as a `.png` with that name, and then:

```sh
./build-bitmaps.sh pieces-folder
```

It writes `bitmaps.png`. The pieces come from three places.

### 1. Pictures that are inside the disks: one command

```sh
./extract-pictures.sh pieces-folder
```

It downloads three disks and takes out nine pieces. You need `bash`, `curl`, `tar`, `shasum`, a C compiler and `python3` with Pillow and NumPy.

- `lenna`, from the game Cutie (`cutie.run`), `turkey`, from the game Turkey (`Turkey.Run`), and `face0` to `face5`, from MugShot (`MugShot.RUN`). They are sliding puzzles: the program keeps the photograph in tiles,
  with black and white swapped. The script puts the tiles in their places, so nothing is missing, not even the hole of the puzzle.
- `elf`, from `elf.pic`, a picture of Smalltalk-76.

### 2. Drawings: Griffin draws them

A `.griffin` file has curves, not dots, so we opened each one with the original program and copied the whole screen when it had finished. Our recipe [Griffin](../../griffin/README.md) says how to run it. Add the drawings that you want to its list,
from the [folder of pictures](https://xeroxparcarchive.computerhistory.org/indigo/griffin/pics/.index.html) of its users. We put one drawing at a time in the pack.

| Piece | File | Minutes that we gave it |
|---|---|---|
| `griffin-phone`, the cover of the Xerox telephone directory of February 1980 | `phone.griffin` | 13 |
| `griffin-grenouille`, a tree frog | `grenouille.griffin` | 6 |
| `griffin-PIGS`, "Beauty is in the eye of the beholder" | `pettit/PIGS.GRIFFIN` | 12 |
| `griffin-partridgetree`, a Christmas card | `partridgetree.Griffin` | 8 |
| `griffin-Rockhopper`, a penguin | `pettit/Rockhopper.griffin` | 11 |
| `griffin-hencard`, "Happy Holidays", 1980 | `hencard.griffin` | 13 |
| `griffin-iris` | `iris.griffin` | 4 |
| `griffin-rose` | `rose.griffin` | 3 |
| `griffin-cat`, the black cat | `cat.griffin` | 3 |
| `griffin-Griffin`, the griffin of the program | `Griffin.Griffin` | 8 |
| `griffin-roses` | `roses.griffin` | 7 |
| `griffin-camelia`, two camellias | `camelia.Griffin` | 4 |

They are minutes of the Alto's time, and enough, not the least. It has finished when the pointer is a cross again and the word of the menu is not black. Click *Files* again to close its menu, move the pointer away, and copy the screen.

In the telephone and the hen the menu of Griffin lies over the drawing. While Griffin draws, the menu is hidden, so we copied another screen then, and took from it the dots under the menu:

```sh
./uncover-drawing.sh finished.png menu-hidden.png griffin-phone.png
```

### 3. Screens of other programs

- `screen-globe`, `screen-invaders`, `screen-missile-command`, `screen-galaxian`, `screen-iran-wars`, `screen-maze-war` and `screen-chess`: whole screens, 606 x 808. The [games](../games/README.md) are the ones of the other wallpaper,
  and the globe is `equinox`, on `games.dsk`. The figures move, so another screen will not give the same dots, and you may have to change the areas in [`bitmaps_wallpaper.py`](bitmaps_wallpaper.py).
- `photo-parc`, `photo-milk`, `photo-peppers` and `photo-mandrill`: the building of PARC and three pictures that people used to test their programs. They are gray, in
  [files of the server Cyan](https://xeroxparcarchive.computerhistory.org/cyan/ais/.index.html): `reducedparc.ais`, `Milk-green.ais`, `Peppers-green.ais` and `Baboon-green.ais`. One Alto was the file server, another one ran ShowAIS, which reads
  the photograph over the Ethernet and turns the grays into black and white dots; its command `P` gives 606 x 608 of them. We have not published a recipe for ShowAIS yet, so this is the part that you cannot repeat with what is here.

We ran all of it on our own emulator, Interim.

## Where they are

- At the top, the photographs: the building of PARC, a drop of milk, peppers, a mandrill.
- In the middle: the telephone, and the map of Maze War; the six faces, and the frog; Lenna, and the turkey; the pigs, and the elf.
- On the black band: the globe, and the figures of Iran Wars, Invaders, Missile Command and Galaxian.
- At the bottom: the partridge, and the penguin; the hen, and the pieces of Chess; the iris, and the rose; the cat, and the griffin; the roses, and the camellias.

We cut the greeting of the partridge and the caption of the penguin.

## Not in the picture

This is a choice of what we have found so far, not all the bitmaps there were. The [mouse pointers](../mouse-pointers/README.md) and the [letters](../fonts/README.md) have their own pictures.
