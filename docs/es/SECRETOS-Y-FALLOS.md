# Secretos y fallos

El más gordo tiene página propia: [EL EDITOR SECRETO](EL-EDITOR-SECRETO.html).

## Lo que hizo el autor antes de grabarlo

El cartucho es una copia de la memoria de un MSX, y guarda pistas de su última sesión. Detrás del programa quedaron **sus variables**:

- había hecho **290 puntos** en la última partida, y su récord era de 830;
- estaba en el primer cuadro;
- había sacado con el paddle, girándolo del todo.

Hay más. Cuando el BASIC salta a una línea por primera vez, cambia su número por la dirección donde está. En el cartucho hay **59 saltos cambiados y 50 sin cambiar**: por esos no pasó. Así se ve que, en esa sesión:

- **no limpió ningún cuadro**;
- entró en el editor secreto con CTRL+E y editó un cuadro;
- **no escribió la contraseña**, ni guardó ni cargó nada.

## La demostración se despista aposta

El que juega solo sigue la pelota, pero **una de cada cuatro veces no se mueve** (`raqueta_de_la_demo`, 0xAF41). Sin eso no perdería.

## Instrucciones que son dos cosas

En cuatro sitios el programa salta **a la mitad de una instrucción**. Los mismos bytes, leídos desde el segundo, dicen otra cosa: `LD BC,023Eh` pasa a ser `LD A,2` (0xAF0C). Es un truco para ahorrar un salto. En el cuarto, el efecto es otro: la demostración se salta la cuenta que iguala la velocidad en diagonal (0xAFBB). No sabemos si es aposta.

## Remiendos

El código está lleno de trozos sueltos separados por relleno: piezas nuevas metidas en huecos, con saltos de ida y vuelta (de 0xAE50 a 0xAFFF). Entre ellas quedan restos de una versión anterior del pitido.
