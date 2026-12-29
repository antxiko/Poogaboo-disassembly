"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"cargador": 0xD000, "juego": 0x0100}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_el_liston(self):
        """El de la serie: 40 % de instrucciones comentadas como minimo, y 0 rutinas flojas."""
        import subprocess
        for m in ORG:
            t = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "densidad.py"), os.path.join(RAIZ, "src", m + ".asm")], capture_output=True, text=True, check=True).stdout
            self.assertGreaterEqual(float(re.search(r"([0-9.]+) %\s*$", t)[1]), 40.0, m)
            self.assertRegex(t, r"---- 0 rutinas por debajo del 10 %")

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla"."""
        import contexto
        for m in ORG:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; POOGABOO - MSX \(Opera Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["guillermo" + " tell", "living" + "stone", "last" + " mission", "goo" + "dy", "gonz" + "zalezz", "cor" + "sarios", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_los_hoyos(self):
        """Nueve, con su tiempo y su alto en filas de 32 puntos"""
        self.assertEqual([F.hoyo(k)["tiempo"] for k in range(9)], [(1, 0x30), (3, 0), (2, 0), (5, 0), (2, 0), (6, 0), (3, 0), (1, 0x30), (3, 0)])
        self.assertEqual([F.hoyo(k)["alto"] for k in range(9)], [16, 32, 20, 48, 20, 64, 32, 18, 32])

    def test_las_telaranias(self):
        """Tantas como dice la cabecera; en el hoyo 8, las dos fichas llevan el sitio de la misma"""
        for k in range(9):
            t, z = F.telaranias(k), F.hoyo(k)["zonas"]
            self.assertEqual(len(t), len(z))
            dentro = {next((i for i, (x, y, an, al) in enumerate(t) if x <= q[0] < x + an and y <= q[1] < y + al), None) for q in z}
            self.assertEqual(len(dentro), len(t) - (k == 7), k + 1)

    def test_los_colores(self):
        self.assertEqual(F.B[0x0B3F:0x0B48].hex(), "a0307090b0e020f080")
        self.assertEqual(F.B[0x05F2:0x05F4], bytes([0x3E, 0xA0]))

    def test_dibujos_sin_usar(self):
        """Dos de la pulga estan en su tabla, pero no en las animaciones; el pterodactilo de mas, en ninguna"""
        todas = {z & 0x7FFF for t in range(6) for z in F.posturas(t)}
        self.assertNotIn(0x6773, todas)
        self.assertEqual([k for k, z in enumerate(F.posturas(0)) if z & 0x7FFF in (0x5D64, 0x5FE8)], [15, 17, 19, 21])
        self.assertFalse({15, 17, 19, 21} & set(F.B[0x5C39:0x5C52]))

    def test_los_restos(self):
        self.assertIn(b"COMMAND version 1.11", crudo("juego"))
        self.assertEqual(F.B[0x0100:0x0103], bytes([0xC3, 0x00, 0xC0]))


if __name__ == "__main__":
    unittest.main()
