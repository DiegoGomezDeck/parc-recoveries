# Cholla, the program of a chip factory (1984)

**This recipe has moved to [Interim, `recoveries/alto/cholla`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/cholla), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `cholla`.

Cholla helped to run the silicon wafer line of the Integrated Circuit Laboratory of Xerox PARC. Each lot of wafers had its list of steps, and each step had its instructions and a form
for the measurements. It is an enhanced version of Laurel 6, the mail program: the bulletin board, the list of steps and the instructions are all mail files, and the workstations
kept each other up to date by mail. Richard Barth and Douglas Brotz signed its [manual](https://xeroxparcarchive.computerhistory.org/cherry/cholla/doc/ChollaInterface.bravo!1), a draft of June 8, 1981.
This recipe builds a disk with Cholla 2, of January 4, 1984, and a small lot to work on.

<img src="images/step.png" width="48%" alt="The instructions of the furnace, and the form with the measurements, finished"> <img src="images/bulletin-board.png" width="48%" alt="The bulletin board: Lot1 has done 2 of its 6 steps">

On the left, a step of the lot, finished: the instructions of the furnace, and below them the measurements. On the right, the bulletin board a moment later, already up to date.

**There is no Xerox software here**, only a script, these notes and a lot that we made up. The script downloads the program from the sites that publish it. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler.

```sh
./build-cholla-pack.sh
```

It writes `cholla.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## What was missing

- **The program that runs it.** Cholla is written in Mesa. We used the `RunMesa.run` of the disk `MesaProg.BFS`. An older one answers `Incorrect image file format`.
- **The profile.** In `Laurel.Profile`, the line `Cholla: Yes` and the four after it are for Cholla.
- **Something to do.** We found no bulletin board and no list of steps in the form that this version reads. The files in `lot` are ours, after the form that the Mesa sources of Cholla expect.
  The names of the steps are like those of a real lot of 1981.
- **The furnace.** Its instructions are real: `BOX.R`, a recipe for the furnace of PARC. The script downloads it and puts it inside our file.

`laurel-mail-file` turns the texts of `lot` into mail files of Laurel. Two rules cost us some time. A field name with a blank, or a `Date` in our files, and Cholla
says `Malformed outgoing message`.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2); we used its core with a small program of ours in place of its windows.
It is quickest on an Alto II with 3K of control RAM. Set as an Alto I it works too, but some clicks take a minute or two of the Alto's time. With 1K it is as slow, and we saw it only up to the form.
Load `cholla.dsk` in drive 0. On the mouse of the Alto, RED is the left button. Point at the foot of the letters.

1. Type `Login` and Return. The name is `Alan` and the password `alto`; there is no server to check them, but without a name Cholla does not let you in.
2. Type `RunMesa Cholla.image` and Return. It takes about a minute and a half. `Can't contact authentication server` is normal: there is no network.
3. Click RED on `BBoard`. The bulletin board says that `Lot1` has done 1 of its 6 steps.
4. Click RED on `Step list`, type `Lot1` and Esc. The next step, `Initial Oxidation`, is already selected.
5. Click RED on `Step`: the instructions of the furnace, and the form to fill in.
6. Click RED on `Start`. Cholla warns you that you have not read these instructions before: Esc says that you have. The step is `Started`.
7. The middle one of the three blank keys of the Alto (F2 in ContrAlto 2) selects the next field. Type its value, and go on to the next: we typed `3`, `402`, `398`, `405`, `12` and `All good`.
8. Click RED on `Finish`. The step is `Finished`.
9. Click RED on `BBoard`: `Lot1` has done 2 of 6, and the next step is the nitride.

Wait for each one to end before the next: while Cholla works, the cursor is an hourglass.

## What we did not see

- `Process` drove the furnace itself. There is no furnace.
- Two workstations with the same bulletin board. They need a server of Grapevine, the mail system of PARC.
- The date is wrong. The Alto asks for it over the network.

## Thanks

To Richard Barth and Douglas Brotz; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts, the lot and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
