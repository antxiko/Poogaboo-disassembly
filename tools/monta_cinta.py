#!/usr/bin/env python3
"""La cinta (un TSX), en las dos direcciones.

  prepara   de la cinta a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              cargador.raw  el BIN, 0xD000-0xD400: busca la RAM y lee lo demas
              pantalla.raw  0x8000-0xAFFF: la pantalla de carga, dibujos y colores
              juego.raw     0x0100-0xCFFF: el juego, de los dos ultimos bloques
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "959052a59219c135155a184f2908a938b7b3168f51532bddb198c0d3a08b8026"
NOMBRE = b"\xD0" * 10 + b"poogab"
BIN = struct.pack("<HHH", 0xD000, 0xD400, 0xD000)
CORTE = 0x3F00


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in (12, 13, 28, 29, 30)}


def prepara():
    b = bloques()
    assert b[12] == NOMBRE and b[13][:6] == BIN and [len(b[n]) for n in (13, 28, 29, 30)] == [1031, 0x3000, CORTE, 0x9000]
    for n, d in (("cargador", b[13][6:]), ("pantalla", b[28]), ("juego", b[29] + b[30])):
        with open(os.path.join(W, n + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    p = lee(d, "juego.bin")
    datos = {12: NOMBRE, 13: BIN + lee(d, "cargador.bin"), 28: lee(W, "pantalla.raw"), 29: p[:CORTE], 30: p[CORTE:]}
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
