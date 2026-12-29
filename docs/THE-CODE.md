# The code

![the code](imagenes/clave.gif)

You get a **page** (PROTEC), a **line** (LINEA) and a **column** (COLUMNA), and have to enter four Greek letters. **Up and down** change the letter, **left and right** move to another, and **SPACE** finishes.

Once you get it right, it does not ask again.

## Page 7

[![page 7](imagenes/tarjeta_7.png)](imagenes/tarjeta_7.png)

## Page 8

[![page 8](imagenes/tarjeta_8.png)](imagenes/tarjeta_8.png)

*That makes 468 squares. **They are not copied from any card**: they are drawn with the game's own formula, and every one matches what it works out.*

![the ten letters](imagenes/griegas.png)

## It only asks 118

Out of the 468, **only 118 can come up**. The random numbers start from a counter in the processor with 128 values, and some of them end on the same square.

## How it is worked out

The line is *L* (A is 0), the column is *C* (1 is 0), and *P* is the page, 7 or 8. From each sum you keep **the remainder after dividing by 26**:

| | |
|---|---|
| 1st | 16 × L + 32 × C + 8 × P |
| 2nd | 16 × L + C + 24 + P |
| 3rd | 32 × L + 32 × C + 64 + 64 × P |
| 4th | L + 2 × C + 3 + the 3rd one's remainder |

Look up each remainder in this list, counting from zero. A is the first Greek letter, B the second...

`EIADFHJCBGDGFAICBEHJJFBEGC`

It is the same formula as in [Jai Alai](https://antxiko.github.io/JaiAlai-disassembly/THE-CODE.html). Only the page changes.
