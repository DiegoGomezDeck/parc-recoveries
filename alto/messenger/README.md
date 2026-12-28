# Messenger, which wakes the Alto of the person you call (1981)

**This recipe has moved to [Interim, `recoveries/alto/messenger`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/messenger), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the room `network-messenger`.

At PARC, an Alto that nobody used was not turned off: it was left testing its memory, with DMT, while a small rabbit jumped about on a black screen. It listened to the network all the same. Messenger sends a few lines to a person,
and not to a mailbox. If the other Alto is asleep, it wakes it up and leaves the message going by on the screen, again and again, until somebody comes.

This recipe builds a disk for the two Altos, the one that writes and the one that sleeps.

<img src="images/asleep.png" width="48%" alt="A black screen with a small white rabbit"> <img src="images/message.png" width="48%" alt="MESSAGES, between two flourishes, and a hand that points to: From: Alan. The soup is ready.">

The same Alto, that of Adele: on the left, asleep in the memory test. On the right, after the call of Alan, with the message going up the screen.

**There is no Xerox software here**, only a script, a list of commands and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `unzip`, `shasum` and a C compiler.

```sh
./build-messenger-pack.sh
```

It writes `messenger.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us. Each of the two Altos needs its own copy.

## Use it

**It needs three Altos on one network**: the two that write to each other, and a Gateway, which tells Messenger who Adele is. Without the Gateway, Messenger did not listen to the keyboard. [The recipe of the Gateway](../gateway/README.md) builds
its disk and says how to start it, and what we know about networks in ContrAlto 2.

| | Gateway | Alan | Adele |
|---|---|---|---|
| Alto | Alto II, 3K of control RAM | Alto I, or Alto II with 1K of control RAM | Alto I, or Alto II with 1K of control RAM |
| Host address, in octal | 1 | 101 | 102 |
| Drive 0 | `gateway.dsk44`, as a Diablo 44 | `messenger.dsk` | another copy of `messenger.dsk` |

We ran the three on [ContrAlto 2](https://github.com/jdersch/Contralto2). We used its core with a small program of ours in place of its windows, which joins the Altos with a cable.

1. Start the Gateway, and wait for the `G` that slides down.
2. On Adele's Alto type `BootFrom DMT.boot` and Return. The rabbit appears: this Alto is asleep.
3. On Alan's Alto type `BootFrom Messenger.boot` and Return.
4. Type `Adele` and Return. `Booting alto`: on her Alto the test stops, the system of the disk starts and, by itself, Messenger. In about half a minute Alan's Alto asks `From:`
5. Type `Alan` and Return, and at `Message:`, `The soup is ready.` and Return. Return on an empty line sends it.
6. In about 20 seconds the message goes by on Adele's screen. To answer, type there `Alan`, Return, and the same again: it goes by on his.

## What was missing

Messenger was in the archive, `[Io]<Murray>Messenger.boot`, but not a disk ready to be woken. That takes two things:

- **What to do when somebody calls.** The line `eventRFC` in `user.cm` says it. Ours starts Messenger.
- **A memory test that wakes up.** The one on the usual diagnostics disk is newer and shows a clock, and on our own emulator, Interim, it did not wake. We put in its place the one of Easter of 1981, with the rabbit.

## More about the Altos asleep

John Shoch and Jon Hupp used those idle Altos for their ["worm" programs](https://cacm.acm.org/research/the-worm-programs-early-experience-with-a-distributed-computation), which lived in many machines at once.

## Thanks

To the authors of Messenger, whose names we did not find; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script, the list of commands and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
