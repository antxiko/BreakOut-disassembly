# Secrets and bugs

The biggest one has its own page: [THE SECRET EDITOR](THE-SECRET-EDITOR.html).

## What the author did before saving it

The cartridge is a copy of an MSX's memory, and it holds clues to their last session. **Their variables** were left behind the program:

- they had scored **290 points** in the last game, and their high score was 830;
- they were on the first scene;
- they had served with the paddle, turning it all the way.

There is more. When BASIC jumps to a line for the first time, it replaces the line number with the address where it is. In the cartridge there are **59 jumps replaced and 50 not replaced**: they never went through those. So we can tell that, in that session:

- **they didn't clear any scene**;
- they entered the secret editor with CTRL+E and edited one scene;
- **they didn't type the password**, nor save or load anything.

## The demo slips up on purpose

The computer player follows the ball, but **one time in four it doesn't move** (`raqueta_de_la_demo`, 0xAF41). Without that it wouldn't lose.

## Instructions that are two things at once

In four places the program jumps **into the middle of an instruction**. The same bytes, read from the second one on, say something else: `LD BC,023Eh` becomes `LD A,2` (0xAF0C). It is a trick to save a jump. In the fourth the effect is different: the demo skips the sum that evens out the diagonal speed (0xAFBB). We don't know whether that is on purpose.

## Patches

The code is full of loose pieces separated by filler: new parts put into gaps, with jumps there and back (0xAE50 to 0xAFFF). Between them there are leftovers of an earlier version of the beep.
