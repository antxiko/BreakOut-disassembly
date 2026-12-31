#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Break Out'
EDITOR = 'ASCII'
ANIO = 1983
REPOSITORIO = 'https://github.com/antxiko/BreakOut-disassembly'
SHA1 = '3d065377f11b23410282b6b76f26bd93b9d05184'
TAM = 16384
CODIGO = 1217
DATOS = 15167
RUTINAS = 82
INSTRUCCIONES = 636
COMENTARIOS = 314


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Break Out</em> es un juego de ASCII de 1983 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Break Out</em> is a 1983 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Break Out - desensamblado comentado',
        'claim': 'Un rompeladrillos con <b>120 cuadros</b> y <b>un editor escondido</b>. La pista para abrirlo est&aacute; '
                 'escrita <b>con ladrillos</b> en ocho de ellos, y hay una <b>contrase&ntilde;a</b> para ir a cualquiera.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'programado por <b>Senmaru</b>',
                  'dise&ntilde;ado por <b>Oshima</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Volcado <b>3d065377...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Break Out - commented disassembly',
        'claim': 'A brick-breaking game with <b>120 scenes</b> and <b>a hidden editor</b>. The hint for opening it is written '
                 '<b>in bricks</b> across eight of them, and there is a <b>password</b> for going to any one.',
        'ficha': ['<b>ASCII, 1983</b>',
                  'programmed by <b>Senmaru</b>',
                  'designed by <b>Oshima</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Dump <b>3d065377...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'controls, points and the bat that shrinks',
   'mandos, puntos y la raqueta que encoge'),
  ('THE-SCENES.html',
   'LOS-CUADROS.html',
   'The scenes',
   'Los cuadros',
   'all 120, drawn from the ROM',
   'los 120, dibujados desde la ROM'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'five tunes and two beeps, in MP3',
   'cinco m&uacute;sicas y dos pitidos, en MP3'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says', 'todo lo que dice, traducido')],
 [('THE-SECRET-EDITOR.html',
   'EL-EDITOR-SECRETO.html',
   'The secret editor',
   'El editor secreto',
   'how to open it, and the password',
   'c&oacute;mo se abre, y la contrase&ntilde;a'),
  ('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'what the author did before saving it',
   'lo que hizo el autor antes de grabarlo')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'mensaje.png'
