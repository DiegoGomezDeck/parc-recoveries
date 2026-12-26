import sys
import tempfile
import unittest
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).parent.parent
sys.path[:0] = [str(ROOT), str(ROOT.parent / "shared")]
from bitmaps_wallpaper import compose, uncovered

ALTO_SCREEN = (606, 808)
WHITE, BLACK = 255, 0


def screen_with_squares(paper, ink):
    screen = Image.new("L", ALTO_SCREEN, paper)
    for x in range(20, 600, 40):
        for y in range(20, 800, 40):
            screen.paste(ink, (x, y, x + 10, y + 10))
    return screen


class BitmapsWallpaperTest(unittest.TestCase):
    def setUp(self):
        self.folder = Path(tempfile.mkdtemp())
        for line in (ROOT / "pieces").read_text().splitlines():
            paper = BLACK if line.startswith("screen-") else WHITE
            screen_with_squares(paper, WHITE - paper).save(self.folder / f"{line.split()[0]}.png")

    def test_it_is_an_area_of_four_by_four_alto_screens(self):
        self.assertEqual(compose(self.folder).size, (4 * 606, 4 * 808))

    def test_the_photographs_are_at_the_top_in_their_own_dots(self):
        self.assertEqual(compose(self.folder).crop((0, 0, 606, 608)).convert("L").tobytes(),
                         screen_with_squares(WHITE, BLACK).crop((0, 0, 606, 608)).tobytes())

    def test_a_missing_piece_stops_it(self):
        (self.folder / "griffin-cat.png").unlink()
        with self.assertRaises(FileNotFoundError):
            compose(self.folder)

    def test_the_dots_under_the_menu_come_from_a_screen_without_it(self):
        finished, menu_hidden = Image.new("L", ALTO_SCREEN, WHITE), Image.new("L", ALTO_SCREEN, BLACK)
        picture = uncovered(finished, menu_hidden)
        self.assertEqual([picture.getpixel(dot) for dot in ((98, 28), (451, 49), (97, 28), (98, 50))],
                         [BLACK, BLACK, WHITE, WHITE])


unittest.main()
