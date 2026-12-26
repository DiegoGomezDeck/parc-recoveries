import sys
from pathlib import Path

from alto_font import trimmed
from font_collection import FontCollection, characters
from grid import Grid


def compose(layout, fonts):
    (_, *size), *lines = (line.split() for line in Path(layout).read_text().splitlines())
    grid = Grid(*map(int, size))
    for *cells, font, text in (line for line in lines if line[0] != "band"):
        grid.put(trimmed(fonts.text(font, characters(text))), *map(int, cells))
    for _, row in (line for line in lines if line[0] == "band"):
        grid.make_band(int(row))
    return grid.wallpaper


if __name__ == "__main__":
    fonts_folder, layout, picture = sys.argv[1:]
    compose(layout, FontCollection(fonts_folder)).save(picture)
