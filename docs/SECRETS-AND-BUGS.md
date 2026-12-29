# Secrets and bugs

## Nine colours that never show

![the nine colours](imagenes/colores.png)

*The nine holes, from 1 to 9, in the colour stored for each one.*

On the tape, each hole has **its own colour**. And the game sets it up properly: it paints the screen in the right one. But then it puts up the PREPARADO (ready) sign, and when it takes it down it clears the screen **always in yellow**.

So they all look the same. The other colours **are never seen**.

## There is no ending

After hole 9 comes **10**, which is **the first one again**, with the same time and the same creatures. And so on until you lose.

## The spider that comes out elsewhere

Each web has its place written down, and where its spider comes from. In **hole 8**, the one on the right has **the other one's place** written down.

If you fall into it, the game does not find it on the list, keeps reading and runs off the end: it reaches the data of the next hole. The spider appears **in the top left corner**, far away. You lose the flea all the same.

## Chance always starts the same

When a game starts, the random numbers are always set to the same point. That suits the demo, which is made of **recorded keys**: it always meets the same things.

The routine that **records the keys** is on the tape too. Nothing calls it: they used it to make the demo.

## The recorder, inside the game

At the end of the program is **the one that made the tape**: it starts the cassette and records the game in its two pieces. The first three bytes of the game are a jump to it. The loader comes in right after them, so it never runs.

Behind it there is a piece of the MSX-DOS system, from the computer they worked on.

## The copies

We compared them with this one:

| | |
|---|---|
| "passworded" | the same game |
| "protected" | 37 bytes change in the leftovers at the end. The game is the same |
| "cr" | also two bytes, **to skip the password** |

## Other leftovers

- [Three drawings](THE-DRAWINGS.html) and [a sound](THE-SOUND.html).
- A routine to colour the creatures. It starts with the order to return, so it does nothing.
