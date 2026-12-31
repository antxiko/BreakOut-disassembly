#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. Los 120 cuadros salen de la ROM; lo demas, del cartucho en marcha y manejado solo con las teclas.
Deja en work/medidas.json lo que cuenta la web.   Uso: escenas.py <carpeta de imagenes> <carpeta de sonidos>"""
import json
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, Maquina, imagen  # noqa: E402
from PIL import Image, ImageDraw, ImageFont  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
MED = {}
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a = m.reloj
    corre()
    o = onda(m.sonidos(), a, m.reloj)
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s  maximo %.2f" % (nombre, len(o) / ps.MUESTREO, float(np.abs(o).max())), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None):
        self.m, self.t = m, []

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= 2):
            self.t.append((self.m.cuadro, self.m.indices()))


def color(fila):
    """El color de una fila, de la tabla que carga el juego."""
    return tuple(vdp.PALETA[ROM[0x358B + 10 + fila // 2] >> 4])


def cuadro(n, e=1):
    """El cuadro n (de 1 a 120), desde la ROM: cada ladrillo son 16 x 8 puntos."""
    b, im = ROM[0x3900 + 14 * (n - 1):][:14], Image.new("RGB", (112, 104), tuple(vdp.PALETA[4]))
    lad = ROM[0x357B:0x358B]
    for y in range(13):
        for x in range(7):
            if b[1 + y] >> x & 1:
                for f in range(8):
                    for c in range(16):
                        if lad[f + 8 * (c // 8)] >> (7 - c % 8) & 1:
                            im.putpixel((16 * x + c, 8 * y + f), color(y))
    return im if e == 1 else im.resize((112 * e, 104 * e), Image.NEAREST)


def cuadros():
    f = ImageFont.load_default(12)
    for k in range(4):
        w = Image.new("RGB", (6 * 124 + 12, 5 * 130 + 8), (24, 24, 32))
        d = ImageDraw.Draw(w)
        for i in range(30):
            x, y = 12 + i % 6 * 124, 20 + i // 6 * 130
            w.paste(cuadro(30 * k + i + 1), (x, y))
            d.text((x, y - 15), str(30 * k + i + 1), fill=(255, 255, 255), font=f)
        w.save(os.path.join(CAR, "cuadros_%d.png" % (k + 1)))
    w = Image.new("RGB", (8 * 120 + 8, 112), (24, 24, 32))
    for i in range(8):
        w.paste(cuadro(51 + i), (8 + 120 * i, 4))
    w.save(os.path.join(CAR, "mensaje.png"))


def presentacion():
    m = Maquina()
    m.enciende()
    m.espera(80, 90, 100, 110)
    png(m, "portada")
    m.espera(180, 190)
    m.pulsa("espacio")
    m.espera(230, 240)
    m.cuadros(5)
    m.pulsa()
    m.cuadros(60)
    png(m, "menu_mando")
    m.toca("espacio", 20, 60)
    png(m, "menu_velocidad")


def secreto():
    p = J.Partida()
    p.pierde()
    m, c = p.m, Cinta(p.m)
    p.mira = c
    c()
    p.anda(40)
    p.orden_secreta()
    p.anda(60)
    png(m, "editor_ordenes")
    p.escribe("MSX.PASS")
    p.anda(50)
    png(m, "editor_contrasena")
    p.escribe("P")
    p.escribe("51")
    p.espera(410)
    p.anda(90)
    gif(c.t, "secreto", pausa=1500)
    p = J.Partida()
    p.pierde()
    p.orden_secreta()
    p.anda(40)
    p.escribe("E")
    p.escribe("1")
    p.espera(710)
    m = p.m
    c = p.mira = Cinta(m)
    for t in ("abajo", "abajo", "derecha", "espacio", "derecha", "espacio", "derecha", "espacio", "abajo", "espacio"):
        l = [m.valor("X"), m.valor("Y"), sum(m.vram[0x1800 + i] == 0 for i in range(768))]
        m.pulsa(t)
        for _ in range(200):
            m.cuadros(1)
            c()
            if [m.valor("X"), m.valor("Y"), sum(m.vram[0x1800 + i] == 0 for i in range(768))] != l:
                break
        m.pulsa()
        p.anda(14)
    gif(c.t, "editor", pausa=1000)


def juego():
    p = J.Partida()
    c = p.mira = Cinta(p.m)
    p.saca()
    p.juega(tope=900)
    gif(c.t, "jugando")
    p = J.Partida()
    p.pierde()
    png(p.m, "otra_vez")


def musicas():
    p = J.Partida(sigue=False)
    m = p.m
    m.espera(1070, 1080)
    graba(m, "musica_empezar", lambda: m.espera(410))
    e = m.guarda()
    p.saca()
    m.sonidos()
    p.mira = lambda: None
    while m.hasta(0xAE80, J.VUELTA, tope=30) != 0xAE80:
        p.guia()
    m.pulsa()
    graba(m, "raqueta", lambda: m.cuadros(12))
    while m.hasta(0xB7AC, J.VUELTA, tope=30) != 0xB7AC:
        p.guia()
    graba(m, "ladrillo", lambda: m.cuadros(12))
    m.recupera(e)
    p.saca()
    m.pulsa("izquierda")
    m.espera(500, 1050, 1080)
    m.pulsa()
    graba(m, "musica_perdida", lambda: m.espera(410))
    m.recupera(e)
    p.saca()
    m.cuadros(20)
    m.mem[0xE813] = 1                                                    # que solo quede un ladrillo: lo ponemos nosotros
    while m.linea() == 480:
        m.hasta(J.VUELTA, tope=30)
        p.guia()
    m.pulsa()
    m.espera(890, 900, 1060, 1080)
    graba(m, "musica_limpio", lambda: m.espera(410))
    m.recupera(e)
    p.pierde(hasta=(1040,))
    graba(m, "musica_record", lambda: m.espera(550, 560))
    m.cuadros(20)                                                       # otra partida, peor que esa: suena la otra
    m.pulsa("espacio")
    m.espera(*range(210, 420))
    m.pulsa()
    m.espera(410)
    while m.linea() not in (1020, 1030, 1080) or m.valor("BA"):
        if m.linea() == 410:
            p.saca()
            m.pulsa("izquierda" if m.mem[J.BOLA_X] > 60 else "derecha")
        m.cuadros(1)
    m.pulsa()
    graba(m, "musica_final", lambda: m.espera(550, 560))


if __name__ == "__main__":
    for d in (CAR, SON):
        os.makedirs(d, exist_ok=True)
    que = sys.argv[3:] or ["cuadros", "presentacion", "secreto", "juego", "musicas"]
    if os.path.exists("work/medidas.json"):
        MED.update(json.load(open("work/medidas.json", encoding="utf-8")))
    for q in que:
        globals()[q]()
    json.dump(MED, open("work/medidas.json", "w", encoding="utf-8"), indent=1)
