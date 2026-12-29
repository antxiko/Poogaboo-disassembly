#!/usr/bin/env python3
"""La musica del menu y los nueve efectos: se ejecuta el motor de sonido del juego (la rutina "toca") a su ritmo, se apunta lo que escribe en el PSG y
se sintetiza. El ritmo esta medido: 50 veces por segundo en el menu (44 mientras se mueven las letras) y unas 31 jugando, porque al pintar se quitan las interrupciones y muchas se pierden.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

LISTA, MUSICA, CANALES = 0x8B89, 0x8C25, (0x9230, 0x9252, 0x9274)
EFECTOS = {"se_la_llevan": 0, "otra_pulga": 1, "coge_mosca": 2, "se_posa": 3, "rebota": 4, "salta": 5, "sin_usar": 6, "bonificacion": 7, "acierta": 8, "dispara": 9}
RITMO = {"musica": 50.0}
JUGANDO = 31.5


def graba(n, tope=50 * 400):
    """([escrituras de cada interrupcion], por cual vuelve a empezar o None)"""
    N, g = P.nombres(), P.en_la_portada()
    g.z.iff = 0
    g.llama(N["calla"])
    if n == "musica":
        g.llama(N["pon_musica"], hl=g.w(MUSICA), de=g.w(MUSICA + 2), bc=g.w(MUSICA + 4))
    else:
        g.llama(N["pon_efecto"], hl=g.w(LISTA + 2 * EFECTOS[n]))
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        e = bytes(g.mem[0x9230:0x9296]) + bytes([g.mem[0x85DB]])
        if e in vistos:
            m, a = k - vistos[e], vistos[e]
            while a and out[a - 1] == out[a - 1 + m]:         # lo que suena ya se repetia antes que el estado entero
                a -= 1
            return out[:a + m], a
        vistos[e] = k
        g.llama(N["toca"])
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if not any(g.mem[c] & 1 for c in CANALES):
            return out, None
    raise RuntimeError("no acaba: " + n)


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)
    for n in ["musica"] + list(EFECTOS):
        cu, v = graba(n)
        hz = RITMO.get(n, JUGANDO)
        todo, fundido = desarrolla(cu, v, hz=hz, fundido=4.0)
        w = sintetiza(todo, hz=hz, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=hz)
        print("%-16s %6.2f s, vuelve a %s, maximo %d, %d bytes" % (n, len(cu) / hz, v, abs(w).max(), os.path.getsize(os.path.join(d, n + ".mp3"))), flush=True)


if __name__ == "__main__":
    main(sys.argv[1])
