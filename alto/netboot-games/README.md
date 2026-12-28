# Games that came over the network

**This recipe has moved to [Interim, `recoveries/alto/netboot-games`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/netboot-games), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demos `netboot-games` or `iran-wars`.

Nine programs that an Alto loaded from a boot server, by number: 1012 was Iran Wars, 1015 Galaxians, 1016 Astro-roids. They are public in the
collection of bitsavers, but with no server and no pack there was no way to start them. This recipe puts them on a Diablo 44 pack. Iran Wars is not in the
museum's archive of the Alto.

<img src="images/iran-wars.png" width="48%" alt="Iran Wars">
<img src="images/galaxians.png" width="48%" alt="Galaxians">

Iran Wars and Galaxians.

**There is no Xerox software here**, only a script and these notes. The script downloads the files from the sites that publish them. The Computer
History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `unzip`, `shasum` and a C compiler.

```sh
./build-netboot-games-pack.sh
```

It writes `netboot-games.dsk44`, and checks that it has the sha256 it had for us. The list of games, with their numbers, is in `games`.

## Use it

We ran it on an Alto II XM with 1K of control RAM, on [ContrAlto 2](https://github.com/jdersch/Contralto2) and on our own emulator, Interim. For ContrAlto 2 we used its core with a small
program of ours in place of its windows. On ContrAlto 2 set as an Alto I we started only Iran Wars and Galaxians, and both work.

Load `netboot-games.dsk44` in drive 0, as a Diablo 44, and type `BootFrom` and a name. To come back, start the Alto again.

- `BootFrom IranWars.boot`, which plays by itself
- `BootFrom Galaxians.boot`
- `BootFrom AstroRoids.boot`: answer `n` to Read Scores? and `y` to Play with saucers?
- `BootFrom Invaders-netboot.boot`, `Pinball-netboot.boot`, `Pool-netboot.boot`, `StarWars-netboot.boot`
- `BootFrom StarTrek.boot`, which asks for your initials
- `BootFrom DMT-netboot.boot`, which is not a game but the memory test

All nine start on Interim. On ContrAlto 2 we ran only Iran Wars and Galaxians. The notes that came with them give numbers and names, but no
instructions.

## Thanks

To hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive; and to Al Kossow, for bitsavers.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
