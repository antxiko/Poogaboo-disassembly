#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py): los nueve hoyos, las figuras, los colores que no salen y la
tarjeta de la clave. Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
from vdp import PALETA  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
C = [tuple(c) for c in PALETA]
FONDO = (70, 90, 120)


def de_vram(v):
    """La pantalla de carga: seis mil puntos por caracteres y seis mil colores"""
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for a in range(6144):
        c, b = v[6144 + a], v[a]
        for i in range(8):
            px[(a >> 3 & 31) * 8 + i, (a >> 8) * 8 + (a & 7)] = C[(c >> 4 if b >> 7 - i & 1 else c & 15) or 1]
    return im


def hoyo(k, color=0xA0):
    L = F.mapa(k)
    im = Image.frombytes("1", (512, len(L)), b"".join(L)).convert("P")
    im.putpalette(list(C[1]) + [0] * 762 + list(C[color >> 4]))
    return im.convert("RGB")


def con_marcas(k, z):
    im = hoyo(k)
    im = im.resize((512 * z, im.height * z), 0)
    d = ImageDraw.Draw(im)
    for x, y, an, al in F.telaranias(k):
        d.rectangle((z * x, z * y, z * (x + an) - 1, z * (y + al) - 1), outline=(255, 70, 70), width=2 * z)
    x, _y = F.hoyo(k)["sale"]
    d.rectangle((z * (x - 28), 0, z * (x + 44), z * 30), outline=(90, 255, 90), width=2 * z)
    return im


def tira(fs, s=4, tinta=1, papel=15, fondo=FONDO):
    """Varias figuras en fila. En el juego la tinta es negra y lo que tapa, del color del hoyo"""
    fs = [g for g in fs if g]
    w = sum(max(x for _y, x in g) - min(x for _y, x in g) + 9 for g in fs)
    h = max(max(y for y, _x in g) - min(y for y, _x in g) + 1 for g in fs) + 8
    im, x0 = Image.new("RGB", (w, h), fondo), 4
    for g in fs:
        mx, my = min(x for _y, x in g), min(y for y, _x in g)
        for (y, x), v in g.items():
            im.putpixel((x0 + x - mx, y - my + 4), C[tinta] if v else C[papel])
        x0 += max(x for _y, x in g) - mx + 9
    return im.resize((w * s, h * s), 0)


def rotulo(im, t, x, y, s=2, color=C[15]):
    for i, c in enumerate(t):
        n = int(c) if c.isdigit() else ord(c) - 55
        for (a, b), v in F.letra(n).items():
            if v:
                im.paste(color, (x + s * (8 * i + b), y + s * a, x + s * (8 * i + b) + s, y + s * a + s))


def tarjeta(p):
    """Las 234 claves de esa pagina: las lineas de la A a la Z y las columnas de la 1 a la 9"""
    im = Image.new("RGB", (34 + 9 * 78, 30 + 26 * 24), (20, 20, 40))
    for c in range(9):
        rotulo(im, str(c + 1), 34 + 78 * c + 30, 7, color=C[10])
    for f in range(26):
        y = 28 + 24 * f
        if f & 1:
            im.paste((38, 38, 70), (0, y - 3, im.width, y + 21))
        rotulo(im, chr(65 + f), 8, y + 1, color=C[10])
        for c in range(9):
            for k, n in enumerate(F.clave(p, f, c)):
                for (a, b), v in F.griega(n).items():
                    if v:
                        im.putpixel((34 + 78 * c + 6 + 17 * k + b, y + a), C[15])
    return im


def colores():
    """La entrada de los nueve hoyos, con el color que tiene apuntado cada uno"""
    im = Image.new("RGB", (3 * 264, 3 * 124), (0, 0, 0))
    for k in range(9):
        q = hoyo(k, F.B[0x0B3F + k]).crop((0, 0, 512, 230)).resize((256, 115), Image.LANCZOS)
        im.paste(q, (4 + 264 * (k % 3), 4 + 124 * (k // 3)))
    return im


FIGURAS = {"fig_pulga": (0x5CAC, 0x5DE4, 0x6056, 0x5E40, 0x5D08, 0x5F68, 0x60C6, 0x5EB0, 0x5F0C, 0x6134), "fig_mosca": (0x61A4, 0x61B5), "fig_pterodactilo": (0x6355, 0x640B, 0x64D3, 0x65BF, 0x66AB), "fig_disparo": (0x61C6, 0x61E3, 0x6200),
           "fig_arania": (0x6232, 0x62C0), "fig_titulo": (0x700A, 0x718C, 0x718C, 0x7066, 0x70C2, 0x7130, 0x718C, 0x718C), "fig_sobran": (0x5D64, 0x5FE8, 0x6773)}


def main(d):
    os.makedirs(d, exist_ok=True)

    def sale(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-22s %d x %d" % (n, im.width, im.height), flush=True)
    with open(os.path.join(RAIZ, "work", "pantalla.raw"), "rb") as f:
        sale("pantalla_carga", de_vram(f.read()).resize((512, 384), 0))
    for n, q in FIGURAS.items():
        sale(n, tira([F.figura(x) for x in q]))
    sale("griegas", tira([F.griega(n) for n in range(10)], s=3))
    for p in (7, 8):
        sale("tarjeta_%d" % p, tarjeta(p))
    sale("colores", colores())
    for k in range(9):
        sale("mapa_%d" % (k + 1), con_marcas(k, 2))
        sale("mapa_%d_peq" % (k + 1), con_marcas(k, 1))


if __name__ == "__main__":
    main(sys.argv[1])
