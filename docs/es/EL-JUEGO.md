# El juego

![la portada](../imagenes/portada.png)

Un rompeladrillos de ASCII, con **120 cuadros distintos**. En la portada firman Mazda (producción), Oshima (diseño) y Senmaru (programación).

![una partida](../imagenes/jugando.gif)

*El primer cuadro. La raqueta la lleva un programa nuestro, con las teclas.*

## Los mandos

![con qué se juega](../imagenes/menu_mando.png)

Teclado (cursores y espacio), dos joysticks o **dos paddles**, que son los mandos de rueda. Con el paddle se saca girándolo del todo de izquierda a derecha.

![la velocidad](../imagenes/menu_velocidad.png)

La velocidad 1 es la más rápida y la 5, la más lenta.

## Los puntos

Un ladrillo vale más cuanto más arriba está:

| Fila | 1 | 2 y 3 | 4 y 5 | 6 y 7 | 8 y 9 | 10 y 11 | 12 y 13 |
|---|---|---|---|---|---|---|---|
| Puntos | 70 | 60 | 50 | 40 | 30 | 20 | 10 |

Empiezas con cuatro pelotas, y la primera sale sola en cuanto acaba la música. Al limpiar un cuadro te dan otra, hasta seis.

## Se va complicando

- **La raqueta encoge.** Mide tres casillas. Al romper un ladrillo de la segunda o la tercera fila se queda en dos, y con uno de la primera, en **una**. Vuelve a su tamaño en el saque siguiente.
- **La pelota se acelera** cuando quedan menos de veinte ladrillos, y va al doble en cuanto toca el techo.
- **Solo rompe un ladrillo por viaje.** Después pasa por encima de los demás sin tocarlos, hasta que da en la raqueta o en el techo.

## El rebote

Da igual con qué parte de la raqueta le des. Casi siempre rebota normal y, de vez en cuando, **sale torcida al azar** (`rebote_torcido`, 0xB793). Cuanto más rápida es la velocidad elegida, más a menudo pasa:

| Velocidad | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Rebotes torcidos | 50 % | 45 % | 40 % | 36 % | 31 % |

*Calculado con las cuentas del programa.*
