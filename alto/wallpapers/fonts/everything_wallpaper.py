import sys

import numpy as np

from alto_font import trimmed
from font_collection import FontCollection
from line_of_type import LineOfType, ink_rows
from wallpaper import Wallpaper

SCREENS_PER_SIDE = 3
MARGIN = 24
LEAST_GAP = 4
PLACE_OF_FONTS_OF_DRAWING_PARTS = {"Template64": 49, "Gates32": 48}
CENTER_OF_BIG_LETTERS = 14


def height_of(name, font):
    usual = int(np.median([len(trimmed(glyph)) for glyph in font.glyphs.values()]))
    return PLACE_OF_FONTS_OF_DRAWING_PARTS.get(name, usual), max(len(glyph) for glyph in font.glyphs.values())


def from_big_to_small(fonts):
    def order(named_font):
        name, font = named_font
        folder, _, file = name.rpartition("/")
        return [-height for height in height_of(name, font)], file, folder
    return sorted(fonts, key=order)


def ascent_of(name, font, glyph):
    return sum(ink_rows(glyph)) // 2 + CENTER_OF_BIG_LETTERS if name in PLACE_OF_FONTS_OF_DRAWING_PARTS else font.ascent


def lines_of(fonts, width):
    lines = [LineOfType(width)]
    for name, font in from_big_to_small(fonts):
        for _, glyph in sorted(font.glyphs.items()):
            if not lines[-1].has_room_for(glyph, LEAST_GAP):
                lines.append(LineOfType(width))
            lines[-1].add(glyph, ascent_of(name, font, glyph))
    return [line.drawn() for line in lines]


def compose(fonts):
    wallpaper = Wallpaper(SCREENS_PER_SIDE)
    lines = lines_of(fonts, wallpaper.width - 2 * MARGIN)
    gap = (wallpaper.height - 2 * MARGIN - sum(len(line) for line in lines)) / (len(lines) - 1)
    y = MARGIN
    for line in lines:
        wallpaper.put(line, MARGIN, int(y))
        y += len(line) + gap
    return wallpaper


if __name__ == "__main__":
    fonts_folder, picture = sys.argv[1:]
    compose(FontCollection(fonts_folder)).save(picture)
