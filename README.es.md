# Break Out - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Break Out** (ASCII, 1983) para MSX, un cartucho de 16 KB.

- **100 %** del binario explicado: 1.217 bytes de código y 15.167 de datos con nombre; ni un byte sin asignar.
- **49,4 %** de las instrucciones comentadas, 82 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los 120 cuadros: [LOS CUADROS](docs/es/LOS-CUADROS.md).
- El editor escondido, su contraseña y la pista que hay en los ladrillos: [EL EDITOR SECRETO](docs/es/EL-EDITOR-SECRETO.md).
- Cada imagen y cada sonido sale de leer la ROM o de ejecutarla en un MSX emulado por nosotros.

La web: <https://antxiko.github.io/BreakOut-disassembly/es/>
(en inglés: <https://antxiko.github.io/BreakOut-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `breakout.rom` (sha1 `3d065377...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
