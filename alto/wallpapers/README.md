# Wallpapers of the Xerox Alto

**This recipe has moved to [Interim, `recoveries/alto/wallpapers`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/wallpapers), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

What the screen of the Alto showed, in seven pictures made of its own dots. Nothing is redrawn. All of them are 3:4 and upright, like the screen of the Alto, which had 606 x 808 dots.

They make good wallpapers. The files are not enlarged: to make one bigger, multiply it by a whole number and turn off the smoothing ("nearest neighbor").

This is what we have found **so far**. More may turn up.

## [Mouse pointers](mouse-pointers/README.md)

<img src="mouse-pointers/images/mouse-pointers.png" width="48%" alt="108 mouse pointers of the Alto">

- 108 pointers, read from the memory of the Alto while its programs ran
- Nine hourglasses are one: the sand falls while Laurel, the mail program, works
- A trident for Neptune, a cup for Laurel, a swatter to hunt flies

## [Games](games/README.md)

<img src="games/images/games.png" width="48%" alt="25 games of the Alto">

- 25 games, 25 screens, every one caught in the middle of a game
- Five of them are played between Altos over the Ethernet: Maze War, Trek, BattleShip, Chess and Go
- The rest: Pinball, Galaxian, Pac-Man, Missile Command, Star Wars, Breakout, Othello...

BlackJack is still waiting for its lost font, `bjfont`. If you remember another game of the Alto, or have an old disk, tell us.

## [Bitmaps](bitmaps/README.md)

<img src="bitmaps/images/bitmaps.png" width="48%" alt="Photographs, drawings and figures of games of the Alto">

- Lenna, who was hiding in 16 tiles, inside a sliding puzzle
- The black cat, the penguin and the pigs under the rainbow: drawings made at PARC, drawn here again by Griffin, the original program
- The photographs at the top came over the Ethernet from a file server, and ShowAIS turned them into dots
- Invaders, Galaxian, Missile Command, Iran Wars, Chess, Maze War

## [Fonts](fonts/README.md)

<img src="fonts/images/words.png" width="48%" alt="Words and characters in the fonts of the Alto"> <img src="fonts/images/names.png" width="48%" alt="108 fonts, each writing its own name">
<img src="fonts/images/everything.png" width="48%" alt="14,543 characters of the fonts of the Alto"> <img src="fonts/images/big.png" width="48%" alt="77 characters, some of them very big">

- Words of the Alto, in its own letters
- 108 fonts, each writing its own name
- All we have found so far: 14,543 characters
- The big ones, up close

## How they were made

Each folder has the scripts, what they need and where every piece comes from.

| Wallpaper | Dots | What you need to make it again |
|---|---|---|
| [Fonts](fonts/README.md) | 606 x 808 to 1818 x 2424 | One command: it downloads the fonts and builds the four pictures |
| [Mouse pointers](mouse-pointers/README.md) | 606 x 808 | One command, from the list of pointers that we wrote down |
| [Games](games/README.md) | 3030 x 4040 | One command, after you play the 25 games and copy their screens |
| [Bitmaps](bitmaps/README.md) | 2424 x 3232 | One command, after you copy 23 screens; another one takes the other nine pictures out of the disks |

You need `bash`, `python3` with [Pillow](https://python-pillow.org) and [NumPy](https://numpy.org), and for the ones that download files also `curl`, `tar`, `shasum` and a C compiler.

## Whose they are

The scripts and these notes are under the [MIT license](../../LICENSE). **It does not cover the pictures.** The letters, drawings, photographs and games in them belong to their authors and to Xerox, and the Computer History Museum
offers the files of PARC for non-commercial use only. We put them together to show what the Alto could do; please do not sell them.
