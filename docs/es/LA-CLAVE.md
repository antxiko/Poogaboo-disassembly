# La clave

![la clave](../imagenes/clave.gif)

Salen una **página** (PROTEC), una **línea** y una **columna**, y hay que poner cuatro letras griegas. **Arriba y abajo** cambian la letra, **izquierda y derecha** pasan a otra, y **ESPACIO** acaba.

Una vez acertada, no vuelve a pedirla.

## Página 7

[![la página 7](../imagenes/tarjeta_7.png)](../imagenes/tarjeta_7.png)

## Página 8

[![la página 8](../imagenes/tarjeta_8.png)](../imagenes/tarjeta_8.png)

*Son 468 casillas. **No están copiadas de ninguna tarjeta**: están dibujadas con la fórmula que lleva el juego, y todas coinciden con las que él calcula.*

![las diez letras](../imagenes/griegas.png)

## Solo pregunta 118

De las 468, **solo pueden salir 118**. El azar empieza con un contador del procesador que tiene 128 valores, y algunos acaban en la misma casilla.

## Cómo se calcula

La línea es *L* (la A es 0), la columna, *C* (la 1 es 0), y *P*, la página, 7 u 8. De cada cuenta queda **el resto de dividir entre 26**:

| | |
|---|---|
| 1.ª | 16 × L + 32 × C + 8 × P |
| 2.ª | 16 × L + C + 24 + P |
| 3.ª | 32 × L + 32 × C + 64 + 64 × P |
| 4.ª | L + 2 × C + 3 + el resto de la 3.ª |

Cada resto se busca en esta lista, contando desde cero. La A es la primera letra griega, la B la segunda...

`EIADFHJCBGDGFAICBEHJJFBEGC`

Es la misma fórmula que en [Jai Alai](https://antxiko.github.io/JaiAlai-disassembly/es/LA-CLAVE.html). Solo cambia la página.
