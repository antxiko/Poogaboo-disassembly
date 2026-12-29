#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/<modulo>.mano) y los nombres de las variables (src/variables.txt).

Lo escrito a mano manda. Lo demas se comenta solo: la llamada, con lo que hace la rutina; el acceso a una variable, con su nombre; lo que va
con IX o IY, con el campo de la ficha; los puertos y la BIOS; y los operandos
que el propio juego cambia sobre la marcha. Lo que en otro modulo es la misma instruccion en el mismo sitio hereda su comentario.
Uso: anota.py              escribe las notas
     anota.py --faltan     ademas cuenta las que quedan sin comentar
     anota.py MOD A-B      ensenia lo que falta en ese tramo
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402
from contexto import Contexto, generico  # noqa: E402
import valores  # noqa: E402
from valores import Valores  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"cargador": 0xD000, "juego": 0x0100}
COPIA = {}
PARTES = ("juego",)
FICHA = {"juego": {0: "marcas", 1: "contra que ha chocado", 2: "lo que hace", 3: "lo que hace, byte alto", 4: "Y", 5: "Y, byte alto", 6: "X", 7: "X, byte alto", 8: "velocidad en X", 9: "velocidad en Y", 0xA: "postura", 0xB: "tipo", 0xC: "animacion",
                   0xD: "animacion, byte alto", 0xE: "por donde va la animacion", 0xF: "rumbo", 0x10: "cuenta atras", 0x11: "cuenta hasta cambiar de giro"}}
CANAL = {0: "marcas del canal", 1: "que canal es", 2: "la partitura", 3: "la partitura, byte alto", 4: "su pila", 5: "su pila, byte alto", 6: "lo que queda de la nota", 7: "lo que queda, byte alto", 8: "periodo", 9: "periodo, byte alto", 0xA: "volumen de las notas",
         0xB: "volumen", 0xC: "curva del tono", 0xD: "curva del tono, byte alto", 0xE: "por donde va la del tono", 0xF: "lo que falta para mover el tono", 0x10: "cada cuanto se mueve el tono", 0x11: "curva del volumen", 0x12: "curva del volumen, byte alto",
         0x13: "por donde va la del volumen", 0x14: "lo que falta para mover el volumen", 0x15: "cada cuanto se mueve el volumen"}
