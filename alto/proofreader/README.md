# ProofReader, a spelling checker (1976)

**This recipe has moved to [Interim, `recoveries/alto/proofreader`](https://github.com/DiegoGomezDeck/Interim/tree/main/recoveries/alto/proofreader), where it goes on. This copy does not change any more.**

[More recipes: other software of Xerox PARC, running again](../../README.md)

To see it in [Interim](https://github.com/DiegoGomezDeck/Interim), our own emulator, open the demo `proofreader`.

ProofReader reads a text and lists the words that are not in its dictionary, of about 35,000 English words. Its
[manual](https://xeroxalto.computerhistory.org/_cd8_/altodocs/.proofreader.tty!2.html), of September 10, 1975, is a pleasure to read: "L'Academie Parc reserves the right
to control the content of the main dictionary".

The dictionary is a B-tree. The manual does not give the name of its author, but it keeps the dictionary in the directory `<MCCREIGHT>`. We take the author to be Edward McCreight, who
invented the B-tree with Rudolf Bayer and worked at Xerox PARC. The manual says that the keys near the root are shorter than those in the leaves: "I plan to write a paper about it when I get
a chance". In September 1977 McCreight published [Pagination of B*-trees with variable-length records](https://dblp.org/rec/journals/cacm/McCreight77). It is probably that paper.

This recipe rebuilds the disk that Xerox gave to its users, with ProofReader, its dictionary and Bravo to write.

<img src="images/bravo.png" width="48%" alt="A text with three mistakes in Bravo">
<img src="images/proofreader.png" width="48%" alt="ProofReader lists quik, dgo and sentense">

A text with three mistakes, and ProofReader finding them.

**There is no Xerox software here**, only a script and these notes. The script downloads the disk from the site that publishes it. The
Computer History Museum offers its files for non-commercial use only: read its terms before you run the script.

## Build the pack

You need `bash`, `curl`, `tar`, `shasum` and a C compiler.

```sh
./build-proofreader-pack.sh
```

It writes `proofreader.dsk`, a Diablo 31 pack, and checks that it has the sha256 it had for us.

## What we found on the way

**The disk was public, but not in a form that an emulator loads.** The archive has `ProofReader.BFS`, a copy made with CopyDisk to keep on a file server.
The script turns it back into a pack with `par`, of [palo](https://github.com/hsnaves/palo). Nothing in it needed repair.

**It does not correct.** The manual says so: it "will simply bring all the non-words to the user's attention".

## Use it

We ran it on [ContrAlto 2](https://github.com/jdersch/Contralto2), set as an Alto II with 1K of control RAM; we used its core with a small program of ours in place of its
windows. Set as an Alto I, it checks `typo.txt` too. Load `proofreader.dsk` in drive 0.

1. Type `Bravo` and Return.
2. Type `i`, then a text with mistakes, and Esc. We wrote `The quik brown fox jumps over the lazy dgo.` and `Xerox Alto computer sentense.`
3. Type `p`, then `typo.txt` and Esc. Type `q` and Return.
4. Type `ProofReader typo.txt` and Return. It answers `15 words processed, 3 questionable spellings`.
5. Type `Type QSpell.Tx` and Return, to see them: `quik (1)  dgo (1)  sentense (1)`.

`SampleDoc.bravo`, which comes on the disk, is much longer: we left it reading and did not see the end.

## To read

- [PROOFREADER, An Interim English Text Proofreader](https://xeroxalto.computerhistory.org/_cd8_/altodocs/.proofreader.tty!2.html), the manual

## Thanks

To the author of ProofReader; to hsnaves, for [palo](https://github.com/hsnaves/palo); to Josh Dersch,
for ContrAlto; to PARC and the Computer History Museum, for the archive.

The script and these notes are under the [MIT license](../../LICENSE). It does not cover the files that the script downloads.
