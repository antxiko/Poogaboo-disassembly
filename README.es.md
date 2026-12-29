# Poogaboo - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Poogaboo** (Opera Soft, 1991) para MSX, una cinta.

- **100 %** del binario explicado: 11.544 bytes de código y 42.473 de datos con nombre; ni un byte sin asignar.
- **85,6 %** de las instrucciones comentadas, 742 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las nueve cuevas tienen su color guardado, pero **el juego las pinta todas de amarillo**: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- Los nueve mapas enteros, con la salida y las telarañas: [LOS MAPAS](docs/es/LOS-MAPAS.md).
- La tarjeta de claves entera, rehecha: [LA CLAVE](docs/es/LA-CLAVE.md).
- Cada imagen y cada sonido sale de leer la cinta o de ejecutarla en nuestro propio emulador.

La web: <https://antxiko.github.io/Poogaboo-disassembly/es/>
(en inglés: <https://antxiko.github.io/Poogaboo-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `poogaboo.tsx` (sha1 `508296c8...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
