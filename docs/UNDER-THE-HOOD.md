# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `508296c8d93b79498cc1c1db32e6046f154ce625` |
| Bytes in the listings | 54,017 |
| Code | 11,544 bytes |
| Data, all of it named | 42,473 bytes |
| Instructions | 5,761, 4,934 of them commented: 85.6% |

Reassembled, the listings give **the whole tape, byte for byte**.

The names of the routines, of the variables and of the data are written by hand. Almost all the comments are written by a program of ours from those names, in Spanish.

## The listings

- `cargador.asm`: what `BLOAD"CAS:",R` loads. It is the same one as in Jai Alai.
- `juego.asm`: the game, from 0x0100 to 0xD000. Only a fifth of it is program.

## The maps

A hole is **16 squares wide**, each 32 by 32 dots. Each square is one byte. The nine maps together take 4,512 bytes.

There are 148 different squares, made from 167 pieces of 16 by 16. The number of the piece tells the game whether the flea bumps into it, and with which quarters. The web pieces carry a mark.

## The screen

The cave is drawn **line by line**, pushing the dots into memory through the stack, which is the fastest thing the processor has. To make it fit the scrolling, the program **changes itself** before each picture: it writes into its own orders which line each piece starts on.

Even so, it gives about **five pictures per second**.

## The second

While drawing it does not listen to the clock, and misses ticks. That is why, for the game, a second is **30 ticks and not 50**. On our emulator it works out rather well: 33 of the game's seconds for every 30 real ones.

## Carry on from here

The program has hardly any waiting loops. When it has to wait, it writes down **where it was** and leaves. On the next turn it carries on from there. That is how the title letters move while the sign is being written.

| In `juego.asm` | |
|---|---|
| `cartel_de_preparado` (0x05BD) | the sign, and the yellow that hides the colours |
| `inventa_la_clave` (0x0B12) | making up the code question |
| `mosca` (0x0E0E) | the fly |
| `pterodactilo` (0x0F7D) | the pterodactyl |
| `pulga_coge_fuerza` (0x1140) | building up strength |
| `pulga_en_el_aire` (0x11B0) | the jump |
| `saca_a_la_arania` (0x12E7) | where the spider comes from |
| `lee_o_reproduce` (0x1978) | recording and replaying the keys |
| `pinta_las_losetas` (0x25C5) | drawing the cave |
| `grabador` (0xC000) | the program that recorded the tape |


## Checked

- The **468 codes**, against the ones the game works out: 0 different. And the 118 it can ask.
- The colours: hole 2 has green stored and comes out yellow.
- That hole 9 leads to 10, which is the first one.
- Where the spider comes from in all 24 webs. Only one is wrong.
- That flies can only be caught in the air, and what they give.
- Where the flea comes back depending on what got it.
- The shot, the flea for a thousand points, the end when time runs out, and the keys.

**Not checked:** we have not played any hole from start to finish: the scenes and the tests are set up by writing in memory. We have not tried the joystick or two players, nor a real MSX.

## Rebuild it

Put your tape in the root as `poogaboo.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