PILA = {0: "donde empieza el bucle", 1: "donde empieza, byte alto", 2: "las veces que quedan"}
CONTROL = {0: "marcas del control", 1: "cuantos cuelgan de el", 2: "la rutina que lo pinta", 3: "la rutina, byte alto"}
FILA = dict(CONTROL | {4: "X del primero", 5: "Y del primero", 6: "de uno a otro, de lado", 7: "de uno a otro, a lo alto", 8: "cuantos por linea", 9: "cuantas lineas", 0xA: "su dibujo", 0xB: "su dibujo, byte alto", 0xC: "cuantos hay", 0xD: "cuantos estan pintados"})
DIBUJO = dict(CONTROL | {4: "X del dibujo", 5: "Y del dibujo", 6: "el dibujo", 7: "el dibujo, byte alto"})
TEXTO = dict(CONTROL | {4: "su ventana", 5: "su ventana, byte alto", 6: "el texto", 7: "el texto, byte alto", 8: "su columna", 9: "su linea", 0xA: "su color"})
OPCIONES = dict(CONTROL | {4: "su ventana", 5: "su ventana, byte alto", 6: "el color de la elegida", 8: "cuantas opciones", 9: "la elegida", 0xA: "columna de una opcion", 0xB: "linea de una opcion", 0xC: "su texto", 0xD: "su texto, byte alto"})
VENTANA = {0: "X de la ventana", 1: "Y de la ventana", 2: "su ancho", 3: "su alto", 4: "columna del cursor", 5: "linea del cursor", 6: "su color", 7: "el color del fondo", 8: "marcas de la ventana", 9: "el dibujo del fondo", 0xA: "el dibujo del fondo, byte alto"}
CASILLA = {0: "su ventana", 1: "su ventana, byte alto", 2: "donde se escribe", 3: "donde se escribe, byte alto", 4: "columna de la casilla", 5: "linea de la casilla", 6: "cuantas letras", 7: "la ultima letra que vale", 8: "la primera letra que vale", 9: "los segundos que hay", 0xA: "los segundos, byte alto", 0xB: "que letra se cambia"}
LETRAS = {0: "el juego de letras", 1: "el juego, byte alto", 2: "lo que ocupa cada una", 3: "lo que ocupa, byte alto", 4: "su ancho", 5: "su alto", 6: "su cursor"}
HOYO = {0: "su mapa", 1: "su mapa, byte alto", 2: "X de la entrada", 3: "X de la entrada, byte alto", 4: "Y de la entrada", 5: "Y de la entrada, byte alto", 0x16: "el tiempo: segundos", 0x17: "el tiempo: minutos", 0x18: "el alto, en filas", 0x19: "cuantas telaranias"}
ZONA = {0: "X de la telarania", 1: "X, byte alto", 2: "Y de la telarania", 3: "Y, byte alto", 4: "X de su arania", 5: "X de su arania, byte alto", 6: "Y de su arania", 7: "Y de su arania, byte alto", 0x19: "cuantas telaranias tiene el hoyo"}
PIEZA = {0: "Y de la pieza", 1: "X de la pieza", 2: "X de la pieza, del reves", 3: "su dibujo", 4: "su dibujo, byte alto"}
# rutina: (registro, campos) donde IX o IY no es una ficha
OTROS = {n: ("ix", CANAL) for n in ("pon_musica", "pon_efecto", "calla", "toca", "lleva_canal", "lee_la_partitura", "manda_al_chip", "mueve_volumen", "mueve_tono", "lee_partitura", "salta_a_la_orden", "orden_nota", "orden_silencio", "orden_fin", "orden_volumen", "orden_ruido", "orden_sin_ruido", "orden_tono_del_ruido",
                                       "orden_curva_del_tono", "orden_curva_del_volumen", "lee_curva", "orden_salta", "calla_canal", "prepara_canal", "bit_del_canal")}
OTROS.update({n: ("ix", CONTROL) for n in ("pinta_un_control", "que_se_pinten")})
OTROS.update({n: ("iy", FILA) for n in ("partida_nueva", "suma_una_tanda", "suma_puntos", "uno_mas", "uno_menos", "pon_cuantos", "cambia_cuantos", "suelto_pon_cuantos")})
OTROS.update({n: ("ix", OPCIONES) for n in ("control_opciones", "mueve_por_el_menu", "menu_principal", "marca_el_mando", "marca_los_jugadores", "pinta_el_menu")})
OTROS.update({n: ("iy", VENTANA) for n in ("pinta_ventana", "borra_ventana", "escribe", "letra_u_orden", "columna_siguiente", "linea_siguiente", "pinta_letra", "control_texto", "pinta_la_casilla", "pinta_la_clasificacion")})
OTROS.update({n: ("ix", CASILLA) for n in ("empieza_a_escribir", "pinta_la_casilla", "escribe_en_la_casilla", "letra_del_cursor", "pide_el_nombre")})
OTROS.update({"control_fila": ("ix", FILA), "pinta_o_borra_uno": ("ix", FILA), "control_dibujo": ("ix", DIBUJO), "control_texto": ("ix", TEXTO), "elige_las_letras": ("ix", LETRAS), "cifras_a_cero": ("iy", TEXTO), "suma_a_las_cifras": ("iy", TEXTO), "pon_el_tiempo": ("iy", TEXTO), "diez_segundos_mas": ("iy", TEXTO), "baja_el_tiempo": ("iy", TEXTO),
              "marcador_del_hoyo": ("ix", HOYO), "guarda_donde_sale": ("ix", HOYO), "datos_del_hoyo": ("ix", HOYO), "saca_a_la_arania": ("ix", ZONA), "pinta_por_piezas": ("iy", PIEZA), "pinta_las_piezas": ("iy", PIEZA), "orden_empieza_bucle": ("iy", PILA), "orden_repite": ("iy", PILA), "letra_de_la_clave": ("iy", {0: "una letra de la respuesta"}),
              "redefine_las_teclas": ("ix", {0: "la tecla", 0x10: "el nombre de la tecla", 0x11: "el nombre, byte alto"}), "mira_la_ventana": ("iy", {0: "marcas de la ventana"}), "ventana_a_lo_ancho": ("iy", {0: "marcas de la ventana"}), "ventana_a_lo_alto": ("iy", {0: "marcas de la ventana"}), "lee_el_teclado": ("ix", {0: "una fila del teclado"}),
              "pinta_las_losetas": ("ix", {0: "un caracter", 1: "el caracter, byte alto"}), "pinta_una_linea": ("ix", {0: "un caracter", 1: "el caracter, byte alto"}), "losetas_a_la_vista": ("ix", {0: "la loseta"})})
