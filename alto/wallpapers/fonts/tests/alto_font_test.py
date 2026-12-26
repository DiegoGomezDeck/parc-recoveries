import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent.parent))
from alto_font import AltoFont

A, B = ord("A"), ord("B")


def written(suffix, words):
    path = Path(tempfile.mkdtemp()) / f"Tiny.{suffix}"
    path.write_bytes(b"".join(word.to_bytes(2, "big") for word in words))
    return path


class AltoFontTest(unittest.TestCase):
    def test_a_strike_keeps_all_its_characters_in_one_bitmap(self):
        header = [0x8000, A, B, 3]
        body = [0, 1, 1, 0, 1, 0b1010000000000000, 0b0111100000000000, 0, 2, 5, 5]
        font = AltoFont.read(written("strike!1", header + body))
        self.assertEqual(font.ascent, 1)
        self.assertEqual(font.glyphs[A].tolist(), [[1, 0], [0, 1]])
        self.assertEqual(font.glyphs[B].tolist(), [[1, 0, 0], [1, 1, 1]])

    def test_an_al_font_keeps_a_bitmap_per_character(self):
        pointers = [0] * 256
        first_free = 2 + 256
        pointers[A] = first_free + 1 - (2 + A)
        cell = [0b1100000000000000, 2 * 2 + 1, 1 << 8 | 1]
        font = AltoFont.read(written("al!1", [3, 2 << 8] + pointers + cell))
        self.assertEqual(font.ascent, 2)
        self.assertEqual(font.glyphs[A].tolist(), [[0, 0], [1, 1], [0, 0]])

    def test_an_al_font_skips_a_character_that_is_past_the_end_of_the_file(self):
        pointers = [0] * 256
        pointers[B] = 1000
        self.assertEqual(AltoFont.read(written("al!1", [3, 2 << 8] + pointers)).glyphs, {})


unittest.main()
