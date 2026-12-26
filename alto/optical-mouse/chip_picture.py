import re
import sys

from PIL import Image, ImageChops, ImageDraw

PATTERNS = {
    "NI": ("....", "....", "....", "...#"),
    "ND": ("...#", ".#..", "...#", ".#.."),
    "NP": ("..#.", "...#", "#...", ".#.."),
    "NC": (".###", "###.", "#.##", "#..#"),
    "NM": ("#...", "....", "....", "..#."),
    "NB": ("#...", "....", "..#.", ".#.."),
    "NG": ("..#.", "....", "..#.", ".#.#"),
}
COLORS = {
    "NI": (250, 240, 120),
    "ND": (80, 180, 80),
    "NP": (220, 60, 60),
    "NM": (80, 110, 230),
    "NC": (0, 0, 0),
    "NB": (120, 80, 40),
    "NG": (120, 120, 120),
}
TRANSLUCENT = 150
OPAQUE = 255
STILL = (1, 0, 0, 1, 0, 0)


def numbers(text):
    return [int(number) for number in re.findall(r"-?\d+", text)]


def followed_by(first, second):
    a, b, c, d, e, f = first
    p, q, r, s, t, u = second
    return (a * p + b * r, a * q + b * s,
            c * p + d * r, c * q + d * s,
            e * p + f * r + t, e * q + f * s + u)


def moved(point, transform):
    x, y = point
    a, b, c, d, e, f = transform
    return (x * a + y * c + e, x * b + y * d + f)


def turned_towards(x, y):
    length = (x * x + y * y) ** 0.5
    return (x / length, y / length, -y / length, x / length, 0, 0)


def box(command, scale):
    length, width, x, y, *direction = numbers(command)
    corners = [(-length / 2, -width / 2), (length / 2, -width / 2),
               (length / 2, width / 2), (-length / 2, width / 2)]
    placed = followed_by(turned_towards(*(direction or (1, 0))), (1, 0, 0, 1, x, y))
    return [tuple(scale * value for value in moved(corner, placed)) for corner in corners]


def call_transform(steps, scale):
    transform = STILL
    for kind, arguments in re.findall(r"(T|R|M\s*X|M\s*Y)([-\d\s,]*)", steps):
        if kind == "T":
            x, y = numbers(arguments)
            step = (1, 0, 0, 1, x * scale, y * scale)
        elif kind == "R":
            step = turned_towards(*numbers(arguments))
        else:
            step = (-1, 0, 0, 1, 0, 0) if "X" in kind else (1, 0, 0, -1, 0, 0)
        transform = followed_by(transform, step)
    return transform


def symbols_of(cif):
    top = []
    symbols = {None: top}
    current, scale, layer = top, 1, None
    for command in re.sub(r"\([^()]*\)", "", cif).split(";"):
        command = command.strip()
        if command.startswith("DS"):
            name, up, down = (numbers(command) + [1, 1])[:3]
            current, scale = symbols.setdefault(name, []), up / down
        elif command.startswith("DF"):
            current, scale = top, 1
        elif command.startswith("L"):
            layer = command[1:].strip()
        elif command.startswith("B"):
            current.append((layer, box(command, scale)))
        elif command.startswith("C"):
            name, steps = re.match(r"C\s*(\d+)(.*)", command, re.S).groups()
            current.append((int(name), call_transform(steps, scale)))
    return symbols


def layers_of(cif):
    symbols = symbols_of(cif)
    layers = {}

    def place(symbol, transform):
        for name, shape in symbols[symbol]:
            if isinstance(name, int):
                place(name, followed_by(shape, transform))
            else:
                layers.setdefault(name, []).append([moved(corner, transform) for corner in shape])

    place(None, STILL)
    return layers


def upright(layers):
    return {name: [[(-y, x) for x, y in shape] for shape in shapes] for name, shapes in layers.items()}


def masks(layers, height):
    corners = [corner for shapes in layers.values() for shape in shapes for corner in shape]
    left, right = min(x for x, _ in corners), max(x for x, _ in corners)
    bottom, top = min(y for _, y in corners), max(y for _, y in corners)
    scale = (height - 1) / (top - bottom)
    size = (round((right - left) * scale) + 1, height)
    for name in PATTERNS:
        mask = Image.new("1", size, 0)
        pen = ImageDraw.Draw(mask)
        for shape in layers.get(name, []):
            pen.polygon([((x - left) * scale, (top - y) * scale) for x, y in shape], fill=1)
        yield name, mask


def pattern(name, size):
    image = Image.new("1", size, 0)
    dots = [(x, y) for y in range(size[1]) for x in range(size[0]) if PATTERNS[name][y % 4][x % 4] == "#"]
    ImageDraw.Draw(image).point(dots, fill=1)
    return image


def black_and_white(layers, height):
    ink = None
    for name, mask in masks(layers, height):
        ink = ink or Image.new("1", mask.size, 0)
        ink = ImageChops.logical_or(ink, ImageChops.logical_and(mask, pattern(name, mask.size)))
    return ImageChops.invert(ink)


def colored(layers, height):
    picture = None
    for name, mask in masks(layers, height):
        picture = picture or Image.new("RGB", mask.size, "white")
        strength = OPAQUE if name == "NC" else TRANSLUCENT
        picture.paste(COLORS[name], (0, 0), mask.convert("L").point(lambda dot: strength if dot else 0))
    return picture


def main(cif_file, picture_file, style, height):
    with open(cif_file, encoding="latin-1", newline="") as cif:
        layers = upright(layers_of(cif.read()))
    draw = {"bw": black_and_white, "color": colored}[style]
    draw(layers, int(height)).save(picture_file)


if __name__ == "__main__":
    main(*sys.argv[1:])