TAMBIEN = {"control_texto": ("iy", VENTANA), "control_opciones": ("iy", VENTANA), "losetas_a_la_vista": ("iy", {0: "un caracter", 1: "el caracter, byte alto"}), "pinta_la_casilla": ("iy", VENTANA), "marcador_del_hoyo": ("iy", FILA), "saca_a_la_arania": ("iy", FICHA["juego"])}


def saltados(m):
    """[(desde, hasta, registro, campos)] de los nombres de src/<m>.mano"""
    with open(os.path.join(S, m + ".mano"), encoding="utf-8") as f:
        L = sorted((int(p[1], 16), p[2]) for p in (x.split(" ", 3) for x in f if x[:2] == "L "))
    out = []
    for (a, n), (b, _n) in zip(L, L[1:] + [(0xFFFF, "")]):
        out += [(a, b) + q[n] for q in (OTROS, TAMBIEN) if n in q]
    return out


SALTADOS = {m: saltados(m) for m in PARTES}
BITS = {"juego": {0: {7: "en uso", 6: "no se ve en la ventana", 5: "sin pintar", 3: "en el suelo", 2: "se la ha llevado algo", 1: "animada", 0: "sin usar"}}}
BITS_CANAL = {0: "sonando", 1: "con curva de tono", 2: "con curva de volumen", 3: "tono nuevo", 4: "volumen nuevo"}
BIOS = {0x0C: "RDSLT: lee un byte de otra ranura", 0x14: "WRSLT: escribe un byte en otra ranura", 0x1C: "CALSLT: llama a otra ranura", 0x41: "DISSCR: apaga la pantalla", 0x44: "ENASCR: enciende la pantalla",
        0x5C: "LDIRVM: de la memoria a la VRAM", 0x5F: "CHGMOD: cambia de pantalla", 0x62: "CHGCLR: cambia los colores", 0xD5: "GTSTCK: la palanca", 0xD8: "GTTRIG: el disparo",
        0xE1: "TAPION: arranca la cinta y busca la cabecera", 0xE4: "TAPIN: lee un byte de la cinta"}
PUERTO = {0x98: "a la VRAM", 0x99: "al VDP", 0xA0: "elige el registro del PSG", 0xA1: "su valor", 0xA8: "las ranuras de las cuatro paginas", 0xFE: "que RAM se ve en 0x8000"}


def corta(t):
    t = re.split(r"[.:;(]", t)[0].strip()
    return t[0].lower() + t[1:] if t[1:2].islower() else t


