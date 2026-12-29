"""El juego en el emulador: la portada, la clave, el menu y una partida en el hoyo que se quiera."""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from maquina import Maquina, VUELTA  # noqa: E402

MARCAS, CHOQUE, RUTINA, Y, X, VX, VY, POSTURA, TIPO = 0, 1, 2, 4, 6, 8, 9, 0xA, 0xB
FICHAS, TAM = 0x8E75, 0x12
PUESTA, BUENA, COMO_VA, HOYO, FUERZA, MOSCAS, PULGAS = 0x0A9B, 0x0AA0, 0x8623, 0x8E35, 0x8E53, 0x5833, 0x5823
PULGA, PTERO, NUMERO, TIEMPO, PUNTOS, ACERTADA = 0x8E4E, 0x8E50, 0x587B, 0x5885, 0x587E, 0x8E33
JUEGA, CARTEL, FIN, PIDE = 0x0633, 0x05BD, 0x07F3, 0x0500
BASE = {}


def nombres():
    """{nombre: direccion} de las rutinas de src/juego.mano"""
    with open(os.path.join(os.path.dirname(AQUI), "src", "juego.mano"), encoding="utf-8") as f:
        return {p[2]: int(p[1], 16) for p in (x.rstrip("\n").split(" ", 3) for x in f) if p[0] == "L"}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def pon2(g, a, v):
    g.mem[a], g.mem[a + 1] = v & 255, v >> 8 & 255


def _base(n, f):
    if n not in BASE:
        g = f()
        g.pulsa()
        BASE[n] = g.guarda()
        BASE["g"] = g
    g = BASE["g"].vuelve(BASE[n])
    g.pulsa()
    return g


def en_la_portada():
    """Recien cargado, con los nombres en pantalla. Solo hay una maquina a la vez."""
    def f():
        g = Maquina()
        g.carga()
        g.hasta_pc(nombres()["portada"])
        return g
    return _base("portada", f)


def en_la_clave():
    """La pregunta, ya inventada, y el cartel pintado"""
    def f():
        g = en_la_portada()
        cuadros(g, 700)
        g.pulsa("espacio")
        g.hasta_pc(0x0B12)
        g.pulsa()
        cuadros(g, 250)
        return g
    return _base("clave", f)


def acierta(g):
    g.mem[PUESTA:PUESTA + 4] = bytes(g.mem[BUENA:BUENA + 4])
    g.pulsa("espacio")
    g.hasta_pc(0x0560)
    g.pulsa()


def preparado():
    """Primera partida: a punto de salir el cartel de PREPARADO"""
    def f():
        g = en_la_clave()
        acierta(g)
        g.hasta_pc(CARTEL)
        return g
    return _base("preparado", f)


def jugando(k=0, dos=False):
    """El hoyo k (0 a 8), recien empezado: la pulga entra por arriba"""
    def f():
        g = preparado()
        if k:
            g.mem[HOYO] = k
            g.mem[NUMERO + 1] = k + 1
            g.mem[0x2A5E] = g.mem[0x0B3F + k]
            g.llama(nombres()["prepara_el_hoyo"]) if 0 else None
            g.z.pc = 0x05B2
            g.hasta_pc(CARTEL)
        g.hasta_pc(JUEGA)
        return g
    return _base("hoyo_%d" % k, f)


def pon_en(g, x, y, ficha=None):
    f = ficha or g.w(PULGA)
    pon2(g, f + X, x)
    pon2(g, f + Y, y)


def sin_ptero(g):
    """Fuera el pterodactilo"""
    g.mem[g.w(PTERO)] = 0
