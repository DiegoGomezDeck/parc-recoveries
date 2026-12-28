# MenuEdit, an interface drawn with the mouse (1978)

**This recipe has moved to [Interim, `recoveries/alto/menuedit`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/menuedit), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `menuedit`.

"One generally opts for the dialog method because the graphical method of using menus is so cumbersome to implement", wrote Keith Knox in 1978. His answer was MenuEdit: you draw the menu of your program
on the screen, with the mouse, and it writes the code that shows it. His [manual](https://xeroxalto.computerhistory.org/_cd8_/altodocs/.menu.press!2.pdf), of July 5, calls it "only a first cut". Ten years later, Interface Builder of NeXT made that way of working known.

This recipe builds a disk with MenuEdit, the BCPL compiler and a small program of ours, the lamp of a room, which waits for its menu.

<img src="images/drawing.png" width="48%" alt="Two boxes in MenuEdit: Switch the lamp, and Quit, which is selected"> <img src="images/lamp.png" width="48%" alt="The program Lamp, with the same two boxes on a black screen">

On the left, the menu in MenuEdit, with the second box selected. On the right, our program with that menu, after a click on `Switch the lamp`.

**There is no Xerox software here**, only a script, these notes and a program of ours. The script downloads the programs from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-menuedit-pack.sh
```

It writes `menuedit.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 1K of control RAM and as an Alto I; we used its core with a small program of ours in place of its
windows. Load `menuedit.dsk` in drive 0. On the mouse of the Alto, RED is the left button, YELLOW the middle one and BLUE the right one.

1. Type `MenuEdit` and Return, and click RED to begin.
2. Draw two boxes side by side: drag RED from a corner to the opposite one, wide enough for a few words.
3. Click RED in the first box, which selects it. Type `i`, `Switch the lamp` and Return: this is what the box says. Type `n`, `lamp` and Return: this is its name in the program. Click RED in it again to leave it.
4. Do the same in the second one, with `Quit` and the name `quit`.
5. Type `w`, Return, `Lamp` and Return to write the menu. Type `q` and Return to leave. There are two new files, `LampNames.d` and `LampTables.bcpl`.
6. Compile and join them with our program. Each command takes about half a minute:

   ```
   Bcpl Lamp.bcpl
   Bcpl LampTables.bcpl
   Bldr Lamp LampTables Menu MenuBox MenuBoxUtils
   ```

7. Type `Lamp` and Return. Click RED on `Switch the lamp`: the screen turns black. `Quit` ends it.

`Type Lamp.bcpl` shows the program. For each box there is one line, with its name. The names must be `lamp` and `quit`, because the program knows them.

## What was missing

MenuEdit was in the archive, and BCPL on a disk of [alto_files](https://github.com/hsnaves/alto_files). To compile a program with a menu, three files of definitions were missing on that disk: `MenuDefs.d`, `Streams.d` and `Sys.bk`. The script adds them.
The manual has as its example a program that turns the screen black. Ours does the same, but it is our own.

## Thanks

To Keith Knox; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, our program and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
