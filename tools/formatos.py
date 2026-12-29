#!/usr/bin/env python3
"""Los hoyos, las figuras y los dibujos de los menus, leidos de los datos de la cinta (work/juego.raw) igual que los lee el codigo."""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as _f:
    B = bytes(0x100) + _f.read()                              # la memoria del juego
HOYOS, BLOQUES, CARACTERES, TIPOS = 0x4475, 0x4223, 0x2D43, 0x5BD7


def w(a):
    return B[a] | B[a + 1] << 8


def _s8(v):
    return v - 256 if v & 0x80 else v


def hoyo(k):
    """Lo que dice la cabecera del hoyo k, de 0 a 8. Los sitios, en puntos (X, Y)"""
    h = w(HOYOS + 2 * k)
    n, z = B[h + 0x19], h + 0x1A
    return {"mapa": w(h), "sale": (w(h + 2), w(h + 4)), "libelula": [(w(h + 6 + 4 * i), w(h + 8 + 4 * i)) for i in range(4)],
            "tiempo": (B[h + 0x17], B[h + 0x16]), "alto": B[h + 0x18], "zonas": [tuple(w(z + 8 * i + 2 * j) for j in range(4)) for i in range(n)], "dir": h}


def bloque(b):
    """32 lineas de 4 bytes: cuatro caracteres de 16 por 16 puntos"""
    out = []
    for y in range(32):
        r = b""
        for x in (0, 1):
            d = CARACTERES + 32 * B[BLOQUES + 4 * b + 2 * (y >> 4) + x] + 2 * (y & 15)
            r += B[d:d + 2]
        out.append(r)
    return out


def mapa(k):
    """Todo el hoyo: 32 lineas por fila, de 64 bytes (512 puntos)"""
    h, out = hoyo(k), []
    for f in range(h["alto"]):
        q = [bloque(B[h["mapa"] + 16 * f + c]) for c in range(16)]
        out += [b"".join(x[y] for x in q) for y in range(32)]
    return out


def _simple(m, d, rev, g, y0, x0):
    an, al = m[d] & 0x3F, m[d + 1] & 0x7F
    p = d + (4 if m[d] & 0x40 else 2)
    for y in range(al):
        for x in range(an):
            v = m[p + y * an + x]
            for k in range(4):
                tapa, tinta = v >> 7 - k & 1, v >> 3 - k & 1
                if tapa | tinta:
                    g[y0 + y, x0 + (4 * an - 1 - 4 * x - k if rev else 4 * x + k)] = tinta


def figura(z, m=B):
    """{(y, x): 1 si es tinta y 0 si tapa}"""
    g, rev, d = {}, z >> 15, z & 0x7FFF
    if not m[d] & 0x80:
        _simple(m, d, rev, g, 0, 0)
        return g
    q = m[d + 1] | m[d + 2] << 8
    for _ in range(m[d] & 0x3F):
        y, x, p = _s8(m[q]), _s8(m[q + 2] if rev else m[q + 1]), m[q + 3] | m[q + 4] << 8
        _simple(m, p & 0x7FFF, (p >> 15) ^ rev, g, y, x)
        q += 5
    return g


def posturas(t):
    ini = sorted({w(TIPOS + 8 * k + 6) for k in range(6)} | {0x5C66, 0x5CAC})
    a = w(TIPOS + 8 * t + 6)
    if t == 0:
        return [w(x) for x in range(a, 0x5C39, 2)]
    return [w(x) for x in range(a, min(x for x in ini if x > a), 2)]


def telaranias(k):
    """[(X, Y, ancho, alto)] de las telaranias que hay en el mapa: los caracteres cuya casilla de choque es 0x80, juntos"""
    h = hoyo(k)
    s = set()
    for f in range(2 * h["alto"]):
        for c in range(32):
            q = B[BLOQUES + 4 * B[h["mapa"] + 16 * (f >> 1) + (c >> 1)] + 2 * (f & 1) + (c & 1)]
            if q >= 0x39 and B[0x161C + q] & 0xF0:
                s.add((c, f))
    out = []
    while s:
        q, v = [min(s)], []
        s -= set(q)
        while q:
            c, f = q.pop()
            v.append((c, f))
            for x in [(c + i, f + j) for i in (-1, 0, 1) for j in (-1, 0, 1)]:
                if x in s:
                    s.discard(x)
                    q.append(x)
        x0, y0 = min(c for c, _f in v), min(f for _c, f in v)
        out.append((16 * x0, 16 * y0, 16 * (max(c for c, _f in v) - x0 + 1), 16 * (max(f for _c, f in v) - y0 + 1)))
    return sorted(out, key=lambda t: t[1])


def clave(p, f, c):
    """Las cuatro letras griegas (de 0, alfa, a 9, fi) de la pagina 7 u 8, la linea f (A es 0) y la columna c (1 es 0)"""
    t = lambda n: n % 26
    c3 = t(16 * (2 * f + 2 * c + 4 + 4 * p))
    return tuple(B[0x1871 + n] - 0x41 for n in (t(16 * f + 32 * c + 8 * p), t(16 * f + 16 + c + 8 + p), c3, t(f + 2 * c + c3 + 3)))


def letra(n, an=2, al=8, base=0x683B):
    """{(y, x): tinta} de una letra; las griegas, an=4, al=16 y base=0x68DB, desde la 10"""
    g, d = {}, base + n * an * al
    for y in range(al):
        for x in range(an):
            v = B[d + an * y + x]
            for i in range(4):
                if (v >> 7 - i | v >> 3 - i) & 1:
                    g[y, 4 * x + i] = v >> 3 - i & 1
    return g


def griega(n):
    return letra(n + 10, 4, 16, 0x68DB)
