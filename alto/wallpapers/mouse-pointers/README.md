# Mouse pointers of the Xerox Alto

**This page has moved to [Interim, `recoveries/alto/wallpapers/mouse-pointers`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/wallpapers/mouse-pointers), where it goes on. This copy does not change any more.**

[All the wallpapers](../README.md)

<img src="images/mouse-pointers.png" width="60%" alt="108 mouse pointers of the Alto">

The pointer of the Alto is a bitmap of 16 x 16 dots that each program can change. Here are 108 of them, at three times their size. The black band holds those of programs with a black screen, where they show white.

## Build it

```sh
./build-mouse-pointers.sh
```

It writes `mouse-pointers.png`. You need `bash` and `python3` with Pillow and NumPy.

## How we found them

The pointer is always in the same place of the memory of the Alto: 16 words, from 431 to 450 octal, one per row. Its position is in 426 and 427.

We added a spy to a copy of Interim, our own emulator. On every field of the display it read those words, and it wrote down each pattern that it had not seen before, if the pointer was inside the screen.
Then we used the programs, by hand and with our automatic tests. Nothing is cut from a screenshot.

The spy found 214 patterns. We left out 106:

- the numbers and letters that Spruce shows while it prints and Bldr while it links, 61
- more frames of the hourglasses of BravoX and Laurel, 21
- what MadTest leaves there while it tests the memory, 11
- pointers caught half drawn, 11
- the one of Mockingbird, which is a program of the Dorado, and a second one of FTP, with black and white swapped

Any emulator that lets you read the memory will do for more. We cannot say that these are all the pointers: a program may have others that we did not reach.

## Which one is which

[`pointers`](pointers) has one line for each, from left to right and from the top down: its 16 words and the program where we saw it. To add one, or to change the order, edit that file.

- The ball of Pinball is its mouse pointer. So is the one of Polish Pong.
- The rabbit and Saturn come from two versions of DMT, the test of the memory that Altos ran when nobody was using them.
- The pointer of KeyTest is a mouse, and it shows the button that you press.
