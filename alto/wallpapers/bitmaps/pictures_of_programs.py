import sys
from pathlib import Path

import numpy as np
from PIL import Image

BITS_PER_WORD = 16
FACES = 6
PICTURE_HEADER_WORDS = 3


def words_of(path):
    return np.frombuffer(path.read_bytes(), ">u2")


def bitmap(words, words_per_row):
    return np.unpackbits(words.view(np.uint8)).reshape(-1, words_per_row * BITS_PER_WORD)


def puzzle(words, first, stride, across, down, words_per_row, rows):
    tiles = [bitmap(words[start:start + words_per_row * rows], words_per_row)
             for start in range(first, first + across * down * stride, stride)]
    return np.vstack([np.hstack(tiles[row * across:(row + 1) * across]) for row in range(down)])


def sliding_puzzle(words):
    return puzzle(words, first=1618, stride=1026, across=4, down=4, words_per_row=8, rows=128)


def face(words, number):
    return puzzle(words, first=2189 + number * 12 * 256, stride=256, across=3, down=4, words_per_row=4, rows=64)


def smalltalk_picture(words):
    width, height = int(words[0]), int(words[1])
    words_per_row = (width + BITS_PER_WORD - 1) // BITS_PER_WORD
    end = PICTURE_HEADER_WORDS + words_per_row * height
    return 1 - bitmap(words[PICTURE_HEADER_WORDS:end], words_per_row)[:, :width]


def pictures(folder):
    yield "lenna", sliding_puzzle(words_of(folder / "cutie.run"))
    yield "turkey", sliding_puzzle(words_of(folder / "Turkey.Run"))
    yield "elf", smalltalk_picture(words_of(folder / "elf.pic"))
    faces = words_of(folder / "MugShot.RUN")
    for number in range(FACES):
        yield f"face{number}", face(faces, number)


if __name__ == "__main__":
    files, target = map(Path, sys.argv[1:])
    for name, white in pictures(files):
        Image.fromarray(255 * white).convert("1").save(target / f"{name}.png")
