import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from chip_picture import PATTERNS, black_and_white, colored, layers_of, upright


class ChipPictureTest(unittest.TestCase):
    def test_a_box_becomes_a_rectangle_on_its_layer(self):
        self.assertEqual(layers_of("DS 1 1 1; L NM; B L 4 W 2 C 10,20; DF; C 1; End"),
                         {"NM": [[(8, 19), (12, 19), (12, 21), (8, 21)]]})

    def test_a_definition_scales_its_boxes(self):
        [box] = layers_of("DS 1 200 100; L NP; B L 4 W 2 C 0,0; DF; C 1; End")["NP"]
        self.assertEqual(box, [(-4, -2), (4, -2), (4, 2), (-4, 2)])

    def test_a_box_turned_a_quarter_swaps_its_sides(self):
        [box] = layers_of("DS 1 1 1; L ND; B L 4 W 2 C 0,0 D 0 1; DF; C 1; End")["ND"]
        self.assertEqual(sorted(box), [(-1, -2), (-1, 2), (1, -2), (1, 2)])

    def test_a_slanted_box_keeps_its_length(self):
        [box] = layers_of("DS 1 1 1; L NM; B L 40 W 16 C 18,-30 D 1 -1; DF; C 1; End")["NM"]
        (x0, y0), (x1, y1) = box[:2]
        self.assertAlmostEqual(x1 - x0, 40 / 2 ** 0.5)
        self.assertAlmostEqual(y1 - y0, -40 / 2 ** 0.5)

    def test_a_call_mirrors_turns_and_moves_in_its_order(self):
        [box] = layers_of("DS 1 1 1; L NM; B L 2 W 2 C 5,0; DF; DS 2 1 1; C 1 M X R 0,1 T 100,0; DF; C 2; End")["NM"]
        self.assertEqual(sorted(box), [(99, -6), (99, -4), (101, -6), (101, -4)])

    def test_upright_turns_the_chip_a_quarter_to_the_left(self):
        self.assertEqual(upright({"NM": [[(1, 2)]]}), {"NM": [[(-2, 1)]]})

    def test_black_and_white_fills_a_layer_with_the_pattern_of_icarus(self):
        picture = black_and_white({"NC": [[(0, 0), (8, 0), (8, 8), (0, 8)]]}, 9)
        self.assertEqual(picture.mode, "1")
        self.assertEqual([picture.getpixel((x, 1)) == 0 for x in range(4)],
                         [dot == "#" for dot in PATTERNS["NC"][1]])

    def test_colored_leaves_empty_silicon_white(self):
        picture = colored({"NM": [[(0, 0), (1, 0), (1, 1), (0, 1)], [(9, 9), (10, 9), (10, 10), (9, 10)]]}, 21)
        self.assertEqual(picture.getpixel((10, 10)), (255, 255, 255))


if __name__ == "__main__":
    unittest.main()
