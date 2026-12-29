# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `508296c8d93b79498cc1c1db32e6046f154ce625` |
| Bytes en los listados | 54.017 |
| Código | 11.544 bytes |
| Datos, todos con nombre | 42.473 bytes |
| Instrucciones | 5.761, comentadas 4.934: el 85,6 % |

Reensamblados, los listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos. Casi todos los comentarios los escribe un programa nuestro a partir de esos nombres.

## Los listados

- `cargador.asm`: lo que se carga con `BLOAD"CAS:",R`. Es el mismo que el de Jai Alai.
- `juego.asm`: el juego, de 0x0100 a 0xD000. Solo la quinta parte es programa.

## Los mapas

Un hoyo son **16 casillas de ancho**, de 32 por 32 puntos. Cada casilla es un byte. Los nueve mapas juntos ocupan 4.512 bytes.

Hay 148 casillas distintas, hechas con 167 trozos de 16 por 16. Por el número del trozo sabe el juego si la pulga choca, y con qué cuartos. Los de las telarañas llevan una marca.

## La pantalla

La cueva se pinta **línea a línea**, metiendo los puntos en la memoria a través de la pila, que es lo más rápido que tiene el procesador. Para que cuadre con el movimiento, el programa **se cambia a sí mismo** antes de cada imagen: pone en sus propias órdenes por qué línea empieza cada trozo.

Aun así salen unas **cinco imágenes por segundo**.

## El segundo

Mientras pinta no atiende al reloj, y pierde avisos. Por eso, para el juego, un segundo son **30 avisos y no 50**. En nuestro emulador sale bastante bien: 33 segundos del juego por cada 30 de verdad.

## Sigue por aquí

El programa casi no tiene bucles de espera. Cuando tiene que aguardar, apunta **por dónde iba** y se va. En la vuelta siguiente continúa desde ahí. Así las letras de la portada se mueven mientras se escribe el cartel.

| En `juego.asm` | |
|---|---|
| `cartel_de_preparado` (0x05BD) | el cartel, y el amarillo que tapa los colores |
| `inventa_la_clave` (0x0B12) | inventarse la pregunta de la clave |
| `mosca` (0x0E0E) | la mosca |
| `pterodactilo` (0x0F7D) | el pterodáctilo |
| `pulga_coge_fuerza` (0x1140) | coger fuerza |
| `pulga_en_el_aire` (0x11B0) | el salto |
| `saca_a_la_arania` (0x12E7) | de dónde sale la araña |
| `lee_o_reproduce` (0x1978) | grabar y reproducir las teclas |
| `pinta_las_losetas` (0x25C5) | pintar la cueva |
| `grabador` (0xC000) | el grabador de la cinta |


## Comprobado

- Las **468 claves**, contra las que calcula el juego: 0 distintas. Y las 118 que puede preguntar.
- Los colores: el hoyo 2 tiene apuntado el verde y sale amarillo.
- Que del hoyo 9 se pasa al 10, que es el primero.
- De dónde sale la araña en las 24 telarañas. Solo falla una.
- Que las moscas solo se cogen en el aire, y lo que dan.
- Dónde vuelve la pulga según quién la coge.
- El disparo, la pulga de los mil puntos, el fin por tiempo y las teclas.

**Sin comprobar:** no hemos jugado ningún hoyo de principio a fin: las escenas y las pruebas se montan escribiendo en la memoria. No hemos probado el joystick ni a dos jugadores, ni un MSX de verdad.

## Rehacerlo

Pon tu cinta en la raíz como `poogaboo.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
