# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Programa en BASIC | 114 líneas, 6.696 bytes |
| Código máquina | 1.217 bytes |
| Todo lo demás, con el BASIC | 15.167 bytes |
| Instrucciones | 636 |
| Comentadas | 314, el 49,4 % |
| Rutinas y etiquetas | 82 |
| sha1 del volcado | `3d065377f11b23410282b6b76f26bd93b9d05184` |

El listado reensambla en **el mismo cartucho, byte a byte**. El programa en texto está en `src/breakout.bas`.

De los comentarios del código máquina, unos 210 están escritos a mano; el resto dicen qué variable o qué registro del sonido se toca, o qué rutina de la BIOS se llama. Las 114 líneas de BASIC van todas explicadas.

## Un cuadro, catorce bytes

El primero dice cuántos ladrillos hay, y los otros trece son las filas: siete ladrillos por fila, **un bit cada uno**. Los 120 ocupan 1.680 bytes, a partir de 0xB900 (`cuadros`).

Los diez primeros se copian a la memoria al arrancar. Por eso son los únicos que se pueden cambiar.

## La pelota

Se mueve de punto en punto. En cada paso mira qué hay en sus cuatro esquinas (`paso_de_la_pelota`, 0xB6D9). Tiene cuatro sentidos y tres inclinaciones: en diagonal, más de pie y más tumbada. Las dos últimas salen de saltarse un paso de cada dos.

En diagonal recorre más en cada paso, así que espera un tercio más. De esa forma **va igual de deprisa** en todas las direcciones (0xAFB7).

## Qué se ha comprobado

- Los 120 cuadros, dibujados desde la ROM: el número de ladrillos que dice cada uno es el que hay.
- El editor, la contraseña y el salto al cuadro 51, probados con las teclas en nuestro emulador.
- No hemos probado los paddles ni la cinta.
- El otro volcado que tenemos es una cinta con otro formato. No la hemos comparado.
- No está probado en un MSX de verdad.
