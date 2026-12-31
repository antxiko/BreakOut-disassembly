"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_el_editor_la_contrasena_y_el_cuadro_51(self):
        p = J.Partida()
        p.pierde()
        p.orden_secreta()
        p.anda(40)
        p.escribe("MSX.PASS")
        p.anda(40)
        p.escribe("P")
        p.escribe("51")
        p.espera(410)
        self.assertEqual(p.m.valor("PA"), 50)

    def test_el_piloto_limpia_el_primero(self):
        p = J.Partida()
        while p.m.valor("PA") == 0:
            if p.m.linea() == 410:
                p.saca()
            p.juega(tope=60)
        p.espera(410)
        self.assertEqual(p.m.valor("BA"), 4)                            # la primera sale sola y se pierde: quedan 3, y 1 de regalo


if __name__ == "__main__":
    unittest.main()