class Modulo:
    def __init__(self, m):
        self.m, self.org = m, ORG[m]
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t, self.ins = Tracer(self.raw, self.org), []
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                self.ins.append(a)
                a += self.t.ilen(a)
        self.k = {a: i for i, a in enumerate(self.ins)}
        self.ent = set(self.tr["entries"])

    def b(self, a, i=0):
        a += i - self.org
        return self.raw[a] if 0 <= a < len(self.raw) else 0

    def w(self, a, i=0):
        return self.b(a, i) | self.b(a, i + 1) << 8

    def tramo(self, a):
        """Las instrucciones seguidas desde a hasta la siguiente entrada o doce, como las ensenia work/v.py."""
        i, out = self.k[a], []
        while i < len(self.ins) and (not out or self.ins[i] not in self.ent and self.ins[i] == out[-1] + self.t.ilen(out[-1])):
            out.append(self.ins[i])
            i += 1
        return out


def lee(n):
    with open(os.path.join(S, n), encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln[0] in "C=":
            _c, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, t))
            for i, c in enumerate(t.split("|") if ln[0] == "=" else [t]):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        else:
            resto.append(ln)
    return resto, com


def propios(mod):
    """Direcciones que caen dentro de una instruccion y que el programa escribe: el operando que se cambia sobre la marcha."""
    d, dentro = {}, {}
    for a in mod.ins:
        for i in range(mod.t.ilen(a)):
            dentro[a + i] = a
    for a in mod.ins:
        op, op2 = mod.b(a), mod.b(a, 1)
        w = mod.w(a, 1) if op in (0x32, 0x22) else mod.w(a, 2) if op == 0xED and op2 in (0x43, 0x53, 0x63, 0x73) or op in (0xDD, 0xFD) and op2 == 0x22 else None
        if w in dentro:
            d.setdefault(w, dentro[w])
    return d


FLAG = {0: "si no", 1: "si si", 2: "si no llega", 3: "si pasa", 4: "", 5: "", 6: "si es positivo", 7: "si es negativo"}


