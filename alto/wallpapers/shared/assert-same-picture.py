import sys
from PIL import Image, ImageChops

expected, built = (Image.open(path).convert("1") for path in sys.argv[1:3])
if expected.size != built.size or ImageChops.logical_xor(expected, built).getbbox():
    sys.exit(f"FAILED: {sys.argv[2]} is not the picture {sys.argv[1]}")
print(f"ok: {sys.argv[1].split('/')[-1]} is built again, dot by dot")
