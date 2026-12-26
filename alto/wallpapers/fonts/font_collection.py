from pathlib import Path

import numpy as np

from alto_font import AltoFont

LIST = Path(__file__).parent / "font-files"


def characters(text):
    return [int(code[1:]) for code in text.split("+")] if text.startswith("#") else [ord(letter) for letter in text]


class FontCollection:
    def __init__(self, folder):
        names = [line.split()[1] for line in LIST.read_text().splitlines()]
        self._fonts = {name: AltoFont.read(next(Path(folder, name).parent.glob(f"{Path(name).name}.*")))
                       for name in names}

    def __iter__(self):
        return iter(self._fonts.items())

    def __getitem__(self, name):
        return self._fonts[name]

    def text(self, name, codes):
        glyphs = self[name].glyphs
        return np.hstack([glyphs[code] for code in codes if code in glyphs])
