import numpy as np
from PIL import Image

SCREEN_WIDTH, SCREEN_HEIGHT = 606, 808


class Wallpaper:
    def __init__(self, screens_per_side):
        self.width, self.height = SCREEN_WIDTH * screens_per_side, SCREEN_HEIGHT * screens_per_side
        self._ink = np.zeros((self.height, self.width), np.uint8)

    def put(self, drawing, x, y):
        height, width = drawing.shape
        place = self._ink[y:y + height, x:x + width]
        assert not (place & drawing).any(), "two drawings share a dot"
        place |= drawing

    def swap_black_and_white(self, top, bottom):
        self._ink[top:bottom] ^= 1

    def save(self, path):
        Image.fromarray(255 - 255 * self._ink).convert("1").save(path)
