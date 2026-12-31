#!/usr/bin/env python3
"""Llegar al saque y jugar, solo con el teclado.

    p = Partida(velocidad=1)    la primera pelota sale sola: la deja caer y se queda en el segundo saque
    p.pierde()                  gasta las pelotas hasta "PLAY AGAIN?"
    p.orden_secreta()           CTRL+E: el editor
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import Maquina  # noqa: E402

VUELTA = 0xB8B0                                                         # una vuelta de la partida
COMO, BOLA_X, BOLA_Y, RAQUETA, QUEDAN, ANCHO = 0xE801, 0xE811, 0xE810, 0xE812, 0xE813, 0xE814


class Partida:
    def __init__(self, velocidad=1, m=None, antes=0, sigue=True):
        m = self.m = m or Maquina()
        self.mira = lambda: None
        m.enciende()
        m.espera(180, 190)
        m.cuadros(1 + antes)
        m.pulsa("espacio")
        m.espera(230, 240)
        m.cuadros(5)
        m.pulsa()
        m.cuadros(60)
        m.toca("espacio", 20, 60)
        for _ in range(velocidad - 1):
            v = m.valor("L")
            m.pulsa("derecha")
            while m.valor("L") == v:
                m.cuadros(1)
            m.pulsa()
            m.cuadros(10)
        m.toca("espacio", 20, 0)
        if sigue:
            m.espera(410)

    def anda(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            self.mira()

    def espera(self, *l, tope=20000):
        for _ in range(tope):
            if self.m.linea() in l:
                return
            self.anda(1)
        raise AssertionError("esperando %s, en la linea %d" % (l[:3], self.m.linea()))

    def saca(self):
        self.espera(410)
        self.m.pulsa("espacio")
        self.espera(460, 470, 480, 490, 980)
        self.m.pulsa()

    def guia(self):
        """Lleva la raqueta debajo de la pelota."""
        m = self.m
        d = (m.mem[BOLA_X] + 2) // 8 - (m.mem[RAQUETA] + m.mem[ANCHO] // 2)
        m.pulsa(*(("derecha",) if d > 0 else ("izquierda",) if d < 0 else ()))

    def juega(self, tope=100000):
        """Una pelota, con el piloto: hasta perderla, limpiar el cuadro o `tope` cuadros."""
        m, a = self.m, self.m.cuadro
        while m.cuadro - a < tope:
            if m.hasta(VUELTA, tope=30) is None:
                break
            self.guia()
            self.mira()
        m.pulsa()

    def pierde(self, piloto=False, hasta=(550, 560)):
        """Las pelotas que queden, hasta que se acaba la partida."""
        m = self.m
        while m.linea() not in hasta:
            if m.linea() == 410:
                self.saca()
                if piloto:
                    self.juega()
            m.cuadros(1)

    def escribe(self, t):
        m = self.m
        for c in t:
            m.pulsa(*(("shift",) if c.isalpha() else ()) + (c.lower(),))
            self.anda(5)
            m.pulsa()
            self.anda(7)
        m.pulsa("intro")
        self.anda(5)
        m.pulsa()
        self.anda(25)

    def orden_secreta(self):
        self.espera(560)
        self.m.pulsa("ctrl", "e")
        self.espera(580, 590, 600, 1090, 1100)
        self.m.pulsa()
