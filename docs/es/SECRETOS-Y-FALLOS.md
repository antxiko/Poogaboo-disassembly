# Secretos y fallos

## Nueve colores que no salen

![los nueve colores](../imagenes/colores.png)

*Los nueve hoyos, del 1 al 9, con el color que tiene guardado cada uno.*

En la cinta, cada hoyo tiene **su color**. Y el juego lo prepara bien: pinta la pantalla del color que toca. Pero después saca el cartel de PREPARADO, y al quitarlo borra la pantalla **siempre en amarillo**.

Así que todos salen iguales. Los demás colores **no se ven nunca**.

## No hay final

Después del hoyo 9 viene el **10**, que es **otra vez el primero**, con el mismo tiempo y los mismos bichos. Y así hasta que pierdas.

## La araña que sale en otro sitio

Cada telaraña tiene apuntado dónde está y de dónde sale su araña. En el **hoyo 8**, la de la derecha lleva apuntado **el sitio de la otra**.

Si caes en ella, el juego no la encuentra en la lista, sigue leyendo y se sale: llega a los datos del hoyo siguiente. La araña aparece **en la esquina de arriba a la izquierda**, lejos. La pulga la pierdes igual.

## El azar empieza siempre igual

Al empezar una partida, el juego pone el azar siempre en el mismo punto. Le viene bien a la demostración, que son **teclas grabadas**: así se encuentra siempre lo mismo.

La rutina que **graba las teclas** también está en la cinta. Nadie la llama: la usaron ellos para hacer la demostración.

## El grabador, dentro del juego

Al final del programa quedó **el que hizo la cinta**: enciende el casete y graba el juego en sus dos trozos. Los tres primeros bytes del juego son un salto a él. El cargador entra justo después, así que no se ejecuta.

Detrás hay un trozo del sistema MSX-DOS, del ordenador donde trabajaban.

## Las copias

Las hemos comparado con esta:

| | |
|---|---|
| "passworded" | el mismo juego |
| "protected" | cambian 37 bytes de los restos del final. El juego es el mismo |
| "cr" | además, dos bytes para **no pedir la contraseña** |

## Lo demás que sobra

- [Tres dibujos](LOS-DIBUJOS.html) y [un sonido](EL-SONIDO.html).
- Una rutina para dar color a los bichos. Empieza con la orden de volver, así que no hace nada.
