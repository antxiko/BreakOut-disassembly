# The game

![the title screen](imagenes/portada.png)

A brick-breaking game by ASCII, with **120 different scenes**. The title screen credits Mazda (production), Oshima (design) and Senmaru (programming).

![a game](imagenes/jugando.gif)

*The first scene. The bat is run by a program of ours, using the keys.*

## The controls

![what to play with](imagenes/menu_mando.png)

Keyboard (cursor keys and space), two joysticks or **two paddles**, the controllers with a knob. With a paddle you serve by turning it all the way from left to right.

![the speed](imagenes/menu_velocidad.png)

Speed 1 is the fastest and 5 the slowest.

## The points

A brick is worth more the higher up it is:

| Row | 1 | 2 and 3 | 4 and 5 | 6 and 7 | 8 and 9 | 10 and 11 | 12 and 13 |
|---|---|---|---|---|---|---|---|
| Points | 70 | 60 | 50 | 40 | 30 | 20 | 10 |

You start with four balls, and the first one is served for you as soon as the music ends. Clearing a scene gives you another, up to six.

## It gets harder

- **The bat shrinks.** It is three squares wide. Breaking a brick in the second or third row makes it two, and one in the first row, **one**. It is back to full size at the next serve.
- **The ball speeds up** when fewer than twenty bricks are left, and goes twice as fast as soon as it touches the ceiling.
- **It breaks one brick per trip.** After that it passes over the others without touching them, until it hits the bat or the ceiling.

## The bounce

It makes no difference which part of the bat you use. It nearly always bounces normally and, now and then, **goes off at random** (`rebote_torcido`, 0xB793). The faster the speed you chose, the more often it happens:

| Speed | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Random bounces | 50% | 45% | 40% | 36% | 31% |

*Worked out from the program's own sums.*
