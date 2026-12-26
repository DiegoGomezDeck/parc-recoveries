import sys
from pathlib import Path

import numpy as np
from PIL import Image

from wallpaper import SCREEN_HEIGHT, SCREEN_WIDTH

SCREENS_PER_SIDE = 4
WHITE, BLACK = 255, 0
GAP = 36
PHOTO_ROWS = 608
MIDDLE_ROWS = 1060
BAND_ROWS = 364
FACE_WIDTH, FACE_HEIGHT = 192, 256
MENU_OF_GRIFFIN = (98, 28, 452, 50)
BELOW_THE_MENU = (0, 50, SCREEN_WIDTH, 780)


def uncovered(finished, menu_hidden):
    picture = finished.copy()
    picture.paste(menu_hidden.crop(MENU_OF_GRIFFIN), MENU_OF_GRIFFIN[:2])
    return picture


def trimmed(picture, paper=WHITE):
    ink = np.asarray(picture) != paper
    rows, columns = ink.any(axis=1).nonzero()[0], ink.any(axis=0).nonzero()[0]
    return picture.crop((int(columns[0]), int(rows[0]), int(columns[-1]) + 1, int(rows[-1]) + 1))


class Pieces:
    def __init__(self, folder):
        self._folder = Path(folder)

    def picture(self, name):
        return Image.open(self._folder / f"{name}.png").convert("L").point(lambda level: WHITE * (level > 127))

    def photo(self, name):
        return self.picture(f"photo-{name}").crop((0, 0, SCREEN_WIDTH, PHOTO_ROWS))

    def drawing(self, name, area=BELOW_THE_MENU):
        return trimmed(self.picture(f"griffin-{name}").crop(area))

    def screen(self, name, area):
        return self.picture(f"screen-{name}").crop(area)

    def white_figures(self, name, area):
        return trimmed(self.screen(name, area), paper=BLACK)

    def faces(self):
        sheet = Image.new("L", (3 * FACE_WIDTH, 2 * FACE_HEIGHT))
        for number in range(6):
            row, column = divmod(number, 3)
            sheet.paste(self.picture(f"face{number}"), (column * FACE_WIDTH, row * FACE_HEIGHT))
        return sheet


class Page:
    def __init__(self):
        self.image = Image.new("L", (SCREENS_PER_SIDE * SCREEN_WIDTH, SCREENS_PER_SIDE * SCREEN_HEIGHT), WHITE)

    def put_row(self, y, height, pictures):
        gap = (self.image.width - sum(picture.width for picture in pictures)) / (len(pictures) + 1)
        x = gap
        for picture in pictures:
            self._put(picture, x, y + (height - picture.height) / 2)
            x += picture.width + gap

    def put_columns(self, y, height, columns):
        widths = [max(picture.width for picture in column) for column in columns]
        gap = (self.image.width - sum(widths)) / (len(columns) + 1)
        x = gap
        for width, column in zip(widths, columns):
            self._put_column(x, width, y, height, column)
            x += width + gap

    def put_black_band(self, y, height):
        self.image.paste(BLACK, (0, y, self.image.width, y + height))

    def _put_column(self, x, width, y, height, pictures):
        gap = (height - sum(picture.height for picture in pictures)) / (len(pictures) - 1)
        for picture in pictures:
            self._put(picture, x + (width - picture.width) / 2, y)
            y += picture.height + gap

    def _put(self, picture, x, y):
        self.image.paste(picture, (round(x), round(y)))


def compose(folder):
    pieces, page = Pieces(folder), Page()
    page.put_row(0, PHOTO_ROWS, [pieces.photo(name) for name in ("parc", "milk", "peppers", "mandrill")])

    middle = PHOTO_ROWS + GAP
    page.put_columns(middle, MIDDLE_ROWS, [
        [pieces.drawing("phone", (0, 0, 606, 785)), pieces.screen("maze-war", (162, 444, 418, 572))],
        [pieces.faces(), pieces.drawing("grenouille")],
        [pieces.picture("lenna"), pieces.picture("turkey")],
        [pieces.drawing("PIGS"), pieces.picture("elf")],
    ])

    band = middle + MIDDLE_ROWS + GAP
    page.put_black_band(band, BAND_ROWS)
    page.put_row(band, BAND_ROWS, [
        pieces.screen("globe", (120, 235, 460, 575)),
        pieces.white_figures("iran-wars", (40, 150, 560, 420)),
        pieces.white_figures("invaders", (40, 100, 560, 400)),
        pieces.white_figures("missile-command", (30, 495, 320, 575)),
        pieces.white_figures("galaxian", (165, 80, 425, 225)),
    ])

    bottom = band + BAND_ROWS + GAP
    page.put_columns(bottom, page.image.height - bottom - GAP, [
        [pieces.drawing("partridgetree", (0, 50, 606, 655)), pieces.drawing("Rockhopper", (0, 50, 606, 620))],
        [pieces.drawing("hencard", (0, 0, 589, 808)), pieces.screen("chess", (37, 262, 517, 382))],
        [pieces.drawing("iris"), pieces.drawing("rose")],
        [pieces.drawing("cat"), pieces.drawing("Griffin")],
        [pieces.drawing("roses"), pieces.drawing("camelia")],
    ])
    return page.image.convert("1", dither=Image.Dither.NONE)


if __name__ == "__main__":
    pieces_folder, picture_path = sys.argv[1:]
    compose(pieces_folder).save(picture_path)
