# The loose boot files of the museum

**This recipe has moved to [Interim, `recoveries/alto/boot-files`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/boot-files), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `alto-boots`. `keytest` and `reversi` start one of its programs each.

An Alto could start a program with no disk: it asked the network for a boot file. The museum's archive has 62 of them for the Alto, loose, with no pack to
start them from. This recipe puts 45 on a Diablo 44 pack: games, diagnostics, network programs and three versions of the operating system. Of the other
17, 14 were already on other public packs or were copies, and 3 are of Smalltalk-76.

<img src="images/keytest.png" width="400" alt="KeyTest draws the keyboard of the Alto">

`KeyTest`, which draws the keyboard and shows each key you press.

**There is no Xerox software here**, only a script and these notes. The script downloads the files from the sites that publish them. The Computer
History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler.

```sh
./build-boot-files-pack.sh
```

It writes `alto-boots.dsk44`, and checks that it has the sha256 it had for us. The list of files is in `boot-files`.

## Use it

We ran it on an Alto II XM with 1K of control RAM, on [ContrAlto 2](https://github.com/jdersch/Contralto2) and on our own emulator, Interim. For ContrAlto 2 we used its core with a small
program of ours in place of its windows. On ContrAlto 2 set as an Alto I we started only `KeyTest.boot`, and it works.

Load `alto-boots.dsk44` in drive 0, as a Diablo 44, and type `BootFrom` and a name. To come back, start the Alto again.

- `BootFrom KeyTest.boot` draws the keyboard and shows each key you press.
- `BootFrom Boggs.boot` shows a digitized portrait.
- `BootFrom Kal.boot` is a kaleidoscope.
- `BootFrom MissileCommand.boot`, `PinBall.boot`, `Pool.boot`, `Reversi.boot`, `StarWars.boot` and `Trek.boot` are games.
- `BootFrom CRTTest.boot`, `DMT.boot` and `MadTest.boot` test the screen, the memory and the microcode.

On Interim 35 of the 45 work. The other ten, among them `MazeWar.boot`, `Chat.boot` and `PPong.boot`, show a blank screen: probably they are in the format
that a boot server sends, which `BootFrom` does not read. On ContrAlto 2 we ran only `Boggs.boot` and `KeyTest.boot`.

`BootFrom` works as it is. To run other programs of the pack, the operating system has to be installed: type `Install`, answer `n` to the long dialog, Return to your name and to the name of the disk, and `n` to the password. The Alto starts
again.

## Thanks

To hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
