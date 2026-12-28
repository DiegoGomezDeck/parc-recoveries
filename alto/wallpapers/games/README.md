# The games of the Xerox Alto

**This page has moved to [Interim, `recoveries/alto/wallpapers/games`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/wallpapers/games), where it goes on. This copy does not change any more.**

[All the wallpapers](../README.md)

<img src="images/games.png" width="60%" alt="25 games of the Alto">

25 games, five by five. Each one is a whole screen of the Alto, 606 x 808 dots, copied while somebody played. There are no borders: dark screens alternate with light ones.

## Build it

1. Play each game and copy its screen, one pixel per dot, into a folder, with the names of the first column of [`games`](games): `pinball.png`, `invaders.png`... The second column is the disk and the third what you type.
2. Build the picture:

```sh
./build-games.sh screens
```

It writes `games.png`. You need `bash` and `python3` with Pillow. It stops if a screen is missing or is not 606 x 808.

## The disks

- `games.dsk`: [the one that comes with ContrAlto 2](https://raw.githubusercontent.com/jdersch/Contralto2/158729572672b2c39f45021a352ae6a5a37c71a2/Contralto/Disks/games.dsk)
- `gamesb.dsk`, only for Turkey: [from alto_files](https://raw.githubusercontent.com/hsnaves/alto_files/04de73a891b9ff0d2f9b8d4824d3349e50c86ca5/disks/good/gamesb.dsk)
- `netboot-games.dsk44`, only for Iran Wars: our recipe [Network games](../../netboot-games/README.md) builds it

We copied the screens on our own emulator, Interim, set as an Alto II with 1K of control RAM. The five whose names start with `network-` need two Altos on the same Ethernet; we kept the screen of one of them. In Trek the second player types `Trek/KB`.
For Maze War and Trek we used another disk of alto_files, `allgames.dsk`; `games.dsk` has both programs too.

The games are not the same twice, so your picture will not be equal to ours. What the players type is ours, such as the messages of BattleShip and the names Alice and Bob in Maze War.

## Which one is which

From left to right and from the top down:

1. BattleShip, Pinball, Invaders, Missile Command, Chess
2. Galaxian, Pool, Star Wars, Cutie (a sliding puzzle), Othello
3. Maze, Astro-roids, Maze War, Breakout, Pac-Man
4. Trek '79, Turkey (a sliding puzzle), MugShot, Life, Polish Pong
5. Go, Rubic, MasterMind, Trek, Iran Wars

## Not in the picture

- BlackJack: its screen stays blank without its font, `bjfont`, which we have not found in any archive.
- Fly: only its pointer appears. The swatter is in the [mouse pointers](../mouse-pointers/README.md).
- Pac-Man 6.2 and Reversi: other versions of two games that are in.
- The mazes, word searches and sums for children by Dick Sweet: they were printed, not played on the screen.
