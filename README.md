# parc-recoveries

Recipes that bring software of Xerox PARC back to life, on emulators of the machines it was written for.

Each recipe downloads original files from the archives that publish them, repairs or assembles what is missing, and says how to run the
result. Each one also tells what was broken, how we found it, and what we have not checked.

| Platform | Recovery | Year | What it is |
|---|---|---|---|
| Xerox Alto | [Gypsy](alto/gypsy/README.md) | 1975 | The editor of Larry Tesler and Timothy Mott, with cut, copy and paste and no modes |
| Xerox Alto | [The disk of Stanford](alto/stanford-disk/README.md) | 1981 | A damaged pack of its Computer Science Department, with Neptune, Draw and Bravo, very probably the one in BYTE's photos |
| Xerox Alto | [Mesa 5](alto/mesa-5/README.md) | 1979 | The disk of a Mesa programmer, on two packs, with compiler, binder and debugger |
| Xerox Alto | [Mesa 6](alto/mesa-6/README.md) | 1980 | Alto/Mesa 6.0 with its compiler and debugger, moved from a pack of 14 sectors that no Alto reads |
| Xerox Alto | [Boot files](alto/boot-files/README.md) | Various | 45 programs that started with no disk: games, diagnostics, network programs |
| Xerox Alto | [Network games](alto/netboot-games/README.md) | Not known | Iran Wars, Galaxians, Astro-roids and others that came from a boot server |
| Xerox Alto | [FRED and PrePress](alto/fred/README.md) | 1978 to 1982 | Draw a letter with curves, turn it into a font, and write with it in Bravo |
| Xerox Alto | [JaM](alto/jam/README.md) | 1981 | The language of John Warnock and Martin Newell that came before PostScript |
| Xerox Alto | [Griffin](alto/griffin/README.md) | 1981 | An illustrator for color printers, with eight pictures drawn at PARC |
| Xerox Alto | [Poppy](alto/poppy/README.md) | 1978 | Documents joined by links that you click, with a Back button, by Ronald Rivest |
| Xerox Alto | [BravoX](alto/bravox/README.md) | 1981 | The successor of Bravo, with menus, a ruler and looks, by the people who later made Microsoft Word |
| Xerox Alto | [ALE](alto/ale/README.md) | 1980 | An editor of plans to scale, with the plan of a kitchen |
| Xerox Alto | [ProofReader](alto/proofreader/README.md) | 1976 | A spelling checker with 35,000 words in a B-tree |

There is one folder per platform and, inside it, one per recovery. The Alto comes first; other machines of PARC can follow.

## No Xerox files here

This repository has only scripts, lists of addresses, notes and screenshots of the programs running. The files come from the
[Xerox PARC archive](https://xeroxparcarchive.computerhistory.org/index.html) of the Computer History Museum, which offers them
"for non-commercial use only", and from other public collections, which each recipe names. Read their terms before you run a recipe, and please
do not publish the disks you build without checking that you may.

## License

[MIT](LICENSE), for our scripts and notes. It does not cover the files that the scripts download, or the programs and pictures that the screenshots show.
