"""
preview_dualbg.py -- composite each transparent figure PNG against the target light + dark page
backgrounds, side by side, so dual-mode legibility can be eyeballed (SEMIOTICS §11).

Light = near-white preprint page; Dark = the rohan-vinaik.github.io terminal (#0a0a0a).
Run after every meaningful figure change; a figure is not done until both modes read.
"""
import os, sys
from PIL import Image
import style as S

HERE = os.path.dirname(os.path.abspath(__file__))
PAD = 80

def side_by_side(src, out):
    im = Image.open(src).convert("RGBA")
    W, H = im.size
    light = Image.new("RGBA", (W + 2*PAD, H + 2*PAD), S.LIGHT_BG + (255,))
    dark  = Image.new("RGBA", (W + 2*PAD, H + 2*PAD), S.DARK_BG + (255,))
    light.alpha_composite(im, (PAD, PAD))
    dark.alpha_composite(im, (PAD, PAD))
    div = 4
    canvas = Image.new("RGBA", (light.width + dark.width + div, light.height), (128, 128, 128, 255))
    canvas.alpha_composite(light, (0, 0))
    canvas.alpha_composite(dark, (light.width + div, 0))
    canvas.convert("RGB").save(out)
    print("wrote", out)

if __name__ == "__main__":
    figs = sys.argv[1:] or ["fig_proof_dynamics.png"]
    for f in figs:
        src = os.path.join(HERE, f)
        out = os.path.join(HERE, os.path.splitext(f)[0] + "_dualbg.png")
        side_by_side(src, out)
