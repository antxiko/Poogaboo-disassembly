# Poogaboo - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Poogaboo** (Opera Soft, 1991) for the MSX, a tape.

- **100 %** of the binary explained: 11,544 bytes of code and 42,473 of named data; not one byte unassigned.
- **85.6 %** of the instructions commented, 742 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- Each of the nine caves has its own colour stored, but **the game paints them all yellow**: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- All nine maps in full, with the way out and the webs: [THE MAPS](docs/THE-MAPS.md).
- The whole code card, rebuilt: [THE CODE](docs/THE-CODE.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/Poogaboo-disassembly/>
(in Spanish: <https://antxiko.github.io/Poogaboo-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `poogaboo.tsx` (sha1 `508296c8...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
