import sys
from pathlib import Path

from font_collection import FontCollection, characters
from line_of_type import LineOfType, ink_rows
from wallpaper import Wallpaper

SIDE_MARGIN = 14
FONTS_OF_DRAWING_PARTS = ("Template", "Gates")


def line_of(words, fonts, width):
    line = LineOfType(width)
    for word in words:
        name, _, text = word.partition("=")
        glyphs = fonts.text(name, characters(text or name))
        rests_on_the_line = name.startswith(FONTS_OF_DRAWING_PARTS)
        line.add(glyphs, ink_rows(glyphs)[1] if rests_on_the_line else fonts[name].ascent)
    return line.drawn()


def compose(layout, fonts):
    wallpaper = Wallpaper(1)
    kinds_and_words = [(kind, words) for kind, *words in map(str.split, Path(layout).read_text().splitlines())]
    lines = [line_of(words, fonts, wallpaper.width - 2 * SIDE_MARGIN) for _, words in kinds_and_words]
    gap = (wallpaper.height - sum(len(line) for line in lines)) / len(lines)
    y = gap / 2
    for (kind, _), line in zip(kinds_and_words, lines):
        wallpaper.put(line, SIDE_MARGIN, round(y))
        if kind == "band":
            wallpaper.swap_black_and_white(round(y - gap / 2), round(y + len(line) + gap / 2))
        y += len(line) + gap
    return wallpaper


if __name__ == "__main__":
    fonts_folder, layout, picture = sys.argv[1:]
    compose(layout, FontCollection(fonts_folder)).save(picture)
