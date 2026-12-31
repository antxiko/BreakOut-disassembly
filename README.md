# Break Out - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Break Out** (ASCII, 1983) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 1,217 bytes of code and 15,167 of named data; not one byte unassigned.
- **49.4 %** of the instructions commented, 82 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The 120 scenes: [THE SCENES](docs/THE-SCENES.md).
- The hidden editor, its password and the hint in the bricks: [THE SECRET EDITOR](docs/THE-SECRET-EDITOR.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/BreakOut-disassembly/>
(in Spanish: <https://antxiko.github.io/BreakOut-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `breakout.rom` (sha1 `3d065377...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
