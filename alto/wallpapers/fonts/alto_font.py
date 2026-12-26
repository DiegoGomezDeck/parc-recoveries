from pathlib import Path

import numpy as np

STRIKE_KIND_WORDS = 4
AL_HEADER_WORDS = 2
AL_CHARACTERS = 256
BITS_PER_WORD = 16


def bitmap(words, words_per_row):
    rows = words.reshape(-1, words_per_row).astype(">u2")
    return np.unpackbits(rows.view(np.uint8).reshape(len(rows), -1), axis=1)


def trimmed(glyph):
    rows, columns = glyph.any(axis=1).nonzero()[0], glyph.any(axis=0).nonzero()[0]
    return glyph[rows[0]:rows[-1] + 1, columns[0]:columns[-1] + 1]


class AltoFont:
    def __init__(self, ascent, glyphs):
        self.ascent = ascent
        self.glyphs = {code: glyph for code, glyph in glyphs.items() if glyph.any()}

    @classmethod
    def read(cls, path):
        words = np.frombuffer(Path(path).read_bytes(), ">u2").astype(int)
        return cls._from_strike(words) if ".strike" in str(path).lower() else cls._from_al(words)

    @classmethod
    def _from_strike(cls, words):
        first, last = words[1], words[2]
        ascent, descent, words_per_row = (words[STRIKE_KIND_WORDS + offset] for offset in (1, 2, 4))
        start = STRIKE_KIND_WORDS + 5
        end = start + words_per_row * (ascent + descent)
        characters = bitmap(words[start:end], words_per_row)
        edges = words[end:end + last - first + 2]
        return cls(int(ascent), {int(first) + index: characters[:, left:right]
                                 for index, (left, right) in enumerate(zip(edges, edges[1:]))})

    @classmethod
    def _from_al(cls, words):
        height, ascent = int(words[0]), int(words[1] >> 8 & 0x7F)

        def cell(code):
            pointer = AL_HEADER_WORDS + code
            width_word = pointer + words[pointer]
            blank_rows, ink_rows = words[width_word + 1] >> 8, words[width_word + 1] & 0xFF
            glyph = np.zeros((height, BITS_PER_WORD), np.uint8)
            if ink_rows:
                glyph[blank_rows:blank_rows + ink_rows] = bitmap(words[width_word - ink_rows:width_word], 1)
            is_last_cell, value = words[width_word] & 1, words[width_word] >> 1
            return glyph[:, :value] if is_last_cell else np.hstack([glyph, cell(value)])

        def is_in_the_file(code):
            pointer = AL_HEADER_WORDS + code
            return words[pointer] and pointer + words[pointer] + 1 < len(words)

        return cls(ascent, {code: cell(code) for code in range(AL_CHARACTERS) if is_in_the_file(code)})
