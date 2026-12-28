# JaM inside the mail program (1981)

**This recipe has moved to [Interim, `recoveries/alto/laurel-jam`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/laurel-jam), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `laurel-jam`. Its disk is a little different, and has a letter with a drawing in JaM.

**This recipe builds on another one: [BASIC and Kal](../laurel-basic/README.md).** It has another version of Laurel, and uses the profile of that recipe. The language is the one of [JaM](../jam/README.md), which draws; this one does not.

JaM is the language of John Warnock and Martin Newell that came before PostScript. Laurel is the mail program of Xerox PARC, and its command `Run` started other programs in the window where you write your letters.

Doug Brotz, one of the authors of Laurel, [tells how JaM got there](https://www.youtube.com/watch?v=tngrLvyiNEI&t=685s): Warnock asked him for JaM inside Laurel, to send pictures by mail, and he had it working in about an hour. In 1983 Brotz went to work at Adobe, Warnock's new company, on PostScript.

The archive keeps a `JaM.laurel` of June 1981, with the name of Brotz on it.

<img src="images/factorial.png" width="48%" alt="The window of the letters in Laurel, with a function written in JaM that answers 3628800"> <img src="images/wave.png" width="48%" alt="A wave made of asterisks in the window of the letters, and under it End of Message">

On the left, the factorial of 10. On the right, a wave made with the sine and some asterisks. JaM has ended, and what it wrote stays there, as the text of a letter.

**This version does not draw.** Its list of commands has the stack, numbers, text, files and the mouse, but none for lines or pictures. Whether the version that Warnock used had them, we do not know.

**There is no Xerox software here**, only a script, a list of addresses and these notes. The script downloads the programs from the site that publishes them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## What was missing

**The right Laurel.** `JaM.laurel` is in the folder of Cholla, with nothing beside it. In Laurel 6.1, the version of the recipe of BASIC, it stops; that was seen on our own emulator, Interim. It runs in Laurel 6, of May 1981, one month older than itself.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler. The script needs the folders `alto/laurel-basic` and `alto/shared` beside this one, so clone the whole repository.

```sh
./build-laurel-jam-pack.sh
```

It writes `laurel-jam.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 3K of control RAM; we used its core with a small program of ours in place of its windows. With 1K, Laurel starts and JaM does not. Load `laurel-jam.dsk` in drive 0. On the mouse of the Alto, RED is the left button.

1. Type `Laurel` and Return. The first time it takes about 45 seconds. It says `Login please`, for the mail; you do not need to.
2. Click RED on `Run`, type `JaM` and Esc. In about half a minute the lower window shows a `*`.
3. JaM reads the disk the first time you use a command, and may lose the next letter. Type `1 .pop` and Return, slowly, before the rest.
4. This version has no command to print a number and end the line. Make one, with a Return inside the second pair of parentheses:

   ```
   (=) ((          ) .cvis .print (
   ) .print) .cvx .def
   ```

5. Try it, and then a function that calls itself:

   ```
   2 3 .add =
   (fact) (.dup 1 .gt (.dup 1 .sub fact .mul) .cvx .if) .cvx .def
   10 fact =
   ```

6. The wave takes about half a minute:

   ```
   (wave) (.dup .sin 25 .mul 26 .add .cvi (( ) .print) .cvx .rept (*
   ) .print) .cvx .def
   0 13 (wave 30 .add) .cvx .rept
   ```

7. Type `.quit` and Return. JaM ends, and Laurel says `End of Message` under its text.

As in PostScript, the numbers go before the command, and `.dup`, `.def` and `.if` do what you expect. The parentheses with `.cvx` are the braces of PostScript.

## What we did not try

- To send the letter. It needs a mail server, as in the recipe of [the mail of PARC](../mail/README.md).
- The commands for the mouse and for files. The `util.jam` of the other recipe does not load whole here; that was seen on Interim too.

## Thanks

To Doug Brotz, John Warnock, Martin Newell and the rest of the people of Laurel; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive and for the talk.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
