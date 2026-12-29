#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Poogaboo'
EDITOR = 'Opera Soft'
ANIO = 1991
REPOSITORIO = 'https://github.com/antxiko/Poogaboo-disassembly'
SHA1 = '508296c8d93b79498cc1c1db32e6046f154ce625'
TAM = 54017
CODIGO = 11544
DATOS = 42473
RUTINAS = 742
INSTRUCCIONES = 5761
COMENTARIOS = 4934


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Poogaboo</em> es un juego de Opera Soft de 1991 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Poogaboo</em> is a 1991 Opera Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Poogaboo, La Pulga 2 - desensamblado comentado',
        'claim': 'La Pulga vuelve a caerse a un agujero, y ahora son <b>nueve</b>. Cada uno tiene <b>un color guardado que no '
                 'llega a verse</b>, y despu&eacute;s del &uacute;ltimo no hay final: <b>vuelve el primero</b>.',
        'ficha': ['Opera Soft - <b>1991</b>',
                  '<b>uno o dos</b> jugadores',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>508296c8...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Poogaboo, La Pulga 2 - commented disassembly',
        'claim': 'The flea falls down a hole again, and this time there are <b>nine</b>. Each one has <b>a colour stored that '
                 'never shows</b>, and after the last there is no ending: <b>the first comes back</b>.',
        'ficha': ['Opera Soft - <b>1991</b>',
                  '<b>one or two</b> players',
                  '<b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>508296c8...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html', 'EL-JUEGO.html', 'The game', 'El juego', 'keys, flies and dangers', 'teclas, moscas y peligros'),
  ('THE-CODE.html', 'LA-CLAVE.html', 'The code', 'La clave', 'the whole card, rebuilt', 'la tarjeta entera, rehecha'),
  ('HOW-TO-WIN.html',
   'COMO-SE-GANA.html',
   'How to win',
   'C&oacute;mo se gana',
   'jumping, scoring and staying alive',
   'saltar, puntuar y no morir'),
  ('THE-MAPS.html', 'LOS-MAPAS.html', 'The maps', 'Los mapas', 'the nine holes, in full', 'los nueve hoyos, enteros'),
  ('THE-DRAWINGS.html',
   'LOS-DIBUJOS.html',
   'The drawings',
   'Los dibujos',
   'the flea and company',
   'la pulga y compa&ntilde;&iacute;a'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'one tune, nine effects and one never heard',
   'una m&uacute;sica, nueve efectos y uno que no suena'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'nine colours that never show',
   'nueve colores que no salen')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
