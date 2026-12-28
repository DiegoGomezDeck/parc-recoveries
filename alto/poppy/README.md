# Poppy, links between documents (1978)

**This recipe has moved to [Interim, `recoveries/alto/poppy`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/poppy), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demos `poppy` or `network-poppy`. The second one has the documents on a file server.

Poppy shows a document where the terms that are defined somewhere are in boldface. Click one and Poppy jumps to its definition, in the same file or in another.
`Back` returns. Any reader can add a link. Ronald Rivest signed its document at Xerox PARC on August 9, 1978; the archive names Guibas as the
author of the last program file, two days later.

It came with the root of a "documentation net", kept on a file server that everybody could write to:

> This net must be a community effort in order to be successful. Please keep the net up-to-date by inserting new sections, references, anecdotes [...]

This recipe puts Poppy and that net on a pack for an emulated Xerox Alto.

<img src="images/net.png" width="48%" alt="The root of the documentation net in Poppy, with links in boldface">
<img src="images/poppy.png" width="48%" alt="The document of Poppy">
<img src="images/how-to.png" width="48%" alt="How to be a Poppy user">
<img src="images/new-link.png" width="48%" alt="The root of the net with a new link, Fonts">

The root of the net, two clicks through two more documents, and the root again with a link we added, `Fonts`.

**There is no Xerox software here**, only a script, two lists of addresses and these notes. The script downloads the files from the sites that publish them. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum`, `perl` and a C compiler.

```sh
./build-poppy-pack.sh
```

It writes `poppy.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## What we found on the way

**The links are not in the text.** Each file `F` has an index `F+`, with one entry per term: the term, the file and the line where it is defined.
Poppy looks for those terms in whatever text it shows.

**The net pointed to a server that is gone.** Its entries name files of the server Ivy, such as `[ivy]<poppy>poppy.doc`. With no server Poppy opens an
empty page. The script removes `[ivy]<poppy>` from the two indexes listed in `poppy-net-indexes`, so the links open the copies on the pack. Nothing else is changed.

**It needs the `RunMesa.run` of its own folder**, the one of Mesa 4.

**The net is almost empty.** Most of its topics, from BCPL to Restaurants, have no definition. Its first author says that the entries are there "merely to suggest what such a net
may be like".

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), as an Alto I and as an Alto II with 1K of control RAM; we used its core with a small program of ours
in place of its windows. Load `poppy.dsk` in drive 0. Click with the left button (RED).

1. Type `RunMesa Poppy.image` and Return.
2. Click `Get`, type `Documentation.Root` and Return. More terms turn bold while you read.
3. Click **Poppy**, in the list of topics, and then **How to Get Started Using Poppy**. You have gone through three files. Click `Back` twice.

To add a link, from the root:

1. Click `Define`, type `Fonts` and Return.
2. Click **Directories**, which has a line about fonts.
3. Click `AsHere`, and then `Back`. `Fonts` is now bold; click it.

`Help` explains the other commands, and its text has links too. `Info` asks the server Ivy for the net, so here it shows an empty page: use `Get`. We have not tried `Bravo`,
`SetX`, `AddX`, `SetDir` or `Login`. `Bravo` needs files that this pack does not have.

## To read

- [The folder of Poppy](https://xeroxparcarchive.computerhistory.org/ivy/poppy/.index.html), in the archive of the museum

## Thanks

To Ronald Rivest and Guibas; to hsnaves, for [palo](https://github.com/hsnaves/palo) and [alto_files](https://github.com/hsnaves/alto_files); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
