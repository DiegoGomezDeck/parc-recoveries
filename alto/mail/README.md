# Electronic mail: Laurel, and the server that kept the letters

**This recipe has moved to [Interim, `recoveries/alto/mail`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/mail), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the room `network-mail`.

Laurel was the mail program of PARC. This recipe sends a letter from one Alto to another with Xerox's own programs: Laurel 6 on the disks of the two people, and
IFS, the Interim File System, on the server, which keeps the letters until their readers come for them.

<img src="images/alan.png" width="48%" alt="Laurel on Alan's Alto, with a letter to Adele, delivered"> <img src="images/adele.png" width="48%" alt="Laurel on Adele's Alto, with the letter of Alan">

On the left, Alan's Alto: the letter to Adele is `delivered`. On the right, Adele's, a minute later: the letter is in her list, and open.

**There is no Xerox software here**, only a script and these notes. The script downloads the files from the sites that publish them. The Computer History Museum
offers its files for non-commercial use only: read its terms before you run the script.

## What was missing

Laurel starts on several public packs, but has nobody to talk to. We found no public pack of an IFS with its users, so we made one, from zero, with the
programs that PARC used for that:

- **The file server.** The museum has the disk that started an IFS, `IFS.BFS`. Its files lived on another disk, a Trident of 300 megabytes. That one
  has to be made: `TFU` formats it and `IFS/C` makes the file system.
- **No Grapevine.** Later, mail at PARC went through Grapevine, a network of servers. Laurel still knew the way before it: when the registry of a
  user, here `PA`, has only one address on the network, Laurel gives the letters to the mail server of the IFS at that address.
- **The names.** So the Gateway has to say that Ivy is `1#3#` and PA is `1#3#7`. The pack of [the Gateway](../gateway/README.md) already does.

## Build the packs

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler.

```sh
./build-ifs-pack.sh
../gateway/build-gateway-pack.sh
```

They write `ifs.dsk` and `gateway.dsk44`, and check that they have the sha256 they had for us. The disk of Alan and Adele is `nonprog.dsk`, which comes with
ContrAlto 2: make two copies of it.

## Four Altos on one network

| | Gateway | Ivy, the server | Alan | Adele |
|---|---|---|---|---|
| Alto II with | 3K of control RAM | 1K of control RAM | 1K of control RAM | 1K of control RAM |
| Host address, in octal | 1 | 3 | 101 | 102 |
| Drive 0 | `gateway.dsk44` | `ifs.dsk` | `nonprog.dsk` | `nonprog.dsk` |
| Trident drive 0 | | `ivy.dsk300`, new | | |

We ran them on [ContrAlto 2](https://github.com/jdersch/Contralto2), with its core and a small program of ours in place of its windows, which joins the
Altos with a cable. ContrAlto 2 can join Altos over UDP, but we did not try that. It ignores the packets that come from its own IP address, so you will need one
computer for each. And it keeps for an Alto the packets that came while it was not listening: with those old packets Laurel hung before its first screen,
until our program stopped delivering them. Over UDP the same may happen. The same letter goes from Alan to Adele on our own emulator, Interim, in one window.

## Once: make the disk of Ivy

Only Ivy has to be on. The times are those of a real Alto.

1. `SetTime/mz`, then `22-Dec-84 12:00` and `-1`, the time zone. IFS does not trust a clock far from its own year, 1984.
2. `tfu certify 1` and Return. It asks if it may wipe the pack: type `ok`, **without Return**. It takes about 12 minutes.
3. `IFS/C`. Answer `y`, `1` disk unit, disk drive `0`, the name `Ivy`, Return for the size of the directory, and `y`. It takes about 6 minutes, and
   ends with a black screen and a small `IFS` that moves: the server is running.

Now turn on Alan's Alto, and make the users from it:

1. `Chat`, and `3#` as the host. Sign in as `System`, with the password `IFS`.
2. `Enable`.
3. `Create Alan`, the password `alto`, then `Mail` and Return, and an empty line to end. The same for `Create Adele`.
4. `Mail`, then `Registry`, `PA`, `Enable system` and `Quit`.
5. `Change System`, then `Default PA`, `Enable Name`, `Enable Time`, each with Return and another one to confirm, and an empty line to end.
6. `Halt` stops the server, and `Quit` ends Chat. Do not turn Ivy off before that: the disk would be left with its directory half written, as happened to us.
   Keep `ivy.dsk300`.

## Send a letter

1. On the Gateway: `Install`, as in [its recipe](../gateway/README.md), and `RunMesa Gateway`.
2. On Ivy: `SetTime/mz` with the same date and zone, and `IFS`.
3. On the other two: `Login`, with `Alan` or `Adele`, and `alto`. Wait for the `G` of the Gateway, about two minutes, and type `Laurel`. In
   about a minute and a half it says `Mailbox empty`.

On the mouse of the Alto, RED is the left button and YELLOW the middle one. Point at the foot of the letters.

4. Alan clicks RED on `New form`. YELLOW on a blank selects it, `r` replaces it and Esc ends. Fill in the topic, `Adele` in the recipients, and the letter. YELLOW on
   the copies and `d` deletes them. Laurel draws the form again after the first letter you type: wait a moment there.
5. RED on `Deliver`, at the right. It says `delivered`.
6. Adele clicks RED on `New mail`, and on `Display` to read the letter.

## Thanks

To hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
