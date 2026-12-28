# BravoX, before Word (1981)

**This recipe has moved to [Interim, `recoveries/alto/bravox`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/bravox), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `bravox-bfs`.

BravoX is the successor of Bravo, the editor of the Xerox Alto that showed text as it would be printed. Bravo had modes and commands of one letter. BravoX has menus,
a ruler, and looks for characters and paragraphs. [Charles Simonyi led it](https://en.wikipedia.org/wiki/Bravo_(editor)) at Xerox. He left for Microsoft and,
with Richard Brodie, made Word. Brodie [came in toward the end of BravoX](https://www.vintagecomputing.com/?p=1165), "a WYSIWYG text editor
philosophically very much like Word", although "of course we wrote Word from scratch".

This recipe rebuilds the disk that Xerox gave to its users, with version 6.0.1Z, of May 8, 1981, its fonts, Chat, Empress and Neptune.

<img src="images/paragraph-menu.png" width="48%" alt="The paragraph menu of BravoX, with its ruler, over a centered title">
<img src="images/character-menu.png" width="48%" alt="The character menu of BravoX, with faces and sizes">

The paragraph menu, with its ruler, and the character menu.

**There is no Xerox software here**, only a script and these notes. The script downloads the disk from the site that publishes it. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-bravox-pack.sh
```

It writes `bravox.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## What we found on the way

**The disk was public, but not in a form that an emulator loads.** The archive has `BravoX.BFS`, a copy made with CopyDisk to keep on a file server.
The script turns it back into a pack with `par`, of [palo](https://github.com/hsnaves/palo). Nothing in it needed repair.

**It needs an Alto II.** On an Alto I it says `Out of room for segments` and returns to the Executive.

**Its help is not on the disk.** `Help` looks for a server and says `Server not found`.

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 1K of control RAM; we used its core with a small program of ours in place of its
windows. We also ran it on our own emulator, Interim. Load `bravox.dsk` in drive 0.

1. Type `BravoX` and Return. Type a title, Return, and some text.
2. Click a word of the title with the middle button (YELLOW), and extend the selection with the right one (BLUE).
3. Click `Detail`, on the second line of the menus, with the left button (RED), and then `Char`.
4. Click `Bold`, `Helvetica`, `18` and `Apply`.
5. Click `Para`, `Ctr` and `Apply`. The title is centered, under a ruler.

`Save all` saves, once you have typed a name in the `<>` after `title:`. Not every size has a font for the screen: Helvetica stops at 18. We have not tried `Print`, styles, tables or telex.

## To read

- [Charles Simonyi and Richard Brodie, creators of Microsoft Word](https://www.vintagecomputing.com/?p=1165), an interview of 2008
- [The folder of the disk](https://xeroxparcarchive.computerhistory.org/indigo/basicdisks/.index.html), in the archive of the museum

## Thanks

To Charles Simonyi and the people who made BravoX; to hsnaves, for [palo](https://github.com/hsnaves/palo); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
