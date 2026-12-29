"""El juego ejecutado en el emulador de tools/: lo que se afirma en la web. Necesita la cinta y la BIOS de un MSX1."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

N = P.nombres()


def en_el_aire(g, x, y, vx=0, vy=0):
    f = g.w(P.PULGA)
    P.pon_en(g, x, y)
    P.pon2(g, f + P.RUTINA, N["pulga_en_el_aire"])
    g.mem[f + P.VX], g.mem[f + P.VY] = vx & 255, vy & 255
    return f


class Juego(unittest.TestCase):
    def test_1_la_tarjeta(self):
        """Las 468 claves de la tarjeta dibujada son las que calcula el juego"""
        g = P.en_la_clave()
        g.z.iff = 0
        for p in (7, 8):
            for f in range(26):
                for c in range(9):
                    P.pon2(g, 0x188B, p), P.pon2(g, 0x188E, f), P.pon2(g, 0x1890, c)
                    g.z.iy, g.z.b, g.z.pc = P.BUENA, 0, 0x17E8
                    g.hasta_pc(0x1848)
                    self.assertEqual(tuple(x - 10 for x in g.mem[P.BUENA:P.BUENA + 4]), F.clave(p, f, c))

    def test_2_pocas_preguntas(self):
        """La semilla es el registro R dos veces: de 468 preguntas solo pueden salir 118"""
        g, s = P.en_la_clave(), set()
        g.z.iff = 0
        for r in range(128):
            z, pc = g.z, g.z.pc
            z.sp -= 2
            P.pon2(g, z.sp, 0xFFF6)
            z.h = z.l = r
            z.f, z.pc = 0, 0x0B16
            g.hasta_pc(0xFFF6)
            z.pc = pc
            s.add((g.mem[0x5B90], g.mem[0x5BA2], g.mem[0x5BB4]))
        self.assertEqual(len(s), 118)

    def sale(self, k):
        g = P.jugando(k)
        en_el_aire(g, F.hoyo(k)["sale"][0], 24, vy=-14)
        g.hasta_pc(N["hoyo_acabado"])
        g.mem[P.TIEMPO:P.TIEMPO + 5] = bytes([0, 0, 0x29, 0, 0])
        g.hasta_pc(N["cartel_de_preparado"])
        return g

    def test_3_no_hay_final(self):
        """Tras el hoyo 9 viene el 10, que es otra vez el primero"""
        g = self.sale(8)
        self.assertEqual((g.mem[P.HOYO], bytes(g.mem[P.NUMERO:P.NUMERO + 2]), g.w(0x4473)), (0, bytes([1, 0]), F.hoyo(0)["dir"]))

    def test_4_los_colores_no_salen(self):
        """El hoyo 2 tiene apuntado el verde, pero en la pantalla sale el amarillo"""
        g = self.sale(0)
        self.assertEqual(g.mem[0x2A5E], 0x30)
        g.hasta_pc(P.JUEGA)
        P.cuadros(g, 80)
        self.assertEqual(set(g.vram[0x2000 + 0x300:0x2000 + 0x300 + 8 * 24]), {0xA0})

    def arania(self, k, i):
        x, y, an, _al = F.telaranias(k)[i]
        g = P.jugando(k)
        P.sin_ptero(g)
        en_el_aire(g, x + an // 2 - 8, y + 8)
        g.hasta_pc(0x132A)
        a = g.z.ix
        self.assertEqual(g.mem[a + P.TIPO], 4)
        return g.w(a + P.X) - x, g.w(a + P.Y) - y

    def test_5_la_arania_del_hoyo_8(self):
        """Todas salen dentro de su telarania, menos la de una del hoyo 8, que sale en la esquina de arriba"""
        for k in range(9):
            for i in range(len(F.telaranias(k))):
                dx, dy = self.arania(k, i)
                self.assertEqual(0 <= dx < 64 and 0 <= dy < 48, (k, i) != (7, 0), (k, i, dx, dy))

    def test_6_donde_se_vuelve(self):
        """El pterodactilo devuelve al ultimo salto; la telarania, a la entrada"""
        g = P.jugando(0)
        P.cuadros(g, 10)
        P.pon2(g, 0x8E58, 236), P.pon2(g, 0x8E5A, 470)
        f = g.w(P.PULGA)
        P.pon2(g, f + P.RUTINA, N["pulga_en_la_telarania"])
        g.mem[f + 0x10], g.mem[P.COMO_VA] = 1, 3
        g.hasta_pc(N["cartel_de_preparado"])
        self.assertEqual((g.w(0x8E58), g.w(0x8E5A)), F.hoyo(0)["sale"])
        g = P.jugando(0)
        P.pon_en(g, 236, 470)
        P.cuadros(g, 30)
        P.pon2(g, 0x8E58, 100), P.pon2(g, 0x8E5A, 200)
        P.pon_en(g, 236, 460, g.w(P.PTERO))
        g.mem[g.w(P.PTERO) + 0x10] = 0
        a = g.mem[P.PULGAS]
        g.hasta_pc(N["pulga_donde_salto"])
        self.assertEqual(g.mem[P.PULGAS], a - 1)
        g.hasta_pc(N["pulga_se_queda_quieta"])
        self.assertEqual((g.w(g.w(P.PULGA) + P.X), g.w(g.w(P.PULGA) + P.Y)), (100, 200))

    def mosca(self, aire):
        g = P.jugando(0)
        P.sin_ptero(g)
        en_el_aire(g, 236, 300) if aire else P.pon_en(g, 236, 470)
        P.cuadros(g, 4 if aire else 60)
        f = g.w(P.PULGA)
        for k in range(1, 20):
            m = P.FICHAS + P.TAM * k
            if g.mem[m] & 0x80 and g.mem[m + P.TIPO] == 1:
                break
        t = g.mem[0x5888]
        for _ in range(3):
            P.pon_en(g, g.w(f + P.X) + 4, g.w(f + P.Y) + 4, m)
            g.vueltas(1)
        return g, t

    def test_7_las_moscas(self):
        """Solo en el aire: diez puntos y diez segundos mas"""
        g, t = self.mosca(False)
        self.assertEqual((g.mem[P.MOSCAS], g.mem[P.PUNTOS + 4]), (0, 0))
        g, t = self.mosca(True)
        n = g.mem[P.MOSCAS]
        self.assertGreater(n, 0)
        self.assertEqual(g.mem[P.PUNTOS + 4], n)
        self.assertNotEqual(g.mem[0x5888], t)

    def test_8_el_tiempo(self):
        """Al acabarse el tiempo se acaba la partida, aunque queden pulgas"""
        g = P.jugando(0)
        g.mem[P.TIEMPO:P.TIEMPO + 5] = bytes([0, 0, 0x29, 0, 1])
        g.hasta_pc(P.FIN)
        self.assertEqual(g.mem[P.PULGAS], 4)

    def test_9_el_disparo(self):
        """Si da al pterodactilo, se va a otra esquina"""
        g = P.jugando(0)
        P.cuadros(g, 10)
        en_el_aire(g, 210, 350, vx=8, vy=-9)
        a = g.w(P.PTERO)
        g.pulsa("espacio")
        g.hasta_pc(N["disparo"])
        P.pon_en(g, g.w(g.z.ix + P.X) - 12, g.w(g.z.ix + P.Y) - 6, a)
        g.hasta_pc(0x0F66)
        self.assertIn((g.w(a + P.X), g.w(a + P.Y)), F.hoyo(0)["libelula"])

    def test_a_otra_pulga(self):
        """Cada mil puntos, una pulga mas, hasta seis"""
        g = P.jugando(0)
        g.z.iff = 0
        for esperado in (5, 6, 6):
            g.mem[P.PUNTOS + 3] = 9
            g.z.iy = 0x5842
            g.llama(N["suma_puntos"], de=0x0100)
            self.assertEqual(g.mem[P.PULGAS], esperado)


if __name__ == "__main__":
    unittest.main()
