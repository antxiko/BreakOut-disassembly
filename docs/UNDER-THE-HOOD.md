# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| BASIC program | 114 lines, 6,696 bytes |
| Machine code | 1,217 bytes |
| Everything else, BASIC included | 15,167 bytes |
| Instructions | 636 |
| Commented | 314, 49.4% |
| Routines and labels | 82 |
| sha1 of the dump | `3d065377f11b23410282b6b76f26bd93b9d05184` |

The listing reassembles into **the same cartridge, byte for byte**. The program as text is in `src/breakout.bas`.

Of the machine code comments, about 210 were written by hand; the rest say which variable or sound register is touched, or which BIOS routine is called. All 114 lines of BASIC are explained. The comments are in Spanish.

## One scene, fourteen bytes

The first says how many bricks there are, and the other thirteen are the rows: seven bricks a row, **one bit each**. All 120 take 1,680 bytes, from 0xB900 (`cuadros`).

The first ten are copied to memory at start-up. That is why they are the only ones that can be changed.

## The ball

It moves dot by dot. At each step it checks what is at its four corners (`paso_de_la_pelota`, 0xB6D9). It has four headings and three slopes: diagonal, steeper and flatter. The last two come from skipping every other step.

Diagonally it covers more ground per step, so it waits a third longer. That way it goes **at the same speed** in every direction (0xAFB7).

## What we checked

- The 120 scenes, drawn from the ROM: the number of bricks each one states is the number it has.
- The editor, the password and the jump to scene 51, tried with the keys on our emulator.
- We haven't tried the paddles or the tape.
- The other dump we have is a tape in another format. We haven't compared it.
- It has not been tried on a real MSX.
