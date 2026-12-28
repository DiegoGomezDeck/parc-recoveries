# The Gateway, and the programs that came over the network

**This recipe has moved to [Interim, `recoveries/alto/gateway`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/gateway), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the room `network-netexec`. It has the programs over the network; `time-server` and `network-names` have the time and the names of the machines. The disks of the Gateway are almost the same as the one of this recipe.

An Alto could start a program that its disk did not have: a Gateway kept programs for the whole network, and NetExec, the Network Executive, loaded them over
the cable. This recipe puts back together the disk of a Gateway: Xerox's own program of 21 June 1982, with 43 boot files to give, and the names of the
machines of its network.

<img src="images/netexec.png" width="48%" alt="NetExec lists the programs that the Gateway gives"> <img src="images/star-wars.png" width="48%" alt="StarWars, loaded over the network">

On the left, NetExec on the second Alto, which the Gateway calls Alan, with the programs that the network offers. On the right, `StarWars`, one of them. The disk of
that Alto does not have it.

**There is no Xerox software here**, only a script, two lists of names and numbers, and these notes. The script downloads the files from the sites that
publish them. The Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## What was missing

The museum has the Gateway, `[Ibis]<AltoGateway>`, but not a disk with it. `NewGatewayDisk.cm`, Murray's command file, says what such a disk needs. We followed it,
with these changes:

- **The programs to give.** The Gateway needs a list with a number for each boot file. Ours has the 43 Alto files of `Brio.txt`, the list of another server, whose
  files are in `[Io]<Murray>`.
- **`NewGateway.txt`.** We wrote it with Xerox's syntax: net 1, host 1, and the time zone of Madrid. As in Xerox's own, the screen is off. With the screen on, on
  Interim, the boot files arrived cut short: the Alto had no time left for the network. We deduce from the microcode that a real one does the same.
- **`Pup-Network.directory`.** The names of the machines. We wrote `Pup-Network.txt` and compiled it with Xerox's own compiler, `BuildUnivDirectory.run`. The
  names are Gateway (`1#1#`), Alan (`1#101#`), Adele (`1#102#`) and Dan (`1#103#`), and, for [the mail](../mail/README.md), Ivy (`1#3#`) and PA (`1#3#7`).
- **`RunMesa.run` and the font** come from `MesaProg.BFS`, the museum's copy of a Mesa disk. An older `RunMesa` does not accept the Gateway.

## Build the pack

You need `bash`, `curl`, `tar`, `python3`, `shasum` and a C compiler.

```sh
./build-gateway-pack.sh
```

It writes `gateway.dsk44`, and checks that it has the sha256 it had for us. The list of files is in `gateway-files`.

## Use it

**It needs two Altos on one network.** The Gateway needs an Alto II with 3K of control RAM.

We ran both on [ContrAlto 2](https://github.com/jdersch/Contralto2). We used its core with a small program of ours in place of its windows, which joins two
Altos with a cable. ContrAlto 2 can join Altos over UDP, but we did not try that. It ignores the packets that come from its own IP address, so you
will need two computers. An almost equal pack runs on our own emulator, Interim.

| | Gateway | The other Alto |
|---|---|---|
| Alto | Alto II, 3K of control RAM | Alto I, or Alto II with 1K of control RAM |
| Host address, in octal | 1 | 101 |
| Drive 0 | `gateway.dsk44`, as a Diablo 44 | `diag.dsk`, which comes with ContrAlto 2 |

On the Gateway:

1. Type `Install`. Answer `n` to the long dialog, give your name and a name for the disk, and answer `n` to the password. The Alto starts again.
2. Type `RunMesa Gateway`. The screen goes dark. After about two minutes the cursor becomes a `G` that slides down: it is ready.

On the other Alto:

1. Type `NetExec`. It comes over the network. The header ends with `[Alan]`, the name that the Gateway gives to `1#101#`.
2. Wait about five seconds, because NetExec loses what you type before. Press `?`, without Return, to see what the network offers.
3. Type a name and Return: `Boggs` is a portrait, `Kal` a kaleidoscope, `StarWars` a flight over the Death Star. To load another, start this Alto again.
   These three, and NetExec, are the ones we loaded on ContrAlto 2; on the Alto I, only NetExec and `Boggs`.

The Gateway is also a time server, but it gives no time until another server tells it the date, or somebody sets it by hand in its window, which needs the
screen.

## Thanks

To hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch, for ContrAlto; to PARC and the Computer History Museum, for the archive.

The scripts and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