def automatico(mod, rut, va, datos):
    out, prop = {}, propios(mod)
    suyo = {}
    for x, a in prop.items():
        suyo.setdefault(a, x)

    for i, a in enumerate(mod.ins):
        op, n, c = mod.b(a), mod.t.ilen(a), None
        op2 = mod.b(a, 1) if n > 1 else 0
        w = mod.w(a, 1) if n == 3 and op not in (0xDD, 0xFD) else (mod.w(a, 2) if n == 4 and (op == 0xED or op2 in (0x21, 0x22, 0x2A)) else None)
        if w is not None and w < 0x0103 and op in (0x01, 0x11, 0x21) and mod.m in PARTES:
            w = None                                          # es un numero, no una direccion
        seq = bytes(mod.raw[a - mod.org:a - mod.org + 8])
        if c:
            pass
        elif op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4):
            c = BIOS.get(w) if w < 0x200 and w in BIOS else rut.get(w)
            if c and (op & 0xC7) == 0xC2:
                c = "%s: %s" % (["no", "si", "no", "si"][op >> 3 & 3] if op < 0xE0 else "salta", c)
        elif op in (0x18, 0x20, 0x28, 0x30, 0x38):
            c = rut.get(a + 2 + (op2 ^ 0x80) - 0x80)
            if c and op != 0x18:
                c = "%s: %s" % ({0x20: "no", 0x28: "si", 0x30: "no", 0x38: "si"}[op], c)
        elif w is not None:
            guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x63, 0x73)) or op2 == 0x22 and op in (0xDD, 0xFD)
            if w in va:
                c = ("guarda " if guarda else "") + va[w]
            elif guarda and w in prop:
                c = "lo escribe dentro de la instruccion de 0x%04X" % prop[w]
            elif a in suyo:
                c = "el numero lo pone el programa sobre la marcha"
            elif w in datos and (op != 0x01):
                c = datos[w]
            elif w in rut and op != 0x01:
                c = "la rutina: " + rut[w]
        elif op in (0xDD, 0xFD) and op2 in (0x26, 0x2E):          # ld ixh, ld iyh: las vueltas que va a dar
            c = "%d lineas" % mod.b(a, 2)
        elif op in (0xDD, 0xFD) and op2 in (0x25, 0x2D):
            c = "una linea menos"
        elif op in (0xDD, 0xFD) and n >= 3:
            r, d = "ix" if op == 0xDD else "iy", mod.b(a, 2)
            d -= 256 * (d > 127)
            t = next((t for x, y, q, t in SALTADOS[mod.m] if x <= a < y and q == r and (n < 4 or op2 == 0xCB or op2 == 0x36)), FICHA[mod.m]) if mod.m in PARTES else {}
            c = t.get(d)
            if op2 == 0xCB and c:
                q = mod.b(a, 3)
                bit, que = q >> 3 & 7, q >> 6
                nom = BITS[mod.m].get(d, {}).get(bit) if t in FICHA.values() else BITS_CANAL.get(bit) if t is CANAL and d == 0 else None
                c = ({1: "%s?", 2: "quita la marca: %s", 3: "pone la marca: %s"}.get(que, "%s") % nom) if nom else {1: "mira el bit %d: %s", 2: "quita el bit %d: %s", 3: "pone el bit %d: %s"}.get(que, "%d %s") % (bit, c)
            elif c and op2 == 0x36:
                q = mod.b(a, 3)
                c = "%s, a cero" % c if q == 0 else "%s: %s" % (c, "0x%02X" % q if q > 9 else q)
            elif c and 0x70 <= op2 < 0x78:
                c = "guarda " + c
            elif c and op2 in (0x34, 0x35):
                c = "%s, uno %s" % (c, "mas" if op2 == 0x34 else "menos")
        elif op in (0xD3, 0xDB):
            c = PUERTO.get(op2)
        elif n == 2 and a in suyo:
            c = "el numero lo pone el programa sobre la marcha"
        # giros que se repiten por todo el juego
        elif seq[:5] == b"\x85\x6f\x8c\x95\x67":
            c = "HL + A"
            for q in range(1, 5):
                out[mod.ins[i + q]] = "HL + A"
        elif seq[:5] == b"\x83\x5f\x8a\x93\x57":
            c = "DE + A"
            for q in range(1, 5):
                out[mod.ins[i + q]] = "DE + A"
        elif seq[:2] in (b"\x78\xb1", b"\x7a\xb3", b"\x7c\xb5", b"\x7b\xb2"):
            c = out[mod.ins[i + 1]] = "a cero?"
        elif op == 0xD9:
            c = "los otros registros"
        elif op == 0x08:
            c = "los otros A y banderas"
        elif op == 0xC9:
            c = "vuelve"
        elif op == 0xF3:
            c = "sin interrupciones"
        elif op == 0xFB:
            c = "con interrupciones"
        elif op in (0xC5, 0xD5, 0xE5, 0xF5) or op in (0xDD, 0xFD) and op2 == 0xE5:
            c = "lo aparta"
        elif op in (0xC1, 0xD1, 0xE1, 0xF1) or op in (0xDD, 0xFD) and op2 == 0xE1:
            c = "lo recupera"
        elif op == 0xAF:
            c = "cero"
        elif op == 0xA7:
            c = "es cero?"
        elif op == 0xE3 and seq[1] == 0xE3 or op == 0xE3 and out.get(mod.ins[i - 1]) == "espera al VDP":
            c = "espera al VDP"
        elif op == 0x10:
            c = "y asi hasta acabar"
        elif seq[:2] == b"\xed\xb0":
            c = "lo copia"
        elif seq[:2] == b"\xdd\x23" or seq[:2] == b"\xfd\x23":
            c = "el siguiente"
        elif op == 0x23:
            c = "avanza en la tabla"
        elif op in (0x5E, 0x4E, 0x66) and mod.b(a, 1) == 0x23 and mod.b(a, 2) in (0x56, 0x46):
            c = "de la tabla, byte bajo"
        elif op in (0x56, 0x46) and mod.b(a, -1) == 0x23 and mod.b(a, -2) in (0x5E, 0x4E):
            c = "de la tabla, byte alto"
        elif seq[:2] in (b"\xdd\x09", b"\xdd\x19", b"\xfd\x09", b"\xfd\x19"):
            c = "la ficha siguiente"
        elif op in (0x0B, 0x1B) and seq[1:3] in (b"\x78\xb1", b"\x7a\xb3", b"\x7b\xb2"):
            c = "uno menos"
        elif (op & 0xC7) == 0xC0:
            c = "si no es, vuelve" if op == 0xC0 else "si es, vuelve" if op == 0xC8 else "si no llega, vuelve" if op == 0xD8 else "si pasa, vuelve"
        elif op == 0x37:
            c = "acarreo: asi avisa a quien llama"
        elif op == 0x3F:
            c = "al reves"
        elif op == 0xEB:
            c = "cambia DE por HL"
        elif op in (0x87, 0x0F, 0x07, 0x29) or op == 0xCB and op2 in (0x3C, 0x3D, 0x39, 0x3F, 0x23, 0x25):
            k, x, d = 1, a + n, bytes(mod.raw[a - mod.org:a - mod.org + n])
            while bytes(mod.raw[x - mod.org:x - mod.org + n]) == d:
                k, x = k + 1, x + n
            v = a
            while bytes(mod.raw[v - n - mod.org:v - mod.org]) == d and v - n in mod.k:
                k, v = k + 1, v - n
            c = "%s %d" % ("x" if op in (0x87, 0x29) or op2 in (0x23, 0x25) and op == 0xCB else "entre", 2 ** k)
            if op == 0x07:
                c = "los bits altos, abajo"
            if op == 0x0F and k == 2:
                c = "los bits bajos, arriba"
        elif op in (0x06, 0x0E, 0x16) and a not in suyo:
            x, p = a + n, 0
            while p < 60 and x in mod.k and op == 0x06:
                if mod.b(x) == 0x10 and x + 2 + mod.b(x, 1) - 256 >= a:
                    c = "%d vueltas" % op2
                    break
                p, x = p + 1, x + mod.t.ilen(x)
        elif op == 0xFE and op2 == 0xFF:
            c = "0xFF: se acaba la lista"
        elif op == 0x12:
            c = "lo escribe en DE"
        elif op == 0x77:
            c = "lo escribe en HL"
        elif op == 0x7E:
            c = "lo lee de HL"
        elif op == 0x1A:
            c = "lo lee de DE"
        elif op == 0x13:
            c = "avanza el destino"
        if c and a not in out:
            out[a] = c
    return out


