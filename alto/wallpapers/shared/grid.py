import numpy as np

from wallpaper import Wallpaper

ENLARGEMENT = 3
CELL = 16 * ENLARGEMENT
COLUMN_GAP, ROW_GAP = 17, 18
COLUMNS_PER_SCREEN = 9


def span(cells, gap):
    return cells * CELL + (cells - 1) * gap


class Grid:
    def __init__(self, rows, columns):
        self.wallpaper = Wallpaper(columns // COLUMNS_PER_SCREEN)
        self._left = (self.wallpaper.width - span(columns, COLUMN_GAP)) // 2
        self._top = (self.wallpaper.height - span(rows, ROW_GAP)) // 2

    def put(self, drawing, row, column, rows=1, columns=1):
        enlarged = np.kron(drawing, np.ones((ENLARGEMENT, ENLARGEMENT), np.uint8))
        height, width = enlarged.shape
        self.wallpaper.put(enlarged,
                           self._left + column * (CELL + COLUMN_GAP) + (span(columns, COLUMN_GAP) - width) // 2,
                           self._y(row) + (span(rows, ROW_GAP) - height) // 2)

    def make_band(self, row):
        self.wallpaper.swap_black_and_white(self._y(row) - ROW_GAP // 2, self._y(row) + CELL + ROW_GAP // 2)

    def _y(self, row):
        return self._top + row * (CELL + ROW_GAP)
