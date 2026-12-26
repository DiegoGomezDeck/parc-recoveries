import sys
from pathlib import Path

from PIL import Image

from wallpaper import SCREEN_HEIGHT, SCREEN_WIDTH

GAMES_PER_ROW = 5


def screen(path):
    picture = Image.open(path).convert("1")
    if picture.size != (SCREEN_WIDTH, SCREEN_HEIGHT):
        sys.exit(f"{path} is {picture.width} x {picture.height}, not one Alto screen of {SCREEN_WIDTH} x {SCREEN_HEIGHT}")
    return picture


def compose(names, folder):
    page = Image.new("1", (GAMES_PER_ROW * SCREEN_WIDTH, len(names) // GAMES_PER_ROW * SCREEN_HEIGHT))
    for index, name in enumerate(names):
        row, column = divmod(index, GAMES_PER_ROW)
        page.paste(screen(Path(folder) / f"{name}.png"), (column * SCREEN_WIDTH, row * SCREEN_HEIGHT))
    return page


if __name__ == "__main__":
    games, folder, picture = sys.argv[1:]
    compose([line.split()[0] for line in Path(games).read_text().splitlines()], folder).save(picture)