def etiquetas(mod, lineas):
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n = set(con.values()), [], None, 0
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in mod.ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def rutinas(mod, L):
    r = {int(p[1], 16): (p[2], corta(p[3]) if len(p) > 3 else "") for p in (x.split(" ", 3) for x in L) if p[0] == "L"}
    out, base = {a: t or n for a, (n, t) in r.items()}, None
    for a in mod.ins:
        if a in r:
            base = r[a][0]
        elif a in mod.ent and base:
            out[a] = "sigue en " + base
    return out


def hereda(mod, otro, todo):
    """Comentarios de otro modulo para los tramos de ocho instrucciones o mas que son iguales, aunque esten en otra direccion."""
    def forma(m, a):
        op, n = m.b(a), m.t.ilen(a)
        return (op, n) if n == 3 and op not in (0xDD, 0xFD) else tuple(m.raw[a - m.org:a - m.org + n])
    A, B = [forma(otro, a) for a in otro.ins], [forma(mod, a) for a in mod.ins]
    idx, out = {}, {}
    for i in range(len(A) - 8):
        idx.setdefault(tuple(A[i:i + 8]), i)
    i = 0
    while i < len(B) - 8:
        j = idx.get(tuple(B[i:i + 8]))
        if j is None:
            i += 1
            continue
        while i < len(B) and j < len(A) and A[j] == B[i]:
            if otro.ins[j] in todo:
                out[mod.ins[i]] = todo[otro.ins[j]]
            i, j = i + 1, j + 1
    return out


