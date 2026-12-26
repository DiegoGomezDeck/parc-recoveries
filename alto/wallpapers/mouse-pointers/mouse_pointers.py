import sys
from pathlib import Path

import numpy as np

from grid import Grid

ROWS, COLUMNS = 12, 9
POINTER_ROWS = 16
BLACK_BAND = 4


def pointer(line):
    words = np.array([int(word, 16) for word in line.split()[:POINTER_ROWS]], ">u2")
    return np.unpackbits(words.view(np.uint8)).reshape(POINTER_ROWS, POINTER_ROWS)


def compose(lines):
    grid = Grid(ROWS, COLUMNS)
    for index, line in enumerate(lines):
        grid.put(pointer(line), *divmod(index, COLUMNS))
    grid.make_band(BLACK_BAND)
    return grid.wallpaper


if __name__ == "__main__":
    pointers, picture = sys.argv[1:]
    compose(Path(pointers).read_text().splitlines()).save(picture)
