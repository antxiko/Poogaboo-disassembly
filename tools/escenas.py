#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En las de jugar se escribe antes en la memoria en que hoyo y en que sitio esta la pulga.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402


class Camara:
    def __init__(self, g, borde=0):
        self.g, self.im, self.t, self.k, self.borde = g, [], [], 0, borde   # borde: puntos de borde que se ven alrededor

    def foto(self):
        i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
        if self.borde:
            i = np.pad(i, self.borde, constant_values=self.g.vr[7] & 15 or 1)
        if not self.im or (i != self.im[-1]).any():
            self.im.append(i.copy())
            self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def hasta(self, *pcs, tope=20000):
        """Hasta que el juego pase por una de esas direcciones."""
        for _ in range(tope):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            self.foto()
        raise RuntimeError("no llega a " + " ".join("%04X" % p for p in pcs))

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-26s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)



def monta(k, x, y, ptero=False, en_el_aire=False, vx=0, vy=0):
    """El hoyo k + 1, con la pulga en ese sitio y la ventana ya puesta en ella"""
    g, N = P.jugando(k), P.nombres()
    P.cuadros(g, 70)                                          # que acabe de pintar el marcador
    if not ptero:
        P.sin_ptero(g)
    P.pon_en(g, x, y)
    f = g.w(P.PULGA)
    if en_el_aire:
        P.pon2(g, f + P.RUTINA, N["pulga_en_el_aire"])
        g.mem[f + P.VX], g.mem[f + P.VY] = vx & 255, vy & 255
    P.pon2(g, 0x2032, max(0, min(x - 100, 304)))
    P.pon2(g, 0x2034, max(0, min(y - 90, g.w(0x2046))))
    return g


def juega(k, x, y, *pasos, antes=0, **mas):
    """pasos: (teclas, cuadros)"""
    def f(ruta):
        g = monta(k, x, y, **mas)
        P.cuadros(g, antes)
        g.vueltas(2)
        c = Camara(g)
        for t, n in pasos:
            g.pulsa(*t.split())
            c.cuadros(n)
        g.pulsa()
        c.guarda(ruta)
    return f


def portada(ruta):
    g = P.en_la_portada()
    P.cuadros(g, 20)
    c = Camara(g)
    c.cuadros(1150)
    c.guarda(ruta)


def menu(ruta):
    g = P.en_la_portada()
    P.cuadros(g, 700)
    c = None
    for k in range(3000):
        g.un_cuadro()
        if g.mem[0x205C] | g.mem[0x205D] << 8 == 0x589D and c is None:
            P.cuadros(g, 130)
            c = Camara(g)
            break
    for t, n in (("", 60),) + 5 * (("abajo", 12), ("", 60)):
        g.pulsa(*t.split())
        c.cuadros(n)
    c.guarda(ruta)


def clave(ruta):
    """Se contesta con las teclas"""
    g = P.en_la_clave()
    c = Camara(g)
    c.cuadros(50)
    buena = bytes(g.mem[P.BUENA:P.BUENA + 4])
    mira = [P.PUESTA + k for k in range(4)] + [0x0A8F + 0xB]        # las letras, y cual se cambia

    def toca(t):
        a = [g.mem[x] for x in mira]
        g.pulsa(t)
        while a == [g.mem[x] for x in mira]:
            c.cuadros(1)
        g.pulsa()
        c.cuadros(14)
    for k in range(4):
        while g.mem[P.PUESTA + k] != buena[k]:
            toca("arriba")
        if k < 3:
            toca("derecha")
    g.pulsa("espacio")
    c.cuadros(6)
    g.pulsa()
    c.cuadros(330)
    c.guarda(ruta)


def sale(ruta):
    """Sale por arriba, con cinco moscas: la bonificacion y el hoyo siguiente. El reloj se deja en 25 segundos, para que no tarde tanto"""
    g = monta(0, 236, 52, en_el_aire=True, vx=0, vy=-14)
    g.mem[P.MOSCAS] = 5
    g.mem[P.TIEMPO:P.TIEMPO + 5] = bytes([0, 0, 0x29, 2, 5])
    g.vueltas(1)
    c = Camara(g)
    c.cuadros(620)
    c.guarda(ruta)


def fin(ruta):
    """Se acaba el tiempo"""
    g = monta(0, 236, 440)
    g.mem[P.TIEMPO:P.TIEMPO + 5] = bytes([0, 0, 0x29, 0, 3])
    g.mem[P.PUNTOS:P.PUNTOS + 6] = bytes([0, 0, 0, 3, 4, 0])
    g.vueltas(1)
    c = Camara(g)
    c.cuadros(1000)
    c.guarda(ruta)


def con_ptero(x, y, dx, dy, *pasos, **mas):
    """El pterodactilo, despierto y a esa distancia de la pulga"""
    def f(ruta):
        g = monta(0, x, y, ptero=True, **mas)
        a = g.w(P.PTERO)
        P.pon_en(g, x + dx, y + dy, a)
        g.mem[a + 0x10] = 0
        g.vueltas(2)                                          # la primera imagen, ya en ese sitio
        c = Camara(g)
        for t, n in pasos:
            g.pulsa(*t.split())
            c.cuadros(n)
        c.guarda(ruta)
    return f


ESCENAS = {"portada": portada, "menu": menu, "clave": clave, "sale": sale, "fin": fin,
           "entra": juega(0, 240, 50, ("", 260)),
           "salto": juega(0, 236, 470, ("", 30), ("P", 90), ("", 110), ("O", 90), ("", 110), ("Q", 90), ("", 130), antes=100),
           "arania": juega(0, 120, 380, ("", 260), en_el_aire=True, vx=-6, vy=0),
           "pterodactilo": con_ptero(236, 470, 70, -30, ("", 330)),
           "dispara": con_ptero(210, 350, 80, -84, ("", 6), ("espacio", 12), ("", 90), en_el_aire=True, vx=8, vy=-9)}


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        ESCENAS[n](os.path.join(d, n + ".gif"))


if __name__ == "__main__":
    main(*sys.argv[1:])