def endereza(mod, todo, com):
    """Tras un bit que se pregunta, el salto con Z es el "no" y el salto con NZ es el "si"."""
    for i, a in enumerate(mod.ins[:-1]):
        op, op2 = mod.b(a), mod.b(a, 1)
        x = op2 if op == 0xCB else mod.b(a, 3) if op in (0xDD, 0xFD) and op2 == 0xCB else 0
        if x >> 6 != 1 or not todo.get(a, "").endswith("?"):
            continue
        for b in mod.ins[i + 1:i + 3]:
            o = mod.b(b)
            if o not in (0x20, 0x28, 0xC2, 0xCA, 0xC0, 0xC8, 0xC4, 0xCC):
                break
            bien = "no" if o in (0x28, 0xCA, 0xC8, 0xCC) else "si"
            t = todo.get(b, "")
            if b not in com and re.match(r"(si|no): ", t):
                todo[b] = bien + t[2:]


def procesa():
    va, hecho = {m: {int(x[:4], 16): x[5:] for x in lee("variables_%s.txt" % m)} for m in PARTES}, {}
    for m in ORG:
        mod = Modulo(m)
        fuente = m + ".mano"
        L, com = reparte(lee(fuente), mod, m) if os.path.exists(os.path.join(S, fuente)) else ([], {})
        dat = {int(p[1], 16): corta(p[4]) for p in (x.split(" ", 4) for x in L) if p[0] == "D"}
        todo = automatico(mod, rutinas(mod, L), va.get(m, {}), dat)
        hecho[m] = [mod, L, com, todo]
    for m, de in COPIA.items():
        t = dict(hecho[de][3])
        t.update(hecho[de][2])
        h = hereda(hecho[m][0], hecho[de][0], t)
        h.update({x: c for x, c in hecho[m][3].items() if x not in h or not generico(c)})
        hecho[m][3] = h
    for m in hecho:
        mod, L, com, todo = hecho[m]
        todo.update(com)
        r = {int(p[1], 16): (p[2], corta(p[3]) if len(p) > 3 else "") for p in (x.split(" ", 3) for x in L) if p[0] == "L"}
        fijos = {a: d for a, (_n, d) in r.items()}
        fijos.update({int(p[1], 16): corta(p[4]) for p in (x.split(" ", 4) for x in L) if p[0] == "D"})
        fijos.update(va.get(m, {}))
        for _ in range(2):                                    # la segunda vuelta aprovecha lo que ha dicho la primera
            todo.update(Contexto(mod, {a: n for a, (n, _d) in r.items()}, {a: d for a, (_n, d) in r.items()}, todo, com, fijos).pasa())
        if m in PARTES:
            valores.usa("valores_%s.json" % m)
            for _ in range(2):
                for a, c in Valores(mod, {a: n for a, (n, _d) in r.items()}, todo, fijos, set(FICHA[m].values())).pasa().items():
                    if a not in todo or generico(todo[a]):
                        todo[a] = c
        endereza(mod, todo, com)
    return hecho


def main():
    h = procesa()
    if len(sys.argv) == 3:
        mod, L, com, todo = h[sys.argv[1]]
        a, b = (int(x, 16) for x in sys.argv[2].split("-"))
        print([hex(x) for x in mod.ins if a <= x < b and x not in todo])
        return
    for m, (mod, L, com, todo) in h.items():
        if "--faltan" in sys.argv:
            print(m, len(mod.ins), "instrucciones,", len(todo), "comentadas, %.1f %%" % (100 * len(todo) / max(1, len(mod.ins))))
        L = L + ["C 0x%04x %s" % x for x in sorted(todo.items())] + etiquetas(mod, L)
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/%s.mano. No se edita.\n" % m + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
