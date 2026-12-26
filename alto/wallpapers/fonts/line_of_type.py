import numpy as np


def without_side_blanks(glyphs):
    columns = glyphs.any(axis=0).nonzero()[0]
    return glyphs[:, columns[0]:columns[-1] + 1]


def ink_rows(glyphs):
    rows = glyphs.any(axis=1).nonzero()[0]
    return int(rows[0]), int(rows[-1]) + 1


class LineOfType:
    def __init__(self, width):
        self._width = width
        self._pieces = []

    def add(self, glyphs, ascent):
        self._pieces.append((without_side_blanks(glyphs), ascent))

    def has_room_for(self, glyphs, least_gap):
        return self._ink_width() + without_side_blanks(glyphs).shape[1] + least_gap * len(self._pieces) <= self._width

    def drawn(self):
        above = max(ascent - ink_rows(glyphs)[0] for glyphs, ascent in self._pieces)
        below = max(ink_rows(glyphs)[1] - ascent for glyphs, ascent in self._pieces)
        line = np.zeros((above + below, self._width), np.uint8)
        gap = (self._width - self._ink_width()) / (len(self._pieces) - 1)
        x = 0
        for glyphs, ascent in self._pieces:
            top, bottom = ink_rows(glyphs)
            y = above - ascent + top
            line[y:y + bottom - top, int(x):int(x) + glyphs.shape[1]] |= glyphs[top:bottom]
            x += glyphs.shape[1] + gap
        return line

    def _ink_width(self):
        return sum(glyphs.shape[1] for glyphs, _ in self._pieces)
