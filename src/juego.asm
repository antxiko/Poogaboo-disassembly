; ==========================================================================
; POOGABOO - MSX (Opera Soft) - el juego
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x00100


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_1B6D:	equ 0x01b6d
L_1B87:	equ 0x01b87

; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l8740h:	equ 0x08740

; ======================================================================
; CODIGO 0x0100..0x010a  (10 bytes)
; ======================================================================


al_grabador:		; Por aqui empezaba el que grabo la cinta
	jp grabador		;0100   ; el que hizo la cinta
entrada:		; Sin interrupciones ni marcas, y al arranque
	di			;0103   ; sin interrupciones mientras: una marca que nadie lee
	ld (092a5h),a		;0104   ; guarda una marca que nadie lee
	jp arranca		;0107   ; la pila, la pantalla y la vuelta principal

; ----------------------------------------------------------------------
; DATOS hueco_1: Sin usar
;   0x010a..0x0200  (246 bytes)
DATA_hueco_1:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 010a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 011a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 012a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 013a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 014a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 015a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 016a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 017a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 018a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 019a  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01aa  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01ba  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01ca  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01da  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01ea  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 01fa

; ----------------------------------------------------------------------
; DATOS del_reves: Cada byte con sus bits al reves: para pintar mirando al
;   otro lado
;   0x0200..0x0300  (256 bytes)
DATA_del_reves:
	defb 000h,008h,004h,00ch,002h,00ah,006h,00eh,001h,009h,005h,00dh,003h,00bh,007h,00fh	; 0200  ................
	defb 080h,088h,084h,08ch,082h,08ah,086h,08eh,081h,089h,085h,08dh,083h,08bh,087h,08fh	; 0210  ................
	defb 040h,048h,044h,04ch,042h,04ah,046h,04eh,041h,049h,045h,04dh,043h,04bh,047h,04fh	; 0220  @HDLBJFNAIEMCKGO
	defb 0c0h,0c8h,0c4h,0cch,0c2h,0cah,0c6h,0ceh,0c1h,0c9h,0c5h,0cdh,0c3h,0cbh,0c7h,0cfh	; 0230  ................
	defb 020h,028h,024h,02ch,022h,02ah,026h,02eh,021h,029h,025h,02dh,023h,02bh,027h,02fh	; 0240   ($,"*&.!)%-#+'/
	defb 0a0h,0a8h,0a4h,0ach,0a2h,0aah,0a6h,0aeh,0a1h,0a9h,0a5h,0adh,0a3h,0abh,0a7h,0afh	; 0250  ................
	defb 060h,068h,064h,06ch,062h,06ah,066h,06eh,061h,069h,065h,06dh,063h,06bh,067h,06fh	; 0260  `hdlbjfnaiemckgo
	defb 0e0h,0e8h,0e4h,0ech,0e2h,0eah,0e6h,0eeh,0e1h,0e9h,0e5h,0edh,0e3h,0ebh,0e7h,0efh	; 0270  ................
	defb 010h,018h,014h,01ch,012h,01ah,016h,01eh,011h,019h,015h,01dh,013h,01bh,017h,01fh	; 0280  ................
	defb 090h,098h,094h,09ch,092h,09ah,096h,09eh,091h,099h,095h,09dh,093h,09bh,097h,09fh	; 0290  ................
	defb 050h,058h,054h,05ch,052h,05ah,056h,05eh,051h,059h,055h,05dh,053h,05bh,057h,05fh	; 02a0  PXT\RZV^QYU]S[W_
	defb 0d0h,0d8h,0d4h,0dch,0d2h,0dah,0d6h,0deh,0d1h,0d9h,0d5h,0ddh,0d3h,0dbh,0d7h,0dfh	; 02b0  ................
	defb 030h,038h,034h,03ch,032h,03ah,036h,03eh,031h,039h,035h,03dh,033h,03bh,037h,03fh	; 02c0  084<2:6>195=3;7?
	defb 0b0h,0b8h,0b4h,0bch,0b2h,0bah,0b6h,0beh,0b1h,0b9h,0b5h,0bdh,0b3h,0bbh,0b7h,0bfh	; 02d0  ................
	defb 070h,078h,074h,07ch,072h,07ah,076h,07eh,071h,079h,075h,07dh,073h,07bh,077h,07fh	; 02e0  pxt|rzv~qyu}s{w.
	defb 0f0h,0f8h,0f4h,0fch,0f2h,0fah,0f6h,0feh,0f1h,0f9h,0f5h,0fdh,0f3h,0fbh,0f7h,0ffh	; 02f0  ................

; ======================================================================
; CODIGO 0x0300..0x030d  (13 bytes)
; ======================================================================


arranca:		; La pila, la pantalla y la vuelta principal
	di			;0300   ; sin interrupciones mientras: diez partituras
	ld sp,08b89h		;0301   ; diez partituras
	call prepara_la_maquina		;0304   ; memoria, pantalla e interrupciones
	ld sp,08b89h		;0307   ; diez partituras
	jp vuelta_principal		;030a   ; prepara el sonido, y a dar vueltas

; ----------------------------------------------------------------------
; DATOS restos_1: Restos de otro programa: 22 veces la misma direccion de tres
;   bytes
;   0x030d..0x034f  (66 bytes)
DATA_restos_1:
	defb 010h,000h,0feh,050h,003h,000h,0f6h,050h,003h,000h,0eeh,050h,003h,000h,0e6h,050h	; 030d  ...P...P...P...P
	defb 003h,000h,0deh,050h,003h,000h,0d6h,050h,003h,000h,0ceh,050h,003h,000h,0c6h,050h	; 031d  ...P...P...P...P
	defb 003h,000h,0beh,050h,003h,000h,0b6h,050h,003h,000h,0aeh,050h,003h,000h,0a6h,050h	; 032d  ...P...P...P...P
	defb 003h,000h,09eh,050h,003h,000h,096h,050h,003h,000h,08eh,050h,003h,000h,086h,050h	; 033d  ...P...P...P...P
	defb 003h,0c9h	; 034d

; ======================================================================
; CODIGO 0x034f..0x0a06  (1719 bytes)
; ======================================================================


arranque_vacio:		; No hace nada
	ret			;034f   ; vacia: aqui iria algo mas
teclas_de_los_menus:		; Los cursores, sin palanca
	xor a			;0350   ; A a cero, para si se juega con palanca
	ld (092a7h),a		;0351   ; guarda si se juega con palanca
	ld hl,057f0h		;0354   ; cuantas, y de cada una su numero y su bit
	ld (08650h),hl		;0357   ; guarda las teclas que valen ahora
	ret			;035a   ; fin de teclas_de_los_menus
teclas_del_juego:		; Las elegidas, o la palanca
	xor a			;035b   ; A a cero, para si se juega con palanca
	ld (092a7h),a		;035c   ; guarda si se juega con palanca
	ld a,(059b7h)		;035f   ; la marca de la palanca
	xor 025h		;0362   ; la marca de la palanca, con los bits de 0x25 del reves
	jr nz,teclas_del_juego_1		;0364   ; no: adelante, a 0x036B: cuantas, y de cada una su numero y su bit
	ld a,001h		;0366   ; 1, para si se juega con palanca
	ld (092a7h),a		;0368   ; guarda si se juega con palanca
teclas_del_juego_1:
	ld hl,057d1h		;036b   ; cuantas, y de cada una su numero y su bit
	ld (08650h),hl		;036e   ; guarda las teclas que valen ahora
	ret			;0371   ; fin de teclas_del_juego
empieza_la_musica:		; La del menu, con sus tres voces
	ld hl,(08c25h)		;0372   ; sus tres voces
	ld de,(08c27h)		;0375
	ld bc,(08c29h)		;0379
	call pon_musica		;037d   ; HL, DE y BC, las tres partituras
portada:		; Las letras de POOGABOO y los nombres
	call teclas_de_los_menus		;0380   ; los cursores, sin palanca
	call pinta_en_el_cuadro		;0383   ; desde ahora, y luego a la pantalla
	call ventana_de_la_portada		;0386   ; 256 por 96 puntos
	ld a,0a0h		;0389
	call borra_la_pantalla		;038b   ; todo, con el color A
	ld hl,00000h		;038e
	ld (0205ch),hl		;0391   ; guarda el control que hay que pintar
	ld hl,00040h		;0394
	ld (02032h),hl		;0397   ; guarda X de la ventana
	ld hl,00040h		;039a
	ld (02034h),hl		;039d   ; guarda Y de la ventana
	ld hl,0202dh		;03a0   ; marcas de la ventana
	set 7,(hl)		;03a3   ; pone el bit 7 de marcas de la ventana
	set 6,(hl)		;03a5   ; pone el bit 6 de marcas de la ventana
	call vacia_las_fichas		;03a7   ; todas
	ld de,00066h		;03aa
	ld hl,0004ah		;03ad
	ld bc,00900h		;03b0
portada_1:
	push hl			;03b3   ; guarda HL mientras llama a crea_una_ficha
	push de			;03b4   ; guarda DE mientras llama a crea_una_ficha
	push bc			;03b5   ; guarda BC mientras llama a crea_una_ficha
	ld a,005h		;03b6
	call crea_una_ficha		;03b8   ; del tipo A, en X = HL, Y = DE
	pop bc			;03bb   ; BC otra vez: postura
	ld (ix+00ah),c		;03bc   ; guarda postura
	inc c			;03bf
	pop de			;03c0   ; DE otra vez, como en 0x03B4
	ld hl,0000eh		;03c1   ; 0x000E: a lo que se suma
	add hl,de			;03c4   ; 0x000E: a lo que se suma + DE
	ex de,hl			;03c5   ; HL pasa a DE, y al reves
	pop hl			;03c6   ; HL otra vez: marcas de como se pinta
	djnz portada_1		;03c7   ; repite desde 0x03B3, B vueltas: del tipo A, en X = HL, Y = DE
	ld hl,02052h		;03c9   ; marcas de como se pinta
	set 2,(hl)		;03cc   ; pone el bit 2 de marcas de como se pinta
	ld iy,0596dh		;03ce   ; la de los nombres y la del menu
	ld hl,(05867h)		;03d2
	call escribe		;03d5   ; el texto HL en la ventana IY
	call espera_a_soltar		;03d8   ; hasta que no hay nada pulsado
	call reloj_a_cero		;03db   ; los segundos que cuentan las esperas
	xor a			;03de   ; A a cero, para si las letras del titulo ya estan en su sitio
	ld (08e32h),a		;03df   ; guarda si las letras del titulo ya estan en su sitio
	call sigue_en_la_proxima		;03e2   ; deja apuntado por donde seguir, y se va
	ld a,(092a6h)		;03e5   ; las teclas pulsadas
	bit 4,a		;03e8   ; bit 4 de las teclas pulsadas?
	jp nz,pide_la_clave		;03ea   ; si: si no se ha acertado ya
	ld a,(08e32h)		;03ed   ; si las letras del titulo ya estan en su sitio
	or a			;03f0   ; si las letras del titulo ya estan en su sitio: es cero?
	jr z,portada_espera		;03f1   ; si: nueve segundos, y pasa al menu
	ld hl,071e8h		;03f3   ; el de la portada, y su color
	ld c,056h		;03f6
	ld b,048h		;03f8
	call pinta_dibujo		;03fa   ; el HL, en X = C, Y = B
	call pinta_en_la_pantalla		;03fd   ; desde ahora, sin pasar por el cuadro
	call sigue_en_la_proxima		;0400   ; deja apuntado por donde seguir, y se va
	ld a,(092a6h)		;0403   ; las teclas pulsadas
	bit 4,a		;0406   ; bit 4 de las teclas pulsadas?
	jp nz,pide_la_clave		;0408   ; si: si no se ha acertado ya
	or a			;040b   ; las teclas pulsadas: es cero?
	jp nz,menu_principal		;040c   ; no: jugar, teclado o palanca, uno o dos, y las teclas
portada_espera:		; Nueve segundos, y pasa al menu
	ld a,(08624h)		;040f   ; los segundos que pasan
	cp 023h		;0412   ; los segundos que pasan: 0x23?
	jr nc,menu_principal		;0414   ; no: jugar, teclado o palanca, uno o dos, y las teclas
	ret			;0416   ; fin de portada_espera
menu_principal:		; Jugar, teclado o palanca, uno o dos, y las teclas
	call pinta_en_la_pantalla		;0417   ; desde ahora, sin pasar por el cuadro
	call pinta_el_menu		;041a   ; el cuadro y sus opciones
	call sigue_en_la_proxima		;041d   ; deja apuntado por donde seguir, y se va
	ld a,(092a6h)		;0420   ; las teclas pulsadas
	or a			;0423   ; las teclas pulsadas: es cero?
	jr z,menu_principal_1		;0424   ; si: adelante, a 0x042A: los segundos que pasan
	xor a			;0426   ; A a cero, para los segundos que pasan
	ld (08624h),a		;0427   ; guarda los segundos que pasan
menu_principal_1:
	ld a,(08624h)		;042a   ; los segundos que pasan
	cp 023h		;042d   ; los segundos que pasan: 0x23?
	jp nc,empieza_la_demostracion		;042f   ; no: con las pulsaciones grabadas
	ld ix,0589dh		;0432   ; seis opciones
	call mueve_por_el_menu		;0436   ; acarreo si se pulsa disparo
	ret nc			;0439   ; sale de menu_principal si mueve_por_el_menu vuelve con NC
	xor a			;043a   ; A a cero, para los segundos que pasan
	ld (08624h),a		;043b   ; guarda los segundos que pasan
	ld a,(ix+009h)		;043e   ; la elegida
	cp 000h		;0441   ; la elegida: 0?
	jp z,pide_la_clave		;0443   ; si: si no se ha acertado ya
	cp 001h		;0446   ; la elegida: 1?
	jr z,elige_teclado		;0448   ; si: la marca, delante de teclado
	cp 002h		;044a   ; la elegida: 2?
	jr z,elige_palanca		;044c   ; si: la marca, delante de la palanca
	cp 003h		;044e   ; la elegida: 3?
	jr z,elige_uno		;0450   ; si: la marca, delante de un jugador
	cp 004h		;0452   ; la elegida: 4?
	jp z,elige_dos		;0454   ; si: la marca, delante de dos jugadores
	cp 005h		;0457   ; la elegida: 5?
	jr z,redefine_las_teclas		;0459   ; si: las siete, una a una
	ret			;045b   ; fin de menu_principal
redefine_las_teclas:		; Las siete, una a una
	ld ix,057d2h		;045c
	ld b,007h		;0460   ; 7 vueltas
redefine_las_teclas_1:
	push bc			;0462   ; guarda BC mientras llama a que_tecla y escribe
redefine_las_teclas_2:
	call que_tecla		;0463   ; el numero de la que se pulsa
	jr nz,redefine_las_teclas_2		;0466   ; no: atras, a 0x0463: de la que se pulsa
	ld iy,0596dh		;0468   ; la de los nombres y la del menu
	ld hl,(0586fh)		;046c
	call escribe		;046f   ; el texto HL en la ventana IY
	ld l,(ix+010h)		;0472   ; el nombre de la tecla
	ld h,(ix+011h)		;0475   ; el nombre, byte alto
	call escribe		;0478   ; el texto HL en la ventana IY
redefine_las_teclas_3:
	call que_tecla		;047b   ; el numero de la que se pulsa
	jr z,redefine_las_teclas_3		;047e   ; si: atras, a 0x047B: de la que se pulsa
	pop bc			;0480   ; BC otra vez: la tecla
	cp 03dh		;0481   ; 0x3D?
	jr z,redefine_las_teclas_4		;0483   ; si: adelante, a 0x048E: el cuadro y sus opciones
	ld (ix+000h),a		;0485   ; guarda la tecla
	inc ix		;0488   ; IX al byte siguiente
	inc ix		;048a   ; IX al byte siguiente
	djnz redefine_las_teclas_1		;048c   ; repite desde 0x0462, 7 vueltas: de la que se pulsa
redefine_las_teclas_4:
	call pinta_el_menu		;048e   ; el cuadro y sus opciones
	ld (ix+009h),000h		;0491
	ret			;0495   ; fin de redefine_las_teclas
elige_teclado:		; La marca, delante de teclado
	ld a,028h		;0496   ; 0x28, para la marca de la palanca
	ld (059b7h),a		;0498   ; guarda la marca de la palanca
	ld a,025h		;049b
	jr marca_el_mando		;049d   ; la otra se queda sin marca
elige_palanca:		; La marca, delante de la palanca
	ld a,025h		;049f   ; 0x25, para la marca de la palanca
	ld (059b7h),a		;04a1   ; guarda la marca de la palanca
	ld a,028h		;04a4   ; 0x28, para la marca del teclado
marca_el_mando:		; La otra se queda sin marca
	ld (059adh),a		;04a6   ; guarda la marca del teclado
	ld ix,0589dh		;04a9   ; seis opciones
	set 0,(ix+000h)		;04ad   ; pone el bit 0: marcas del control
	call pinta_el_menu		;04b1   ; el cuadro y sus opciones
	ret			;04b4   ; fin de marca_el_mando
elige_uno:		; La marca, delante de un jugador
	ld a,028h		;04b5   ; 0x28, para la marca de dos jugadores
	ld (059cfh),a		;04b7   ; guarda la marca de dos jugadores
	ld a,025h		;04ba
	jr marca_los_jugadores		;04bc   ; la otra se queda sin marca
elige_dos:		; La marca, delante de dos jugadores
	ld a,025h		;04be   ; 0x25, para la marca de dos jugadores
	ld (059cfh),a		;04c0   ; guarda la marca de dos jugadores
	ld a,028h		;04c3   ; 0x28, para la marca de un jugador
marca_los_jugadores:		; La otra se queda sin marca
	ld (059c3h),a		;04c5   ; guarda la marca de un jugador
	ld ix,0589dh		;04c8   ; seis opciones
	set 0,(ix+000h)		;04cc   ; pone el bit 0: marcas del control
	call pinta_el_menu		;04d0   ; el cuadro y sus opciones
	ret			;04d3   ; fin de marca_los_jugadores
pinta_el_menu:		; El cuadro y sus opciones
	ld ix,0589dh		;04d4   ; seis opciones
	ld (0205ch),ix		;04d8   ; guarda el control que hay que pintar
	set 0,(ix+000h)		;04dc   ; pone el bit 0: marcas del control
	ld iy,0596dh		;04e0   ; la de los nombres y la del menu
	ld hl,(05865h)		;04e4
	call escribe		;04e7   ; el texto HL en la ventana IY
	call espera_a_soltar		;04ea   ; hasta que no hay nada pulsado
	jp reloj_a_cero		;04ed   ; los segundos que cuentan las esperas
empieza_la_demostracion:		; Con las pulsaciones grabadas
	ld a,001h		;04f0   ; 1, para si es la demostracion
	ld (08e34h),a		;04f2   ; guarda si es la demostracion
	ld hl,00b48h		;04f5   ; de dos en dos
	ld bc,001ffh		;04f8
	call reproduce		;04fb   ; las teclas grabadas en HL
	jr partida_nueva		;04fe   ; cuatro pulgas, cero puntos y el hoyo 1
pide_la_clave:		; Si no se ha acertado ya
	xor a			;0500   ; A a cero, para si es la demostracion
	ld (08e34h),a		;0501   ; guarda si es la demostracion
	ld a,(08e33h)		;0504   ; si la clave ya se ha acertado
	or a			;0507   ; si la clave ya se ha acertado: es cero?
	jr nz,mira_si_son_dos		;0508   ; no: lo dice la marca del menu
	call inventa_la_clave		;050a   ; pagina, linea y columna al azar, y su respuesta
	ld a,0a0h		;050d
	call borra_la_pantalla		;050f   ; todo, con el color A
	ld iy,05962h		;0512   ; la de la clasificacion y la de la clave
	ld hl,(05871h)		;0516
	call escribe		;0519   ; el texto HL en la ventana IY
	call espera_a_soltar		;051c   ; hasta que no hay nada pulsado
	ld ix,00b31h		;051f   ; donde estan, lo que ocupa cada una, su tamanio y su cursor
	call elige_las_letras		;0523   ; las pequenias o las griegas
	ld ix,00a8fh		;0526   ; la casilla de la clave
	call empieza_a_escribir		;052a   ; prepara la casilla del nombre o de la clave
	call pinta_en_la_pantalla		;052d   ; desde ahora, sin pasar por el cuadro
	call sigue_en_la_proxima		;0530   ; deja apuntado por donde seguir, y se va
	ld ix,00a8fh		;0533   ; la casilla de la clave
	call escribe_en_la_casilla		;0537   ; con las direcciones
	ret nc			;053a   ; sale de pide_la_clave si escribe_en_la_casilla vuelve con NC
	ld ix,00b38h		;053b   ; donde estan, lo que ocupa cada una, su tamanio y su cursor
	call elige_las_letras		;053f   ; las pequenias o las griegas
	call mira_la_clave		;0542   ; Z si las cuatro letras son las buenas
	jr z,clave_acertada		;0545   ; si: no se vuelve a pedir
	ld iy,05962h		;0547   ; la de la clasificacion y la de la clave
	ld hl,(05873h)		;054b
	call escribe		;054e   ; el texto HL en la ventana IY
	call reloj_a_cero		;0551   ; los segundos que cuentan las esperas
	call sigue_en_la_proxima		;0554   ; deja apuntado por donde seguir, y se va
	ld a,(08624h)		;0557   ; los segundos que pasan
	cp 00ah		;055a   ; los segundos que pasan: 0x0A?
	ret c			;055c   ; sale de pide_la_clave si es menor (los segundos que pasan)
	jp nc,portada		;055d   ; no: las letras de POOGABOO y los nombres
clave_acertada:		; No se vuelve a pedir
	ld a,001h		;0560   ; 1, para si la clave ya se ha acertado
	ld (08e33h),a		;0562   ; guarda si la clave ya se ha acertado
mira_si_son_dos:		; Lo dice la marca del menu
	xor a			;0565   ; A a cero, para si queda otro jugador
	ld (08e37h),a		;0566   ; guarda si queda otro jugador
	ld a,(059cfh)		;0569   ; la marca de dos jugadores
	xor 025h		;056c   ; la marca de dos jugadores, con los bits de 0x25 del reves
	jr nz,partida_nueva		;056e   ; no: cuatro pulgas, cero puntos y el hoyo 1
	ld a,001h		;0570   ; 1, para si queda otro jugador
	ld (08e37h),a		;0572   ; guarda si queda otro jugador
partida_nueva:		; Cuatro pulgas, cero puntos y el hoyo 1
	call espera_a_soltar		;0575   ; hasta que no hay nada pulsado
	ld hl,0007bh		;0578
	ld (08e5dh),hl		;057b   ; guarda la semilla del azar
	ld iy,05817h		;057e   ; las que quedan
	ld (iy+00ch),004h		;0582   ; cuantos hay: 4
	ld iy,05842h		;0586   ; los puntos
	call cifras_a_cero		;058a   ; las seis de la ficha IY
	xor a			;058d   ; A a cero, para el hoyo, de 0 a 8
	ld (08e35h),a		;058e   ; guarda el hoyo, de 0 a 8
	ld a,0a0h		;0591   ; 0xA0, para el color del hoyo
	ld (02a5eh),a		;0593   ; guarda el color del hoyo
	ld hl,00100h		;0596
	ld (0587bh),hl		;0599   ; guarda el numero del hoyo, en cifras
	ld a,(08e37h)		;059c   ; si queda otro jugador
	or a			;059f   ; si queda otro jugador: es cero?
	jr z,prepara_el_hoyo		;05a0   ; si: sus datos y su cartel
	call marcador_del_hoyo		;05a2   ; el tiempo, las moscas y el numero
	ld a,002h		;05a5   ; 2, para el numero del jugador, en su texto
	ld (05b6fh),a		;05a7   ; guarda el numero del jugador, en su texto
	call guarda_al_jugador		;05aa   ; sus datos, al sitio del otro
	ld a,001h		;05ad   ; 1, para el numero del jugador, en su texto
	ld (05b6fh),a		;05af   ; guarda el numero del jugador, en su texto
prepara_el_hoyo:		; Sus datos y su cartel
	call marcador_del_hoyo		;05b2   ; el tiempo, las moscas y el numero
	jr cartel_de_preparado		;05b5   ; tres segundos, o disparo
el_mismo_hoyo:		; Tras perder una pulga
	ld a,(08e35h)		;05b7   ; el hoyo, de 0 a 8
	call datos_del_hoyo		;05ba   ; el mapa, el alto y los topes de la ventana
cartel_de_preparado:		; Tres segundos, o disparo
	call pinta_en_la_pantalla		;05bd   ; desde ahora, sin pasar por el cuadro
	ld hl,00000h		;05c0
	ld (0205ch),hl		;05c3   ; guarda el control que hay que pintar
	ld a,0a0h		;05c6
	call borra_la_pantalla		;05c8   ; todo, con el color A
	ld iy,0598ah		;05cb   ; la de los carteles cortos
	ld hl,(0586bh)		;05cf
	call escribe		;05d2   ; el texto HL en la ventana IY
	ld hl,00000h		;05d5
	ld (08e5fh),hl		;05d8   ; guarda las vueltas desde que se puso a cero
	call sigue_en_la_proxima		;05db   ; deja apuntado por donde seguir, y se va
	ld hl,(08e5fh)		;05de   ; las vueltas desde que se puso a cero
	ld bc,0012ch		;05e1
	call compara		;05e4   ; acarreo si HL es menor que BC
	ret c			;05e7   ; sale de cartel_de_preparado si compara vuelve con C
	call pinta_en_el_cuadro		;05e8   ; desde ahora, y luego a la pantalla
	ld hl,0202dh		;05eb   ; marcas de la ventana
	res 7,(hl)		;05ee   ; quita el bit 7 de marcas de la ventana
	res 6,(hl)		;05f0   ; quita el bit 6 de marcas de la ventana
	ld a,0a0h		;05f2
	call borra_la_pantalla		;05f4   ; todo, con el color A
empieza_a_jugar:		; Las fichas, la ventana y el marcador
	call ventana_del_juego		;05f7   ; 208 por 176 puntos
	call calla		;05fa   ; los tres canales
	call vacia_las_fichas		;05fd   ; todas
	call ventana_en_la_pulga		;0600   ; en medio, sin pasarse
	call pon_la_pulga		;0603   ; la ficha 0, del tipo 0
	call pon_al_pterodactilo		;0606   ; en la esquina mas lejana, y dormido
	call pon_las_moscas		;0609   ; dieciseis, cuatro en cada esquina
	ld hl,0588bh		;060c   ; los ocho controles que cuelgan de el
	ld (0205ch),hl		;060f   ; guarda el control que hay que pintar
	call que_se_pinten		;0612   ; marca HL y los que cuelgan de el
	xor a			;0615   ; A a cero, para si se juega
	ld (08623h),a		;0616   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	call teclas_del_juego		;0619   ; las elegidas, o la palanca
	call sigue_en_la_proxima		;061c   ; deja apuntado por donde seguir, y se va
	call mira_si_abandona		;061f   ; la tecla BS
	jp nz,fin_del_juego		;0622   ; no: el cartel, y la clasificacion
	ld a,(08623h)		;0625   ; si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	or a			;0628   ; si se juega: es cero?
	jr z,mueve_la_ventana_a_mano		;0629   ; si: con RETURN y una direccion se mira alrededor
	cp 002h		;062b   ; si se juega: 2?
	jp z,hoyo_acabado		;062d   ; si: el siguiente, y la bonificacion
	jp pulga_perdida		;0630   ; espera a que acabe, y al otro jugador si lo hay
mueve_la_ventana_a_mano:		; Con RETURN y una direccion se mira alrededor
	call pausa		;0633   ; hasta que se vuelve a pulsar
	ld a,(092a6h)		;0636   ; las teclas pulsadas
	bit 5,a		;0639   ; bit 5 de las teclas pulsadas?
	ret z			;063b   ; sale de mueve_la_ventana_a_mano si es cero: las teclas pulsadas
	bit 3,a		;063c   ; bit 3 de las teclas pulsadas?
	call nz,ventana_a_la_derecha		;063e   ; ocho puntos
	ld a,(092a6h)		;0641   ; las teclas pulsadas
	bit 2,a		;0644   ; bit 2 de las teclas pulsadas?
	call nz,ventana_a_la_izquierda		;0646   ; ocho puntos
	ld a,(092a6h)		;0649   ; las teclas pulsadas
	bit 0,a		;064c   ; bit 0 de las teclas pulsadas?
	call nz,ventana_arriba		;064e   ; ocho puntos
	ld a,(092a6h)		;0651   ; las teclas pulsadas
	bit 1,a		;0654   ; bit 1 de las teclas pulsadas?
	call nz,ventana_abajo		;0656   ; ocho puntos
	xor a			;0659   ; A a cero, para las teclas pulsadas
	ld (092a6h),a		;065a   ; guarda las teclas pulsadas
	ret			;065d   ; fin de mueve_la_ventana_a_mano
pausa:		; Hasta que se vuelve a pulsar
	ld a,(092a6h)		;065e   ; las teclas pulsadas
	bit 6,a		;0661   ; bit 6 de las teclas pulsadas?
	ret z			;0663   ; sale de pausa si es cero: las teclas pulsadas
	ld a,001h		;0664   ; 1, para si se juega
	ld (08623h),a		;0666   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	call espera_a_soltar		;0669   ; hasta que no hay nada pulsado
pausa_1:
	call lee_los_mandos		;066c   ; teclas, y palanca si se ha elegido
	ld a,(092a6h)		;066f   ; las teclas pulsadas
	bit 6,a		;0672   ; bit 6 de las teclas pulsadas?
	jr z,pausa_1		;0674   ; no: atras, a 0x066C: teclas, y palanca si se ha elegido
	call espera_a_soltar		;0676   ; hasta que no hay nada pulsado
	xor a			;0679   ; A a cero, para si se juega
	ld (08623h),a		;067a   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ret			;067d   ; fin de pausa
ventana_con_la_pulga:		; La ventana la sigue cuando se acerca a un borde
	ld ix,(08e4eh)		;067e   ; la ficha de la pulga
	ld l,(ix+006h)		;0682   ; X
	ld h,(ix+007h)		;0685   ; X, byte alto
	ld de,(02032h)		;0688   ; X de la ventana
	or a			;068c   ; sin acarreo, para restar bien
	sbc hl,de		;068d   ; HL - X de la ventana
	ld bc,00050h		;068f
	call compara		;0692   ; acarreo si HL es menor que BC
	jr nc,ventana_con_la_pulga_1		;0695   ; no: adelante, a 0x069C: acarreo si HL es menor que BC
	call ventana_a_la_izquierda		;0697   ; ocho puntos
	jr ventana_con_la_pulga_2		;069a   ; adelante, a 0x06A5: Y
ventana_con_la_pulga_1:
	ld bc,00070h		;069c
	call compara		;069f   ; acarreo si HL es menor que BC
	call nc,ventana_a_la_derecha		;06a2   ; ocho puntos
ventana_con_la_pulga_2:
	ld l,(ix+004h)		;06a5   ; Y
	ld h,(ix+005h)		;06a8   ; Y, byte alto
	ld de,(02034h)		;06ab   ; Y de la ventana
	or a			;06af   ; sin acarreo, para restar bien
	sbc hl,de		;06b0   ; HL - Y de la ventana
	ld bc,00040h		;06b2
	call compara		;06b5   ; acarreo si HL es menor que BC
	jr nc,ventana_con_la_pulga_3		;06b8   ; no: adelante, a 0x06BD: acarreo si HL es menor que BC
	jp ventana_arriba		;06ba   ; ocho puntos
ventana_con_la_pulga_3:
	ld bc,00060h		;06bd
	call compara		;06c0   ; acarreo si HL es menor que BC
	jp nc,ventana_abajo		;06c3   ; no: ocho puntos
	ret			;06c6   ; fin de ventana_con_la_pulga
marcador_del_hoyo:		; El tiempo, las moscas y el numero
	ld a,(02a5eh)		;06c7   ; el color del hoyo
	call borra_la_pantalla		;06ca   ; todo, con el color A
	ld a,(08e35h)		;06cd   ; el hoyo, de 0 a 8
	call datos_del_hoyo		;06d0   ; el mapa, el alto y los topes de la ventana
	ld a,001h		;06d3   ; 1, para si se juega
	ld (08623h),a		;06d5   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ld e,(ix+016h)		;06d8   ; el tiempo: segundos
	ld d,(ix+017h)		;06db   ; el tiempo: minutos
	call pon_el_tiempo		;06de   ; DE, minutos y segundos
	call guarda_donde_sale		;06e1   ; la entrada del hoyo
	ld iy,057ffh		;06e4   ; la barra del salto
	ld a,008h		;06e8
	call pon_cuantos		;06ea   ; A, en la fila IY
	ld iy,05827h		;06ed   ; las cogidas
	ld a,01ch		;06f1
	call pon_cuantos		;06f3   ; A, en la fila IY
	ret			;06f6   ; fin de marcador_del_hoyo
guarda_donde_sale:		; La entrada del hoyo
	ld ix,(04473h)		;06f7   ; el hoyo que se juega
	ld e,(ix+002h)		;06fb   ; X de la entrada
	ld d,(ix+003h)		;06fe   ; X de la entrada, byte alto
	ld l,(ix+004h)		;0701   ; Y de la entrada
	ld h,(ix+005h)		;0704   ; Y de la entrada, byte alto
	ld (08e58h),de		;0707   ; guarda X desde donde salto la pulga, o de la entrada
	ld (08e5ah),hl		;070b   ; guarda Y desde donde salto la pulga, o de la entrada
	ret			;070e   ; fin de guarda_donde_sale
ventana_a_la_derecha:		; Ocho puntos
	ld de,00008h		;070f
	jr corre_la_ventana_de_lado		;0712   ; DE puntos, sin pasarse
ventana_a_la_izquierda:		; Ocho puntos
	ld de,0fff8h		;0714
corre_la_ventana_de_lado:		; DE puntos, sin pasarse
	ld hl,(02032h)		;0717   ; X de la ventana
	ld bc,(02044h)		;071a   ; lo maximo de X de la ventana
	call suma_sin_pasarse		;071e   ; HL mas DE, entre cero y BC
	ld (02032h),hl		;0721   ; guarda X de la ventana
	ret			;0724   ; fin de corre_la_ventana_de_lado
ventana_arriba:		; Ocho puntos
	ld de,0fff8h		;0725
	jr corre_la_ventana_a_lo_alto		;0728   ; DE puntos, sin pasarse
ventana_abajo:		; Ocho puntos
	ld de,00008h		;072a
corre_la_ventana_a_lo_alto:		; DE puntos, sin pasarse
	ld hl,(02034h)		;072d   ; Y de la ventana
	ld bc,(02046h)		;0730   ; lo maximo de Y de la ventana
	call suma_sin_pasarse		;0734   ; HL mas DE, entre cero y BC
	ld (02034h),hl		;0737   ; guarda Y de la ventana
	ret			;073a   ; fin de corre_la_ventana_a_lo_alto
suma_sin_pasarse:		; HL mas DE, entre cero y BC
	add hl,de			;073b   ; HL + DE
	bit 7,h		;073c   ; bit 7 de H?
	jr z,suma_sin_pasarse_1		;073e   ; no: adelante, a 0x0743: acarreo si HL es menor que BC
	ld hl,00000h		;0740
suma_sin_pasarse_1:
	call compara		;0743   ; acarreo si HL es menor que BC
	ret c			;0746   ; sale de suma_sin_pasarse si compara vuelve con C
	ld l,c			;0747
	ld h,b			;0748
	ret			;0749   ; fin de suma_sin_pasarse
pulga_perdida:		; Espera a que acabe, y al otro jugador si lo hay
	call sigue_en_la_proxima		;074a   ; deja apuntado por donde seguir, y se va
	call ventana_con_la_pulga		;074d   ; la ventana la sigue cuando se acerca a un borde
	ld a,(08623h)		;0750   ; si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	or a			;0753   ; si se juega: es cero?
	jr nz,pulga_perdida_1		;0754   ; no: adelante, a 0x0768
	ld a,001h		;0756   ; 1, para si se juega
	ld (08623h),a		;0758   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	call pinta_en_la_pantalla		;075b   ; desde ahora, sin pasar por el cuadro
	ld a,(08e37h)		;075e   ; si queda otro jugador
	or a			;0761   ; si queda otro jugador: es cero?
	jp z,el_mismo_hoyo		;0762   ; si: tras perder una pulga
	jp cambia_de_jugador		;0765   ; se cambian los datos de uno por los del otro
pulga_perdida_1:
	cp 001h		;0768   ; si se juega: 1?
	jp z,fin_del_juego		;076a   ; si: el cartel, y la clasificacion
	ret			;076d   ; fin de pulga_perdida
hoyo_acabado:		; El siguiente, y la bonificacion
	ld a,(08e35h)		;076e   ; el hoyo, de 0 a 8
	inc a			;0771   ; el hoyo, de 0 a 8 + 1
	cp 009h		;0772   ; el hoyo, de 0 a 8: 9?
	jr c,pon_el_hoyo		;0774   ; si: su color, su numero y el cartel de la bonificacion
	xor a			;0776   ; A a cero, para el hoyo, de 0 a 8
pon_el_hoyo:		; Su color, su numero y el cartel de la bonificacion
	ld (08e35h),a		;0777   ; guarda el hoyo, de 0 a 8
	push bc			;077a   ; guarda BC: hace falta para otra cosa (uno por hoyo)
	ld hl,00b3fh		;077b   ; uno por hoyo
	ld c,a			;077e   ; el hoyo, de 0 a 8, a C
	ld b,000h		;077f   ; B a cero: solo cuenta C
	add hl,bc			;0781   ; uno por hoyo + BC
	ld a,(hl)			;0782   ; lee uno por hoyo
	ld (02a5eh),a		;0783   ; guarda el color del hoyo
	ld a,00ah		;0786   ; 0x0A, a comparar con uno por hoyo, byte alto
	pop bc			;0788   ; BC otra vez: del hoyo, en cifras
	ld hl,(0587bh)		;0789   ; el numero del hoyo, en cifras
	inc h			;078c   ; el numero del hoyo, en cifras, byte alto + 1
	cp h			;078d   ; 0x0A, contra el numero del hoyo, en cifras, byte alto
	jr nz,cartel_de_bonificacion		;078e   ; no: las moscas por el tiempo que queda
	ld h,000h		;0790
	inc l			;0792
	cp l			;0793   ; 0x0A, contra L
	jr nz,cartel_de_bonificacion		;0794   ; no: las moscas por el tiempo que queda
	ld l,000h		;0796
cartel_de_bonificacion:		; Las moscas por el tiempo que queda
	ld (0587bh),hl		;0798   ; guarda el numero del hoyo, en cifras
	call pinta_en_la_pantalla		;079b   ; desde ahora, sin pasar por el cuadro
	ld iy,0598ah		;079e   ; la de los carteles cortos
	ld hl,(05869h)		;07a2
	call escribe		;07a5   ; el texto HL en la ventana IY
	ld hl,00000h		;07a8
	ld (08e5fh),hl		;07ab   ; guarda las vueltas desde que se puso a cero
	call sigue_en_la_proxima		;07ae   ; deja apuntado por donde seguir, y se va
	call baja_el_tiempo		;07b1   ; acarreo si ya estaba a cero
	jr nc,suma_una_tanda		;07b4   ; no: las moscas cogidas, por cada segundo
	ld hl,(08e5fh)		;07b6   ; las vueltas desde que se puso a cero
	ld bc,0012ch		;07b9
	call compara		;07bc   ; acarreo si HL es menor que BC
	jp nc,prepara_el_hoyo		;07bf   ; no: sus datos y su cartel
	ret			;07c2   ; fin de cartel_de_bonificacion
suma_una_tanda:		; Las moscas cogidas, por cada segundo
	ld iy,05827h		;07c3   ; las cogidas
	ld a,(iy+00ch)		;07c7   ; cuantos hay
	cp 00ah		;07ca   ; cuantos hay: 0x0A?
	jr c,suma_una_tanda_3		;07cc   ; si: adelante, a 0x07E2: los puntos
	sub 00ah		;07ce   ; cuantos hay - 0x0A
	cp 00ah		;07d0   ; cuantos hay: 0x0A?
	jr c,suma_una_tanda_2		;07d2   ; si: adelante, a 0x07E0: los puntos
	sub 00ah		;07d4   ; cuantos hay - 0x0A
	cp 00ah		;07d6   ; cuantos hay: 0x0A?
	jr c,suma_una_tanda_1		;07d8   ; si: adelante, a 0x07DE: los puntos
	sub 00ah		;07da   ; cuantos hay - 0x0A
	add a,010h		;07dc   ; cuantos hay + 0x10
suma_una_tanda_1:
	add a,010h		;07de   ; cuantos hay + 0x10
suma_una_tanda_2:
	add a,010h		;07e0   ; cuantos hay + 0x10
suma_una_tanda_3:
	ld e,a			;07e2   ; cuantos hay, a E
	ld d,000h		;07e3
	ld iy,05842h		;07e5   ; los puntos
	call suma_puntos		;07e9   ; DE puntos
	ld hl,(08b97h)		;07ec
	call pon_efecto		;07ef   ; HL, en el primer canal libre
	ret			;07f2   ; fin de suma_una_tanda
fin_del_juego:		; El cartel, y la clasificacion
	call teclas_de_los_menus		;07f3   ; los cursores, sin palanca
	call pinta_en_la_pantalla		;07f6   ; desde ahora, sin pasar por el cuadro
	ld hl,00000h		;07f9
	ld (0205ch),hl		;07fc   ; guarda el control que hay que pintar
	call acaba_la_grabacion		;07ff   ; Y con ella, la partida
	ld a,0a0h		;0802
	call borra_la_pantalla		;0804   ; todo, con el color A
	ld iy,0598ah		;0807   ; la de los carteles cortos
	ld hl,(0586dh)		;080b
	call escribe		;080e   ; el texto HL en la ventana IY
	call reloj_a_cero		;0811   ; los segundos que cuentan las esperas
	call espera_a_soltar		;0814   ; hasta que no hay nada pulsado
	call sigue_en_la_proxima		;0817   ; deja apuntado por donde seguir, y se va
	ld a,(08e62h)		;081a   ; las teclas recien pulsadas
	or a			;081d   ; las teclas recien pulsadas: es cero?
	jr nz,fin_del_juego_1		;081e   ; no: adelante, a 0x0826: hasta que no hay nada pulsado
	ld a,(08624h)		;0820   ; los segundos que pasan
	cp 00ah		;0823   ; los segundos que pasan: 0x0A?
	ret c			;0825   ; sale de fin_del_juego si es menor (los segundos que pasan)
fin_del_juego_1:
	call espera_a_soltar		;0826   ; hasta que no hay nada pulsado
	xor a			;0829   ; A a cero, para si se escribe el nombre
	ld (08e36h),a		;082a   ; guarda si se escribe el nombre
	ld a,(08e34h)		;082d   ; si es la demostracion
	or a			;0830   ; si es la demostracion: es cero?
	jr nz,a_la_clasificacion		;0831   ; no: la ensenia, con el nombre si se entra en ella
	ld de,0587eh		;0833   ; los puntos, en cifras
	call entra_en_la_clasificacion		;0836   ; acarreo si los puntos dan para un puesto
a_la_clasificacion:		; La ensenia, con el nombre si se entra en ella
	push af			;0839   ; guarda A y banderas mientras llama a pinta_la_clasificacion
	call pinta_la_clasificacion		;083a   ; el cuadro y los ocho puestos
	pop af			;083d   ; A y banderas otra vez: el puesto A, en blanco, y a escribir
	jr nc,en_la_clasificacion		;083e   ; no: escribe el nombre, o espera
	call pide_el_nombre		;0840   ; el puesto A, en blanco, y a escribir
	ld a,001h		;0843   ; 1, para si se escribe el nombre
	ld (08e36h),a		;0845   ; guarda si se escribe el nombre
en_la_clasificacion:		; Escribe el nombre, o espera
	call sigue_en_la_proxima		;0848   ; deja apuntado por donde seguir, y se va
	ld a,(08e36h)		;084b   ; si se escribe el nombre
	or a			;084e   ; si se escribe el nombre: es cero?
	jr z,sigue_el_otro		;084f   ; si: si son dos, juega el que queda
	ld ix,00a83h		;0851   ; la casilla del nombre
	call escribe_en_la_casilla		;0855   ; con las direcciones
	ret nc			;0858   ; sale de en_la_clasificacion si escribe_en_la_casilla vuelve con NC
	xor a			;0859   ; A a cero, para si se escribe el nombre
	ld (08e36h),a		;085a   ; guarda si se escribe el nombre
	call pinta_la_clasificacion		;085d   ; el cuadro y los ocho puestos
	jp reloj_a_cero		;0860   ; los segundos que cuentan las esperas
sigue_el_otro:		; Si son dos, juega el que queda
	ld a,(08e37h)		;0863   ; si queda otro jugador
	or a			;0866   ; si queda otro jugador: es cero?
	jr z,sigue_el_otro_1		;0867   ; si: adelante, a 0x0870: las teclas pulsadas
	xor a			;0869   ; A a cero, para si queda otro jugador
	ld (08e37h),a		;086a   ; guarda si queda otro jugador
	jp cambia_de_jugador		;086d   ; se cambian los datos de uno por los del otro
sigue_el_otro_1:
	ld a,(092a6h)		;0870   ; las teclas pulsadas
	or a			;0873   ; las teclas pulsadas: es cero?
	jr nz,sigue_el_otro_2		;0874   ; no: adelante, a 0x087C: la del menu, con sus tres voces
	ld a,(08624h)		;0876   ; los segundos que pasan
	cp 01eh		;0879   ; los segundos que pasan: 0x1E?
	ret c			;087b   ; sale de sigue_el_otro si es menor (los segundos que pasan)
sigue_el_otro_2:
	jp empieza_la_musica		;087c   ; la del menu, con sus tres voces
cambia_de_jugador:		; Se cambian los datos de uno por los del otro
	ld a,004h		;087f   ; 4, para si se juega
	ld (08623h),a		;0881   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ld ix,(08e4eh)		;0884   ; la ficha de la pulga
	ld (ix+000h),000h		;0888   ; marcas, a cero
	call cambia_los_jugadores		;088c   ; los del que juega por los del otro
	jp el_mismo_hoyo		;088f   ; tras perder una pulga
guarda_al_jugador:		; Sus datos, al sitio del otro
	ld de,08e38h		;0892   ; los datos del jugador que espera
	ld hl,08e35h		;0895   ; el hoyo, de 0 a 8
	ld bc,00001h		;0898   ; 1 bytes
	ldir		;089b   ; copia el hoyo, de 0 a 8 en: los datos del jugador que espera
	ld hl,05b6fh		;089d   ; el numero del jugador, en su texto
	ld bc,00001h		;08a0   ; 1 bytes
	ldir		;08a3   ; copia el numero del jugador, en su texto en: los datos del jugador que espera
	ld hl,05823h		;08a5   ; cuantas pulgas quedan
	ld bc,00001h		;08a8   ; 1 bytes
	ldir		;08ab   ; copia cuantas pulgas quedan en: los datos del jugador que espera
	ld hl,05833h		;08ad   ; cuantas moscas se han cogido
	ld bc,00001h		;08b0   ; 1 bytes
	ldir		;08b3   ; copia cuantas moscas se han cogido en: los datos del jugador que espera
	ld hl,05885h		;08b5   ; los minutos, en cifras
	ld bc,00005h		;08b8   ; 5 bytes
	ldir		;08bb   ; copia los minutos, en cifras en: los datos del jugador que espera
	ld hl,0587eh		;08bd   ; los puntos, en cifras
	ld bc,00006h		;08c0   ; 6 bytes
	ldir		;08c3   ; copia los puntos, en cifras en: los datos del jugador que espera
	ld hl,08e58h		;08c5   ; X desde donde salto la pulga, o de la entrada
	ld bc,00004h		;08c8   ; 4 bytes
	ldir		;08cb   ; copia X desde donde salto la pulga en: los datos del jugador que espera
	ld hl,0587bh		;08cd   ; el numero del hoyo, en cifras
	ld bc,00002h		;08d0   ; 2 bytes
	ldir		;08d3   ; copia el numero del hoyo, en cifras en: los datos del jugador que espera
	ret			;08d5   ; fin de guarda_al_jugador
cambia_los_jugadores:		; Los del que juega por los del otro
	ld hl,08e38h		;08d6   ; los datos del jugador que espera
	ld de,08e35h		;08d9   ; el hoyo, de 0 a 8
	call cambia_uno		;08dc   ; un byte
	ld de,05b6fh		;08df   ; el numero del jugador, en su texto
	call cambia_uno		;08e2   ; un byte
	ld de,05823h		;08e5   ; cuantas pulgas quedan
	call cambia_uno		;08e8   ; un byte
	ld de,05833h		;08eb   ; cuantas moscas se han cogido
	call cambia_uno		;08ee   ; un byte
	ld de,05885h		;08f1   ; los minutos, en cifras
	ld b,005h		;08f4   ; 5 vueltas
	call cambia_varios		;08f6   ; B bytes de DE por los de HL
	ld de,0587eh		;08f9   ; los puntos, en cifras
	ld b,006h		;08fc   ; 6 vueltas
	call cambia_varios		;08fe   ; B bytes de DE por los de HL
	ld de,08e58h		;0901   ; X desde donde salto la pulga, o de la entrada
	ld b,004h		;0904   ; 4 vueltas
	call cambia_varios		;0906   ; B bytes de DE por los de HL
	ld de,0587bh		;0909   ; el numero del hoyo, en cifras
	ld b,002h		;090c   ; 2 vueltas
	call cambia_varios		;090e   ; B bytes de DE por los de HL
	ret			;0911   ; fin de cambia_los_jugadores
cambia_uno:		; Un byte
	ld b,001h		;0912   ; 1 vueltas
cambia_varios:		; B bytes de DE por los de HL
	ld a,(de)			;0914   ; lee el byte que toca
	ld c,(hl)			;0915
	ex de,hl			;0916   ; HL pasa a DE, y al reves
	ld (de),a			;0917   ; lo guarda donde apunta DE
	ld (hl),c			;0918
	ex de,hl			;0919   ; HL pasa a DE, y al reves
	inc hl			;091a   ; HL al byte siguiente, para la proxima
	inc de			;091b   ; DE al byte siguiente, para la proxima
	djnz cambia_varios		;091c   ; repite desde 0x0914, 1 vueltas
	ret			;091e   ; fin de cambia_varios
datos_del_hoyo:		; El mapa, el alto y los topes de la ventana
	add a,a			;091f   ; dos bytes por hoyo
	ld e,a			;0920
	ld d,000h		;0921   ; D a cero: solo cuenta E
	ld ix,04475h		;0923   ; la cabecera de cada uno
	add ix,de		;0927   ; IX + DE
	ld l,(ix+000h)		;0929   ; su mapa
	ld h,(ix+001h)		;092c   ; su mapa, byte alto
	ld (04473h),hl		;092f   ; guarda el hoyo que se juega
	ld ix,(04473h)		;0932   ; el hoyo que se juega
	ld l,(ix+000h)		;0936   ; su mapa
	ld h,(ix+001h)		;0939   ; su mapa, byte alto
	ld (02048h),hl		;093c   ; guarda donde esta el mapa del hoyo
	ld l,(ix+018h)		;093f   ; el alto, en filas
	ld h,000h		;0942   ; H a cero, para multiplicar solo L
	ld (0203ah),hl		;0944   ; guarda el alto del hoyo, en filas
	ld b,005h		;0947   ; 5 vueltas
datos_del_hoyo_1:
	add hl,hl			;0949   ; HL x 2, y ya esta
	djnz datos_del_hoyo_1		;094a   ; repite desde 0x0949, 5 vueltas: el alto del hoyo, en puntos
	ld (02042h),hl		;094c   ; guarda el alto del hoyo, en puntos
	ld de,000b0h		;094f   ; 176: para restarlo
	or a			;0952   ; sin acarreo, para restar bien
	sbc hl,de		;0953   ; HL - 176: para restarlo
	ld (02046h),hl		;0955   ; guarda lo maximo de Y de la ventana
	ret			;0958   ; fin de datos_del_hoyo
ventana_en_la_pulga:		; En medio, sin pasarse
	ld hl,(08e58h)		;0959   ; X desde donde salto la pulga, o de la entrada
	ld bc,00058h		;095c   ; 88: para restarlo
	or a			;095f   ; sin acarreo, para restar bien
	sbc hl,bc		;0960   ; X desde donde salto la pulga - 88: para restarlo
	jr nc,ventana_en_la_pulga_1		;0962   ; no: adelante, a 0x0967: lo maximo de X de la ventana
	ld hl,00000h		;0964
ventana_en_la_pulga_1:
	ld bc,(02044h)		;0967   ; lo maximo de X de la ventana
	call compara		;096b   ; acarreo si HL es menor que BC
	jr c,ventana_en_la_pulga_2		;096e   ; si: adelante, a 0x0972: X de la ventana
	ld l,c			;0970
	ld h,b			;0971
ventana_en_la_pulga_2:
	ld (02032h),hl		;0972   ; guarda X de la ventana
	ld hl,(08e5ah)		;0975   ; Y desde donde salto la pulga, o de la entrada
	or a			;0978   ; sin acarreo
	ld bc,00050h		;0979   ; 80: para restarlo
	sbc hl,bc		;097c   ; Y desde donde salto la pulga - 80: para restarlo
	jr nc,ventana_en_la_pulga_3		;097e   ; no: adelante, a 0x0983: lo maximo de Y de la ventana
	ld hl,00000h		;0980
ventana_en_la_pulga_3:
	ld bc,(02046h)		;0983   ; lo maximo de Y de la ventana
	call compara		;0987   ; acarreo si HL es menor que BC
	jr c,ventana_en_la_pulga_4		;098a   ; si: adelante, a 0x098E: Y de la ventana
	ld l,c			;098c
	ld h,b			;098d
ventana_en_la_pulga_4:
	ld (02034h),hl		;098e   ; guarda Y de la ventana
	ret			;0991   ; fin de ventana_en_la_pulga
pon_la_pulga:		; La ficha 0, del tipo 0
	ld de,(08e58h)		;0992   ; X desde donde salto la pulga, o de la entrada
	ld hl,(08e5ah)		;0996   ; Y desde donde salto la pulga, o de la entrada
	ld a,000h		;0999
	call crea_una_ficha		;099b   ; del tipo A, en X = HL, Y = DE
	ld (08e4eh),ix		;099e   ; guarda la ficha de la pulga
	ld (02036h),ix		;09a2   ; guarda la ficha a la que sigue la ventana
	ret			;09a6   ; fin de pon_la_pulga
pon_al_pterodactilo:		; En la esquina mas lejana, y dormido
	ld a,002h		;09a7
	call crea_una_ficha		;09a9   ; del tipo A, en X = HL, Y = DE
	ld (08e50h),ix		;09ac   ; guarda la ficha del pterodactilo
	ld (ix+010h),01fh		;09b0   ; cuenta atras: 0x1F
	set 1,(ix+000h)		;09b4   ; pone la marca: animada
	ld iy,(08e4eh)		;09b8   ; la ficha de la pulga
	call a_otra_esquina		;09bc   ; la contraria a la de IY
	ret			;09bf   ; fin de pon_al_pterodactilo
pon_las_moscas:		; Dieciseis, cuatro en cada esquina
	ld b,010h		;09c0   ; 16 vueltas
	xor a			;09c2   ; A a cero, y sin acarreo
pon_las_moscas_1:
	push bc			;09c3   ; guarda BC mientras llama a crea_una_ficha y pon_en_la_esquina
	push af			;09c4   ; guarda A y banderas mientras llama a crea_una_ficha
	ld a,001h		;09c5
	call crea_una_ficha		;09c7   ; del tipo A, en X = HL, Y = DE
	pop af			;09ca   ; A y banderas otra vez: la A
	add a,004h		;09cb   ; A + 4
	and 00ch		;09cd   ; A: solo los bits de 0x0C
	push af			;09cf   ; guarda A y banderas mientras llama a pon_en_la_esquina
	call pon_en_la_esquina		;09d0   ; la A
	pop af			;09d3   ; A y banderas otra vez, como en 0x09CF
	pop bc			;09d4   ; BC otra vez, como en 0x09C3
	djnz pon_las_moscas_1		;09d5   ; repite desde 0x09C3, 16 vueltas: del tipo A, en X = HL, Y = DE
	ret			;09d7   ; fin de pon_las_moscas
pinta_la_clasificacion:		; El cuadro y los ocho puestos
	ld iy,05962h		;09d8   ; la de la clasificacion y la de la clave
	ld hl,(05863h)		;09dc   ; los nueve carteles
	call escribe		;09df   ; el texto HL en la ventana IY
	xor a			;09e2   ; A a cero, para el numero del puesto que se escribe
	ld (00a08h),a		;09e3   ; guarda el numero del puesto que se escribe
	ld ix,058d2h		;09e6   ; siete letras, cinco puntos y seis cifras
	ld b,008h		;09ea   ; 8 vueltas
pinta_la_clasificacion_1:
	push bc			;09ec   ; guarda BC mientras llama a escribe
	ld hl,00a08h		;09ed   ; el numero del puesto que se escribe
	inc (hl)			;09f0   ; el numero del puesto que se escribe + 1
	ld hl,00a06h		;09f1   ; la orden de color del texto de cada puesto
	call escribe		;09f4   ; el texto HL en la ventana IY
	push ix		;09f7   ; IX pasa a HL
	pop hl			;09f9   ; y ya esta en HL
	call escribe		;09fa   ; el texto HL en la ventana IY
	pop bc			;09fd   ; BC otra vez, como en 0x09EC
	ld de,00012h		;09fe   ; 18: para sumarlo
	add ix,de		;0a01   ; IX, 18 mas: a lo que sigue
	djnz pinta_la_clasificacion_1		;0a03   ; repite desde 0x09EC, 8 vueltas: del puesto que se escribe
	ret			;0a05   ; fin de pinta_la_clasificacion

; ----------------------------------------------------------------------
; DATOS puesto_salta: Dos ordenes: otra columna
;   0x0a06..0x0a08  (2 bytes)
DATA_puesto_salta:
	defb 03eh,03eh	; 0a06

; ----------------------------------------------------------------------
; DATOS puesto_numero: El del puesto que se escribe
;   0x0a08..0x0a09  (1 bytes)
DATA_puesto_numero:
	defb 000h	; 0a08

; ----------------------------------------------------------------------
; DATOS puesto_salta_otra: Otra columna, y fin
;   0x0a09..0x0a0b  (2 bytes)
DATA_puesto_salta_otra:
	defb 03eh,03bh	; 0a09

; ======================================================================
; CODIGO 0x0a0b..0x0a83  (120 bytes)
; ======================================================================


entra_en_la_clasificacion:		; Acarreo si los puntos dan para un puesto
	ld hl,058dch		;0a0b
	ld c,008h		;0a0e
entra_en_la_clasificacion_1:
	push de			;0a10   ; guarda DE mientras llama a compara_cifras
	push hl			;0a11   ; guarda HL mientras llama a compara_cifras
	ld b,006h		;0a12
	call compara_cifras		;0a14   ; B bytes
	pop hl			;0a17   ; HL otra vez: salta: baja los de debajo y copia los puntos
	jr z,entra_en_la_clasificacion_2		;0a18   ; si: adelante, a 0x0A1D
	jp p,hazle_sitio		;0a1a   ; salta: baja los de debajo y copia los puntos
entra_en_la_clasificacion_2:
	ld de,00012h		;0a1d   ; 18: para sumarlo
	add hl,de			;0a20   ; HL + 18: para sumarlo
	pop de			;0a21   ; DE otra vez, como en 0x0A10
	dec c			;0a22
	jr nz,entra_en_la_clasificacion_1		;0a23   ; no: atras, a 0x0A10: B bytes
	ret			;0a25   ; fin de entra_en_la_clasificacion
hazle_sitio:		; Baja los de debajo y copia los puntos
	ld a,008h		;0a26   ; 8 menos C
	sub c			;0a28   ; 8 menos C - C
	push af			;0a29   ; guarda A y banderas mientras llama a baja_los_puestos
	push hl			;0a2a   ; guarda HL mientras llama a baja_los_puestos
	call baja_los_puestos		;0a2b   ; los de A en adelante, uno
	pop hl			;0a2e   ; HL otra vez, como en 0x0A2A
	pop af			;0a2f   ; A y banderas otra vez, como en 0x0A29
	pop de			;0a30   ; saca DE, que se guardo antes de llegar aqui
	ex de,hl			;0a31   ; HL pasa a DE, y al reves
	ld bc,00006h		;0a32   ; 6 bytes
	ldir		;0a35   ; copia BC bytes de HL a DE
	scf			;0a37   ; acarreo: hazle_sitio dice que no
	ret			;0a38   ; sale con acarreo de hazle_sitio
baja_los_puestos:		; Los de A en adelante, uno
	ld de,00012h		;0a39
	call multiplica		;0a3c   ; HL = A x DE
	ld de,0007eh		;0a3f   ; 126: para restarlo
	ex de,hl			;0a42   ; HL pasa a DE: HL = A x DE
	or a			;0a43   ; sin acarreo, para restar bien
	sbc hl,de		;0a44   ; 126: para restarlo - DE
	ret z			;0a46   ; sale de baja_los_puestos si es cero
	ld c,l			;0a47   ; 126: para restarlo, byte bajo, a C
	ld b,h			;0a48   ; 126: para restarlo, byte alto, a B
	ld hl,0594fh		;0a49
	ld de,05961h		;0a4c
	lddr		;0a4f
	ret			;0a51   ; fin de baja_los_puestos
pide_el_nombre:		; El puesto A, en blanco, y a escribir
	push af			;0a52   ; guarda A y banderas mientras llama a multiplica y llena
	ld de,00012h		;0a53
	call multiplica		;0a56   ; HL = A x DE
	ld de,058d2h		;0a59   ; siete letras, cinco puntos y seis cifras
	add hl,de			;0a5c   ; HL + siete letras, cinco puntos y seis cifras
	push hl			;0a5d   ; guarda HL mientras llama a llena
	ld bc,00007h		;0a5e
	ld a,028h		;0a61
	call llena		;0a63   ; BC bytes con A desde HL, y uno mas
	pop hl			;0a66   ; HL otra vez: el puesto por 8: ya da su linea
	pop af			;0a67   ; A y banderas otra vez: el puesto por 8: ya da su linea
	add a,003h		;0a68   ; A + 3
	add a,a			;0a6a   ; el puesto por 8: ya da su linea
	add a,a			;0a6b   ; por 4
	add a,a			;0a6c   ; por 8, los puntos de una linea
	ld d,a			;0a6d
	ld e,020h		;0a6e   ; 0x20, para columna de la casilla
	ld ix,00a83h		;0a70   ; la casilla del nombre
	ld (ix+002h),l		;0a74   ; guarda donde se escribe
	ld (ix+003h),h		;0a77   ; guarda donde se escribe, byte alto
	ld (ix+004h),e		;0a7a   ; guarda columna de la casilla
	ld (ix+005h),d		;0a7d   ; guarda linea de la casilla
	jp empieza_a_escribir		;0a80   ; prepara la casilla del nombre o de la clave

; ----------------------------------------------------------------------
; DATOS casilla_del_nombre: Su ventana, donde se escribe, su sitio, siete
;   letras, las que valen y el tiempo
;   0x0a83..0x0a8f  (12 bytes)
DATA_casilla_del_nombre:
	defb 062h,059h,000h,000h,000h,000h,007h,02ah,000h,028h,000h,000h	; 0a83  bY.....*.(..

; ----------------------------------------------------------------------
; DATOS casilla_de_la_clave: Lo mismo, para las cuatro letras griegas
;   0x0a8f..0x0a9b  (12 bytes)
DATA_casilla_de_la_clave:
	defb 062h,059h,09bh,00ah,040h,040h,004h,014h,00ah,050h,000h,000h	; 0a8f  bY..@@...P..

; ----------------------------------------------------------------------
; DATOS clave_puesta: Las cuatro que se ponen, y el fin
;   0x0a9b..0x0aa0  (5 bytes)
DATA_clave_puesta:
	defb 00ah,00ah,00ah,00ah,03bh	; 0a9b

; ----------------------------------------------------------------------
; DATOS clave_buena: Las cuatro que hacen falta
;   0x0aa0..0x0aa4  (4 bytes)
DATA_clave_buena:
	defb 000h,000h,000h,000h	; 0aa0

; ======================================================================
; CODIGO 0x0aa4..0x0b31  (141 bytes)
; ======================================================================


suelto_mira_la_pausa:		; La tecla CTRL; nadie la llama
	ld a,031h		;0aa4
	jp mira_una_tecla		;0aa6   ; la A
mira_si_abandona:		; La tecla BS
	ld a,03dh		;0aa9
	jp mira_una_tecla		;0aab   ; la A
pinta_en_la_pantalla:		; Desde ahora, sin pasar por el cuadro
	push hl			;0aae   ; guarda HL: hace falta para otra cosa (marcas de como se pinta)
	ld hl,02052h		;0aaf   ; marcas de como se pinta
	set 1,(hl)		;0ab2   ; pone el bit 1 de marcas de como se pinta
	pop hl			;0ab4   ; HL otra vez, como en 0x0AAE
	ret			;0ab5   ; fin de pinta_en_la_pantalla
pinta_en_el_cuadro:		; Desde ahora, y luego a la pantalla
	push hl			;0ab6   ; guarda HL: hace falta para otra cosa (marcas de como se pinta)
	ld hl,02052h		;0ab7   ; marcas de como se pinta
	res 1,(hl)		;0aba   ; quita el bit 1 de marcas de como se pinta
	res 2,(hl)		;0abc   ; quita el bit 2 de marcas de como se pinta
	pop hl			;0abe   ; HL otra vez, como en 0x0AB6
	ret			;0abf   ; fin de pinta_en_el_cuadro
ventana_de_la_portada:		; 256 por 96 puntos
	ld de,00100h		;0ac0
	ld hl,00060h		;0ac3
	ld (02058h),de		;0ac6   ; guarda el ancho de la ventana
	ld (0205ah),hl		;0aca   ; guarda el alto de la ventana
	ret			;0acd   ; fin de ventana_de_la_portada
ventana_del_juego:		; 208 por 176 puntos
	ld de,000d0h		;0ace
	ld hl,000b0h		;0ad1
	ld (02058h),de		;0ad4   ; guarda el ancho de la ventana
	ld (0205ah),hl		;0ad8   ; guarda el alto de la ventana
	ret			;0adb   ; fin de ventana_del_juego
suma_puntos:		; DE puntos; cada mil, otra pulga
	ld a,(05880h)		;0adc   ; los miles de los puntos
	push af			;0adf   ; guarda A y banderas mientras llama a suma_a_las_cifras
	call suma_a_las_cifras		;0ae0   ; DE, a las seis de IY
	pop af			;0ae3   ; A y banderas otra vez: los miles de los puntos
	ld hl,05880h		;0ae4   ; los miles de los puntos
	cp (hl)			;0ae7   ; A, contra los miles de los puntos
	ret z			;0ae8   ; sale de suma_puntos si es igual
	ld iy,05817h		;0ae9   ; las que quedan
	ld a,(iy+00ch)		;0aed   ; cuantos hay
	cp 006h		;0af0   ; cuantos hay: 6?
	ret nc			;0af2   ; sale de suma_puntos si es mayor o igual (cuantos hay)
	inc (iy+00ch)		;0af3   ; cuantos hay, uno mas
	set 0,(iy+000h)		;0af6   ; pone el bit 0: marcas del control
	ld hl,(08b8bh)		;0afa
	jp pon_efecto		;0afd   ; HL, en el primer canal libre
sigue_en_la_proxima:		; Deja apuntado por donde seguir, y se va
	pop hl			;0b00   ; saca HL, que se guardo antes de llegar aqui
	ld (0205eh),hl		;0b01   ; guarda por donde sigue el programa en la proxima vuelta
	jp (hl)			;0b04   ; salta a donde diga HL
mira_la_clave:		; Z si las cuatro letras son las buenas
	ld de,00a9bh		;0b05   ; las cuatro letras que se ponen
	ld hl,00aa0h		;0b08   ; las cuatro letras buenas
	ld b,004h		;0b0b
	call compara_cifras		;0b0d   ; B bytes
	or a			;0b10   ; sin acarreo; Z si A es cero
	ret			;0b11   ; fin de mira_la_clave
inventa_la_clave:		; Pagina, linea y columna al azar, y su respuesta
	ld a,r		;0b12
	ld l,a			;0b14
	ld h,a			;0b15
	ld (08e5dh),hl		;0b16   ; guarda la semilla del azar
	ld iy,00aa0h		;0b19   ; las cuatro letras buenas
	call calcula_la_clave		;0b1d   ; pagina, linea y columna, y sus cuatro letras
	add a,007h		;0b20   ; A + 7
	ld (05b90h),a		;0b22   ; guarda la pagina, en el texto de la clave
	ld a,041h		;0b25   ; 0x41, para la linea, en el texto de la clave
	add a,c			;0b27   ; 0x41 + C
	ld (05ba2h),a		;0b28   ; guarda la linea, en el texto de la clave
	ld a,e			;0b2b
	inc a			;0b2c
	ld (05bb4h),a		;0b2d   ; guarda la columna, en el texto de la clave
	ret			;0b30   ; fin de inventa_la_clave

; ----------------------------------------------------------------------
; DATOS letras_griegas: Donde estan, lo que ocupa cada una, su tamanio y su
;   cursor
;   0x0b31..0x0b38  (7 bytes)
DATA_letras_griegas:
	defb 0dbh,068h,040h,000h,010h,010h,014h	; 0b31

; ----------------------------------------------------------------------
; DATOS letras_pequenias: Donde estan, lo que ocupa cada una, su tamanio y su
;   cursor
;   0x0b38..0x0b3f  (7 bytes)
DATA_letras_pequenias:
	defb 03bh,068h,010h,000h,008h,008h,031h	; 0b38

; ----------------------------------------------------------------------
; DATOS color_de_cada_hoyo: Uno por hoyo
;   0x0b3f..0x0b48  (9 bytes)
DATA_color_de_cada_hoyo:
	defb 0a0h,030h,070h,090h,0b0h,0e0h,020h,0f0h,080h	; 0b3f  .0p... ..

; ----------------------------------------------------------------------
; DATOS teclas_de_la_demostracion: De dos en dos: cuantas vueltas, y que
;   teclas
;   0x0b48..0x0d48  (512 bytes)
DATA_teclas_de_la_demostracion:
	defb 0ffh,000h,055h,000h,002h,004h,008h,000h,005h,008h,00dh,000h,002h,00ch,001h,01ch	; 0b48  ..U.............
	defb 001h,010h,008h,000h,002h,004h,007h,000h,005h,008h,017h,000h,004h,004h,005h,000h	; 0b58  ................
	defb 004h,004h,00bh,000h,002h,004h,010h,000h,002h,020h,00dh,028h,009h,008h,00ah,000h	; 0b68  ......... .(....
	defb 003h,020h,007h,021h,001h,020h,003h,000h,008h,004h,0ffh,000h,053h,000h,00ah,004h	; 0b78  . .!. ......S...
	defb 009h,000h,003h,020h,003h,024h,003h,020h,006h,000h,008h,021h,00fh,025h,005h,000h	; 0b88  ... .$. ...!.%..
	defb 002h,008h,00dh,000h,001h,004h,00ah,000h,009h,004h,02dh,000h,001h,020h,00ch,028h	; 0b98  ..........-.. .(
	defb 001h,020h,003h,000h,002h,008h,00ah,000h,003h,008h,00bh,000h,002h,004h,001h,000h	; 0ba8  . ..............
	defb 001h,010h,008h,000h,003h,008h,00ch,000h,009h,008h,022h,000h,003h,008h,00fh,000h	; 0bb8  ..........".....
	defb 002h,004h,001h,000h,002h,010h,00eh,000h,00ah,004h,033h,000h,003h,00ch,001h,010h	; 0bc8  ..........3.....
	defb 00dh,000h,007h,008h,015h,000h,003h,008h,00fh,000h,002h,008h,001h,000h,005h,020h	; 0bd8  ............... 
	defb 007h,000h,002h,004h,00ah,000h,001h,004h,001h,00ch,001h,000h,001h,010h,0ffh,000h	; 0be8  ................
	defb 04bh,000h,002h,020h,002h,021h,001h,020h,00ah,028h,003h,020h,002h,000h,007h,008h	; 0bf8  K.. .!. .(. ....
	defb 028h,000h,003h,008h,010h,000h,002h,008h,008h,000h,00bh,004h,007h,000h,001h,010h	; 0c08  (...............
	defb 004h,000h,001h,020h,002h,024h,002h,025h,006h,000h,001h,020h,005h,021h,003h,029h	; 0c18  ... .$.%... .!.)
	defb 002h,020h,00ah,024h,001h,020h,002h,000h,002h,008h,014h,000h,00bh,004h,028h,000h	; 0c28  . .$. ........(.
	defb 002h,008h,00bh,000h,002h,008h,00eh,000h,006h,008h,004h,000h,004h,010h,00ah,000h	; 0c38  ................
	defb 003h,020h,007h,028h,004h,000h,002h,008h,007h,000h,003h,008h,015h,000h,00ah,004h	; 0c48  . .(............
	defb 01bh,000h,001h,020h,016h,025h,001h,005h,00dh,004h,017h,000h,003h,008h,00ch,000h	; 0c58  ... .%..........
	defb 003h,008h,00dh,000h,002h,008h,010h,000h,003h,00ch,001h,000h,001h,010h,007h,000h	; 0c68  ................
	defb 00ch,008h,003h,000h,001h,001h,007h,021h,001h,020h,0ffh,000h,0ffh,000h,08fh,000h	; 0c78  .......!. ......
	defb 004h,004h,015h,000h,007h,008h,016h,000h,002h,020h,00bh,028h,002h,020h,006h,021h	; 0c88  ......... .(. .!
	defb 005h,000h,001h,004h,008h,000h,001h,020h,00dh,025h,001h,020h,00bh,000h,008h,004h	; 0c98  ....... .%. ....
	defb 01ah,000h,004h,004h,0ffh,000h,08bh,000h,004h,004h,014h,000h,009h,008h,03ch,000h	; 0ca8  ..............<.
	defb 004h,004h,00dh,000h,002h,004h,00ch,000h,004h,004h,010h,000h,005h,004h,019h,000h	; 0cb8  ................
	defb 002h,004h,009h,000h,00ah,008h,03fh,000h,004h,00ch,002h,010h,011h,000h,004h,004h	; 0cc8  ......?.........
	defb 011h,000h,003h,004h,009h,000h,004h,004h,014h,000h,006h,004h,031h,000h,008h,008h	; 0cd8  ............1...
	defb 01bh,000h,001h,020h,008h,025h,001h,020h,004h,000h,002h,004h,007h,000h,002h,004h	; 0ce8  ... .%. ........
	defb 011h,000h,006h,004h,007h,000h,003h,010h,002h,000h,001h,010h,0ffh,000h,050h,000h	; 0cf8  ..............P.
	defb 001h,020h,009h,024h,007h,025h,001h,021h,001h,020h,007h,000h,007h,004h,01ah,000h	; 0d08  . .$.%.!. ......
	defb 005h,020h,006h,021h,008h,029h,002h,021h,004h,020h,010h,000h,001h,020h,005h,021h	; 0d18  . .!.).!. ... .!
	defb 00ch,000h,007h,008h,019h,000h,001h,004h,001h,010h,002h,000h,002h,004h,001h,010h	; 0d28  ................
	defb 009h,000h,002h,00ch,001h,000h,001h,010h,00bh,000h,00bh,021h,003h,020h,000h,0ffh	; 0d38  ...........!. ..

; ======================================================================
; CODIGO 0x0d48..0x1161  (1049 bytes)
; ======================================================================


letra_de_la_portada:		; Cada una persigue a la de delante
	ld a,(08e32h)		;0d48   ; si las letras del titulo ya estan en su sitio
	or a			;0d4b   ; si las letras del titulo ya estan en su sitio: es cero?
	ret nz			;0d4c   ; sale de letra_de_la_portada si no es cero: si las letras del titulo ya estan en su sitio
	ld a,(ix+00ah)		;0d4d   ; postura
	or a			;0d50   ; postura: es cero?
	jr nz,letra_detras		;0d51   ; no: hacia donde esta la de delante
	ld a,(ix+010h)		;0d53   ; cuenta atras
	cp 091h		;0d56   ; cuenta atras: 0x91?
	jr z,letra_en_su_sitio		;0d58   ; si: la primera se para
	ld (ix+006h),040h		;0d5a   ; X: 0x40
	ld (ix+004h),069h		;0d5e   ; Y: 0x69
	set 5,(ix+000h)		;0d62   ; pone la marca: sin pintar
	inc (ix+010h)		;0d66   ; cuenta atras, uno mas
	ret			;0d69   ; fin de letra_de_la_portada
letra_en_su_sitio:		; La primera se para
	ld (ix+006h),04eh		;0d6a   ; X: 0x4E
	ld (ix+004h),067h		;0d6e   ; Y: 0x67
	res 5,(ix+000h)		;0d72   ; quita la marca: sin pintar
	inc a			;0d76   ; cuenta atras + 1
	ld (08e32h),a		;0d77   ; guarda si las letras del titulo ya estan en su sitio
	ret			;0d7a   ; fin de letra_en_su_sitio
letra_detras:		; Hacia donde esta la de delante
	ld a,(ix+00ah)		;0d7b   ; postura
	ld de,00018h		;0d7e
	cp 002h		;0d81   ; postura: 2?
	jr z,letra_detras_1		;0d83   ; si: adelante, a 0x0D8C: X
	cp 004h		;0d85   ; postura: 4?
	jr z,letra_detras_1		;0d87   ; si: adelante, a 0x0D8C: X
	ld de,0001ch		;0d89   ; 28: para sumarlo
letra_detras_1:
	ld l,(ix-00ch)		;0d8c
	ld h,(ix-00bh)		;0d8f
	add hl,de			;0d92   ; HL + 28: para sumarlo
	ld c,(ix+006h)		;0d93   ; X
	ld b,(ix+007h)		;0d96   ; X, byte alto
	call compara		;0d99   ; acarreo si HL es menor que BC
	ld a,(ix+008h)		;0d9c   ; velocidad en X
	jr nz,letra_detras_2		;0d9f   ; no: adelante, a 0x0DA6: si la de delante queda a la izquierda
	call ya_casi_esta		;0da1   ; si va despacio, se para
	jr letra_detras_5		;0da4   ; adelante, a 0x0DB4: velocidad en X
letra_detras_2:
	jp m,letra_detras_3		;0da6   ; si la de delante queda a la izquierda, acelera al reves
	call corre_mas		;0da9   ; suma dos a la velocidad, hasta 9
	jr letra_detras_4		;0dac   ; adelante, a 0x0DB1: pierde uno de velocidad
letra_detras_3:
	call corre_menos		;0dae   ; resta dos, hasta -9
letra_detras_4:
	call roza		;0db1   ; pierde uno de velocidad
letra_detras_5:
	ld (ix+008h),a		;0db4   ; guarda velocidad en X
	ld l,(ix-00eh)		;0db7
	ld h,(ix-00dh)		;0dba
	ld c,(ix+004h)		;0dbd   ; Y
	ld b,(ix+005h)		;0dc0   ; Y, byte alto
	call compara		;0dc3   ; acarreo si HL es menor que BC
	ld a,(ix+009h)		;0dc6   ; velocidad en Y
	jr nz,letra_detras_6		;0dc9   ; no: adelante, a 0x0DD0: si la de delante queda por encima
	call ya_casi_esta		;0dcb   ; si va despacio, se para
	jr letra_detras_9		;0dce   ; adelante, a 0x0DDE: velocidad en Y
letra_detras_6:
	jp m,letra_detras_7		;0dd0   ; si la de delante queda por encima, acelera al reves
	call corre_mas		;0dd3   ; suma dos a la velocidad, hasta 9
	jr letra_detras_8		;0dd6   ; adelante, a 0x0DDB: pierde uno de velocidad
letra_detras_7:
	call corre_menos		;0dd8   ; resta dos, hasta -9
letra_detras_8:
	call roza		;0ddb   ; pierde uno de velocidad
letra_detras_9:
	ld (ix+009h),a		;0dde   ; guarda velocidad en Y
	ld c,(ix+008h)		;0de1   ; velocidad en X
	ld b,(ix+009h)		;0de4   ; velocidad en Y
	call sitio_mas_velocidad		;0de7   ; con C de lado y B a lo alto
	jp guarda_el_sitio		;0dea   ; DE, X
corre_mas:		; Suma dos a la velocidad, hasta 9
	cp 009h		;0ded   ; 9?
	inc a			;0def
	inc a			;0df0
	ret			;0df1   ; fin de corre_mas
corre_menos:		; Resta dos, hasta -9
	cp 0f7h		;0df2   ; 0xF7?
	dec a			;0df4
	dec a			;0df5
	ret			;0df6   ; fin de corre_menos
ya_casi_esta:		; Si va despacio, se para
	cp 003h		;0df7   ; 3?
	jr c,ya_casi_esta_1		;0df9   ; si: adelante, a 0x0DFE
	cp 0feh		;0dfb   ; 0xFE?
	ret nc			;0dfd   ; sale de ya_casi_esta si es mayor o igual
ya_casi_esta_1:
	xor a			;0dfe   ; A a cero y Z
	ret			;0dff   ; sale con A a cero y Z de ya_casi_esta
roza:		; Pierde uno de velocidad
	cp 002h		;0e00   ; 2?
	ret c			;0e02   ; sale de roza si es menor
	cp 0ffh		;0e03   ; es 0xFF?
	ret nc			;0e05   ; sale de roza si es mayor o igual
	bit 7,a		;0e06   ; bit 7 de A?
	jr nz,roza_1		;0e08   ; si: adelante, a 0x0E0C
	dec a			;0e0a
	ret			;0e0b   ; fin de roza
roza_1:
	inc a			;0e0c
	ret			;0e0d   ; fin de roza
mosca:		; Vuela al azar; si la pulga la toca, puntos
	ld b,0fbh		;0e0e
	ld c,0fbh		;0e10
	call sitio_mas_velocidad		;0e12   ; con C de lado y B a lo alto
	ld iy,(08e4eh)		;0e15   ; la ficha de la pulga
	bit 2,(iy+000h)		;0e19   ; se la ha llevado algo?
	jr nz,mosca_vuela		;0e1d   ; si: cambia de rumbo cada poco
	bit 3,(iy+000h)		;0e1f   ; en el suelo?
	jr nz,mosca_vuela		;0e23   ; si: cambia de rumbo cada poco
	call distancia_a_iy		;0e25   ; la mayor y la mitad de la menor
	ld bc,00010h		;0e28
	call compara		;0e2b   ; acarreo si HL es menor que BC
	jr nc,mosca_vuela		;0e2e   ; no: cambia de rumbo cada poco
	set 0,(iy+00ah)		;0e30   ; pone el bit 0: postura
	ld hl,(08b8dh)		;0e34
	call pon_efecto		;0e37   ; HL, en el primer canal libre
	ld iy,05842h		;0e3a   ; los puntos
	ld de,00010h		;0e3e
	ld iy,05842h		;0e41   ; los puntos
	call suma_puntos		;0e45   ; DE puntos
	call diez_segundos_mas		;0e48   ; por cada mosca
	ld iy,05827h		;0e4b   ; las cogidas
	call uno_mas		;0e4f   ; en la fila IY
	cp 00ch		;0e52   ; 0x0C?
	jr nc,mosca_de_menos		;0e54   ; no: con doce cogidas ya no sale otra
	ld iy,(08e4eh)		;0e56   ; la ficha de la pulga
	call a_otra_esquina		;0e5a   ; la contraria a la de IY
	ret			;0e5d   ; fin de mosca
mosca_de_menos:		; Con doce cogidas ya no sale otra
	ld (ix+000h),000h		;0e5e   ; marcas, a cero
	ret			;0e62   ; fin de mosca_de_menos
mosca_vuela:		; Cambia de rumbo cada poco
	ld c,001h		;0e63
	call cuenta_atras		;0e65   ; acarreo mientras queda
	jr c,mosca_cambia_1		;0e68   ; si: adelante, a 0x0E8D: Z si no choca
	ld a,(ix+00fh)		;0e6a   ; rumbo
	call velocidad_del_rumbo		;0e6d   ; de A, de 0 a 31
	bit 2,(ix+000h)		;0e70   ; se la ha llevado algo?
	jr nz,mosca_vuela_1		;0e74   ; si: adelante, a 0x0E7B: rumbo, uno mas
	dec (ix+00fh)		;0e76   ; rumbo, uno menos
	jr mosca_cambia		;0e79   ; de giro
mosca_vuela_1:
	inc (ix+00fh)		;0e7b   ; rumbo, uno mas
mosca_cambia:		; De giro
	ld c,03fh		;0e7e
	call cuenta_atras_al_azar		;0e80   ; acarreo mientras queda
	jr c,mosca_cambia_1		;0e83   ; si: adelante, a 0x0E8D: Z si no choca
	ld a,004h		;0e85   ; 4, para marcas
	xor (ix+000h)		;0e87   ; marcas
	ld (ix+000h),a		;0e8a   ; guarda marcas
mosca_cambia_1:
	call avanza_si_puede		;0e8d   ; Z si no choca
	jr z,mosca_aletea		;0e90   ; si: los dos dibujos, uno tras otro
	call azar		;0e92   ; un numero al azar en A
	and 01fh		;0e95   ; A: solo los bits de 0x1F
	ld (ix+00fh),a		;0e97   ; guarda rumbo
	and 007h		;0e9a   ; A: solo los bits de 7
	ld (ix+011h),a		;0e9c   ; guarda cuenta hasta cambiar de giro
	and 003h		;0e9f   ; A: solo los bits de 3
	ld (ix+010h),a		;0ea1   ; guarda cuenta atras
	ld a,004h		;0ea4   ; 4, para marcas
	xor (ix+000h)		;0ea6   ; marcas
	ld (ix+000h),a		;0ea9   ; guarda marcas
mosca_aletea:		; Los dos dibujos, uno tras otro
	ld a,(ix+00ah)		;0eac   ; postura
	xor 001h		;0eaf   ; postura, con los bits de 1 del reves
	ld (ix+00ah),a		;0eb1   ; guarda postura
	ret			;0eb4   ; fin de mosca_aletea
avanza_si_puede:		; Z si no choca
	ld c,(ix+008h)		;0eb5   ; velocidad en X
	ld b,(ix+009h)		;0eb8   ; velocidad en Y
	call sitio_mas_velocidad		;0ebb   ; con C de lado y B a lo alto
	push hl			;0ebe   ; guarda HL mientras llama a mira_el_mapa
	push de			;0ebf   ; guarda DE mientras llama a mira_el_mapa
	inc hl			;0ec0   ; HL al byte siguiente, para la proxima
	inc hl			;0ec1   ; HL al byte siguiente, para la proxima
	inc de			;0ec2   ; DE al byte siguiente, para la proxima
	inc de			;0ec3   ; DE al byte siguiente, para la proxima
	call mira_el_mapa		;0ec4   ; acarreo si ese punto esta libre
	pop de			;0ec7   ; DE otra vez: DE, X
	pop hl			;0ec8   ; HL otra vez: DE, X
	jr nc,avanza_si_puede_1		;0ec9   ; no: adelante, a 0x0ED0: velocidad en X
	call guarda_el_sitio		;0ecb   ; DE, X
	xor a			;0ece   ; A a cero y Z
	ret			;0ecf   ; sale con A a cero y Z de avanza_si_puede
avanza_si_puede_1:
	xor a			;0ed0   ; A a cero, para velocidad en X
	ld (ix+008h),a		;0ed1   ; guarda velocidad en X
	ld (ix+009h),a		;0ed4   ; guarda velocidad en Y
	inc a			;0ed7
	ret			;0ed8   ; fin de avanza_si_puede
arania:		; Va hacia la pulga, cuatro puntos cada vez
	ld a,(ix+00ah)		;0ed9   ; postura
	xor 001h		;0edc   ; postura, con los bits de 1 del reves
	ld (ix+00ah),a		;0ede   ; guarda postura
	ld iy,(08e4eh)		;0ee1   ; la ficha de la pulga
	ld c,(iy+006h)		;0ee5   ; X
	ld b,(iy+007h)		;0ee8   ; X, byte alto
	ld l,(ix+006h)		;0eeb   ; X
	ld h,(ix+007h)		;0eee   ; X, byte alto
	call compara		;0ef1   ; acarreo si HL es menor que BC
	ld de,00004h		;0ef4   ; 4: para sumarlo
	jr c,arania_1		;0ef7   ; si: adelante, a 0x0EFC: X
	ld de,0fffch		;0ef9   ; 4 menos, al sumarlo
arania_1:
	add hl,de			;0efc   ; HL + 4 menos, al sumarlo
	ld (ix+006h),l		;0efd   ; guarda X
	ld (ix+007h),h		;0f00   ; guarda X, byte alto
	ld c,(iy+004h)		;0f03   ; Y
	ld b,(iy+005h)		;0f06   ; Y, byte alto
	ld l,(ix+004h)		;0f09   ; Y
	ld h,(ix+005h)		;0f0c   ; Y, byte alto
	call compara		;0f0f   ; acarreo si HL es menor que BC
	ld de,00004h		;0f12   ; 4: para sumarlo
	jr c,arania_2		;0f15   ; si: adelante, a 0x0F1A: Y
	ld de,0fffch		;0f17   ; 4 menos, al sumarlo
arania_2:
	add hl,de			;0f1a   ; HL + 4 menos, al sumarlo
	ld (ix+004h),l		;0f1b   ; guarda Y
	ld (ix+005h),h		;0f1e   ; guarda Y, byte alto
	ret			;0f21   ; fin de arania
disparo:		; Avanza; si da al pterodactilo, lo manda a otra esquina
	ld a,(08623h)		;0f22   ; si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	or a			;0f25   ; si se juega: es cero?
	jr nz,disparo_choca		;0f26   ; no: se deshace
	call cuenta_atras		;0f28   ; acarreo mientras queda
	jr nc,disparo_choca		;0f2b   ; no: se deshace
	ld c,0f4h		;0f2d
	ld b,0fah		;0f2f
	call sitio_mas_velocidad		;0f31   ; con C de lado y B a lo alto
	ld iy,(08e50h)		;0f34   ; la ficha del pterodactilo
	call distancia_a_iy		;0f38   ; la mayor y la mitad de la menor
	ld bc,00010h		;0f3b
	call compara		;0f3e   ; acarreo si HL es menor que BC
	jr nc,disparo_1		;0f41   ; no: adelante, a 0x0F5A: velocidad en X
	ld hl,(08b99h)		;0f43   ; el de acertar
	call pon_efecto		;0f46   ; HL, en el primer canal libre
	push ix		;0f49   ; guarda IX mientras llama a a_otra_esquina
	ld ix,(08e50h)		;0f4b   ; la ficha del pterodactilo
	ld iy,(08e4eh)		;0f4f   ; la ficha de la pulga
	call a_otra_esquina		;0f53   ; la contraria a la de IY
	pop ix		;0f56   ; IX otra vez, como en 0x0F49
	jr disparo_choca		;0f58   ; se deshace
disparo_1:
	ld c,(ix+008h)		;0f5a   ; velocidad en X
	ld b,(ix+009h)		;0f5d   ; velocidad en Y
	call sitio_mas_velocidad		;0f60   ; con C de lado y B a lo alto
	jp guarda_el_sitio		;0f63   ; DE, X
disparo_choca:		; Se deshace
	ld hl,disparo_se_deshace		;0f66   ; la rutina: tres dibujos, y desaparece
	ld (ix+002h),l		;0f69   ; guarda lo que hace
	ld (ix+003h),h		;0f6c   ; guarda lo que hace, byte alto
disparo_se_deshace:		; Tres dibujos, y desaparece
	inc (ix+00ah)		;0f6f   ; postura, uno mas
	ld a,(ix+00ah)		;0f72   ; postura
	cp 003h		;0f75   ; postura: 3?
	ret c			;0f77   ; sale de disparo_se_deshace si es menor (postura)
	ld (ix+000h),000h		;0f78   ; marcas, a cero
	ret			;0f7c   ; fin de disparo_se_deshace
pterodactilo:		; Un rato, hacia donde haya sitio
	call cuenta_atras		;0f7d   ; acarreo mientras queda
	jr c,pterodactilo_1		;0f80   ; si: adelante, a 0x0F8E: DE, X
	ld hl,pterodactilo_la_persigue		;0f82   ; la rutina: derecho a la pulga, mientras no haya nada en medio
	ld (ix+002h),l		;0f85   ; guarda lo que hace
	ld (ix+003h),h		;0f88   ; guarda lo que hace, byte alto
	jp pterodactilo_caza		;0f8b   ; si esta cerca, se la lleva
pterodactilo_1:
	call centro_de_la_figura		;0f8e   ; DE, X
	ld a,(ix+00fh)		;0f91   ; rumbo
	call elige_giro		;0f94   ; hacia donde hay mas sitio
	add a,(ix+00fh)		;0f97   ; rumbo
	ld (ix+00fh),a		;0f9a   ; guarda rumbo
	jp pterodactilo_caza		;0f9d   ; si esta cerca, se la lleva
pterodactilo_la_persigue:		; Derecho a la pulga, mientras no haya nada en medio
	call centro_de_la_figura		;0fa0   ; DE, X
	ld a,(ix+00fh)		;0fa3   ; rumbo
	push de			;0fa6   ; guarda DE mientras llama a elige_giro
	push hl			;0fa7   ; guarda HL mientras llama a elige_giro
	call elige_giro		;0fa8   ; hacia donde hay mas sitio
	pop hl			;0fab   ; HL otra vez: rumbo
	pop de			;0fac   ; DE otra vez: rumbo
	or a			;0fad   ; A es cero?
	jr z,pterodactilo_la_persigue_1		;0fae   ; si: adelante, a 0x0FCA: A, de 0 a 31
	add a,(ix+00fh)		;0fb0   ; rumbo
	ld (ix+00fh),a		;0fb3   ; guarda rumbo
	ld hl,pterodactilo		;0fb6   ; la rutina: un rato, hacia donde haya sitio
	ld (ix+002h),l		;0fb9   ; guarda lo que hace
	ld (ix+003h),h		;0fbc   ; guarda lo que hace, byte alto
	call azar		;0fbf   ; un numero al azar en A
	and 01fh		;0fc2   ; A: solo los bits de 0x1F
	ld (ix+010h),a		;0fc4   ; guarda cuenta atras
	jp pterodactilo_caza		;0fc7   ; si esta cerca, se la lleva
pterodactilo_la_persigue_1:
	call rumbo_a_la_pulga		;0fca   ; A, de 0 a 31
	ld (ix+00fh),a		;0fcd   ; guarda rumbo
	jp pterodactilo_caza		;0fd0   ; si esta cerca, se la lleva
pterodactilo_caza:		; Si esta cerca, se la lleva
	ld iy,(08e4eh)		;0fd3   ; la ficha de la pulga
	bit 2,(iy+000h)		;0fd7   ; se la ha llevado algo?
	jr nz,pterodactilo_vuela		;0fdb   ; si: avanza, mirando a un lado o al otro
	ld c,008h		;0fdd
	ld b,006h		;0fdf
	call sitio_mas_velocidad		;0fe1   ; con C de lado y B a lo alto
	call distancia_a_iy		;0fe4   ; la mayor y la mitad de la menor
	ld bc,00014h		;0fe7
	call compara		;0fea   ; acarreo si HL es menor que BC
	jr c,pterodactilo_la_coge		;0fed   ; si: la pulga desaparece
pterodactilo_vuela:		; Avanza, mirando a un lado o al otro
	ld a,(ix+00fh)		;0fef   ; rumbo
	call avanza_con_rumbo		;0ff2   ; mueve la ficha hacia A
	ld a,(08e54h)		;0ff5   ; la velocidad en X del rumbo
	ld hl,05c66h		;0ff8   ; hacia un lado
	bit 7,a		;0ffb   ; bit 7 de la velocidad en X del rumbo?
	jr z,pterodactilo_vuela_1		;0ffd   ; no: adelante, a 0x1002: animacion
	ld hl,05c6bh		;0fff   ; hacia el otro
pterodactilo_vuela_1:
	ld (ix+00ch),l		;1002   ; guarda animacion
	ld (ix+00dh),h		;1005   ; guarda animacion, byte alto
	ret			;1008   ; fin de pterodactilo_vuela
pterodactilo_la_coge:		; La pulga desaparece
	ld hl,(08b89h)		;1009   ; el de que se la llevan
	call pon_efecto		;100c   ; HL, en el primer canal libre
	ld iy,(08e4eh)		;100f   ; la ficha de la pulga
	set 2,(iy+000h)		;1013   ; pone la marca: se la ha llevado algo
	ld hl,0125ch		;1017   ; la rutina: se la ha llevado el pterodactilo
	ld (iy+002h),l		;101a   ; guarda lo que hace
	ld (iy+003h),h		;101d   ; guarda lo que hace, byte alto
	ld a,003h		;1020   ; 3, para si se juega
	ld (08623h),a		;1022   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ld (ix+010h),019h		;1025   ; cuenta atras: 0x19
	ld hl,05c70h		;1029   ; Y vuelve a volar
	ld (ix+00ch),l		;102c   ; guarda animacion
	ld (ix+00dh),h		;102f   ; guarda animacion, byte alto
	ld hl,pterodactilo_se_la_come		;1032   ; la rutina: al acabar, una pulga menos
	ld (ix+002h),l		;1035   ; guarda lo que hace
	ld (ix+003h),h		;1038   ; guarda lo que hace, byte alto
pterodactilo_se_la_come:		; Al acabar, una pulga menos
	call cuenta_atras		;103b   ; acarreo mientras queda
	jr nc,pterodactilo_se_la_come_1		;103e   ; no: adelante, a 0x1041: las que quedan
	ret			;1040   ; fin de pterodactilo_se_la_come
pterodactilo_se_la_come_1:
	ld iy,05817h		;1041   ; las que quedan
	call uno_menos		;1045   ; en la fila IY
	jr nz,pulga_donde_salto		;1048   ; no: vuelve a su ultimo salto, con el pterodactilo en otra esquina
	ld a,001h		;104a   ; 1, para si se juega
	ld (08623h),a		;104c   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ret			;104f   ; fin de pterodactilo_se_la_come
pulga_donde_salto:		; Vuelve a su ultimo salto, con el pterodactilo en otra esquina
	ld hl,pterodactilo		;1050   ; la rutina: un rato, hacia donde haya sitio
	ld (ix+002h),l		;1053   ; guarda lo que hace
	ld (ix+003h),h		;1056   ; guarda lo que hace, byte alto
	ld iy,(08e4eh)		;1059   ; la ficha de la pulga
	xor a			;105d   ; A a cero, para si se juega
	ld (08623h),a		;105e   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	call a_otra_esquina		;1061   ; la contraria a la de IY
	ld ix,(08e4eh)		;1064   ; la ficha de la pulga
	ld de,(08e58h)		;1068   ; X desde donde salto la pulga, o de la entrada
	ld hl,(08e5ah)		;106c   ; Y desde donde salto la pulga, o de la entrada
	call guarda_el_sitio		;106f   ; DE, X
	jp pulga_se_queda_quieta		;1072   ; sin velocidad
rumbo_a_la_pulga:		; A, de 0 a 31
	ld iy,(08e4eh)		;1075   ; la ficha de la pulga
	ld c,(iy+004h)		;1079   ; Y
	ld b,(iy+005h)		;107c   ; Y, byte alto
	or a			;107f   ; sin acarreo, para restar bien
	sbc hl,bc		;1080   ; HL - BC
	call cambia_el_signo		;1082   ; de HL
	ex de,hl			;1085   ; HL pasa a DE: de HL
	ld c,(iy+006h)		;1086   ; X
	ld b,(iy+007h)		;1089   ; X, byte alto
	or a			;108c   ; sin acarreo, para restar bien
	sbc hl,bc		;108d   ; HL - BC
	call cambia_el_signo		;108f   ; de HL
	ex de,hl			;1092   ; HL pasa a DE: de HL
	jp rumbo_de_una_diferencia		;1093   ; de ocho en ocho treintaidosavos
pulga_quieta:		; Mira si se cae, y las teclas
	set 3,(ix+000h)		;1096   ; pone la marca: en el suelo
	ld a,(ix+00ah)		;109a   ; postura
	cp 002h		;109d   ; postura: 2?
	jr z,pulga_quieta_1		;109f   ; si: adelante, a 0x10A5: postura: 7
	cp 003h		;10a1   ; postura: 3?
	jr nz,pulga_cae		;10a3   ; no: si no hay suelo
pulga_quieta_1:
	ld (ix+00ah),007h		;10a5   ; postura: 7
pulga_cae:		; Si no hay suelo
	res 5,(ix+000h)		;10a9   ; quita la marca: sin pintar
	call pesa		;10ad   ; un punto mas de caida, hasta 16
	jp z,mira_la_telarania		;10b0   ; si: si la toca, sale la arania
	call mira_la_telarania		;10b3   ; si la toca, sale la arania
	ret c			;10b6   ; sale de pulga_cae si mira_la_telarania vuelve con C
	bit 4,(ix+001h)		;10b7   ; mira el bit 4: contra que ha chocado
	jr z,pulga_rebota		;10bb   ; si: en una pendiente resbala
	call pulga_se_queda_quieta		;10bd   ; sin velocidad
	jp pulga_mira_las_teclas		;10c0   ; con una direccion empieza a coger fuerza
pulga_rebota:		; En una pendiente resbala
	ld hl,(08b91h)		;10c3   ; el de resbalar
	call pon_efecto		;10c6   ; HL, en el primer canal libre
	set 1,(ix+000h)		;10c9   ; pone la marca: animada
	ld de,05c3eh		;10cd   ; hacia la izquierda
	ld l,(ix+006h)		;10d0   ; X
	ld h,(ix+007h)		;10d3   ; X, byte alto
	bit 3,(ix+001h)		;10d6   ; mira el bit 3: contra que ha chocado
	jr nz,pulga_rebota_1		;10da   ; no: adelante, a 0x10EA: X
	ld de,05c39h		;10dc   ; hacia la derecha
	ld bc,0000fh		;10df   ; 15: para sumarlo
	add hl,bc			;10e2   ; HL + 15: para sumarlo
	ld a,l			;10e3   ; 15: para sumarlo, byte bajo, a A
	and 0f8h		;10e4   ; 15: para sumarlo, byte bajo: solo los bits de 0xF8
	ld l,a			;10e6   ; 15: para sumarlo, byte bajo, a L
	inc hl			;10e7   ; HL al byte siguiente, para la proxima
	jr pulga_rebota_2		;10e8   ; adelante, a 0x10EF: X
pulga_rebota_1:
	ld a,l			;10ea   ; X, a A
	and 0f8h		;10eb   ; X: solo los bits de 0xF8
	ld l,a			;10ed   ; X, a L
	dec hl			;10ee   ; HL, al byte de antes
pulga_rebota_2:
	ld (ix+006h),l		;10ef   ; guarda X
	ld (ix+007h),h		;10f2   ; guarda X, byte alto
	ld (ix+00ch),e		;10f5   ; guarda animacion
	ld (ix+00dh),d		;10f8   ; guarda animacion, byte alto
	ret			;10fb   ; fin de pulga_rebota
pulga_mira_las_teclas:		; Con una direccion empieza a coger fuerza
	res 3,(ix+000h)		;10fc   ; quita la marca: en el suelo
	ld (ix+00ah),000h		;1100   ; postura, a cero
	ld a,(092a6h)		;1104   ; las teclas pulsadas
	and 00dh		;1107   ; las teclas pulsadas: solo los bits de 0x0D
	ret z			;1109   ; sale de pulga_mira_las_teclas si es cero: las teclas pulsadas
	ld (ix+00ah),016h		;110a   ; postura: 0x16
	bit 0,a		;110e   ; bit 0 de las teclas pulsadas?
	jr nz,pulga_mira_las_teclas_2		;1110   ; si: adelante, a 0x1122: las teclas con que se coge fuerza
	bit 2,a		;1112   ; bit 2 de las teclas pulsadas?
	jr nz,pulga_mira_las_teclas_1		;1114   ; si: adelante, a 0x111A: postura:
	ld (ix+00ah),018h		;1116   ; postura: 0x18
pulga_mira_las_teclas_1:
	bit 3,a		;111a   ; bit 3 de las teclas pulsadas?
	jr nz,pulga_mira_las_teclas_2		;111c   ; si: adelante, a 0x1122: las teclas con que se coge fuerza
	ld (ix+00ah),017h		;111e   ; postura: 0x17
pulga_mira_las_teclas_2:
	ld (08e52h),a		;1122   ; guarda las teclas con que se coge fuerza
	xor a			;1125   ; A a cero, para la fuerza del salto
	ld (08e53h),a		;1126   ; guarda la fuerza del salto
	ld hl,pulga_coge_fuerza		;1129   ; la rutina: mientras se aprieta, hasta 16
	ld (ix+002h),l		;112c   ; guarda lo que hace
	ld (ix+003h),h		;112f   ; guarda lo que hace, byte alto
	call lee_el_sitio		;1132   ; DE, X
	ld (08e58h),de		;1135   ; guarda X desde donde salto la pulga, o de la entrada
	ld (08e5ah),hl		;1139   ; guarda Y desde donde salto la pulga, o de la entrada
	set 3,(ix+000h)		;113c   ; pone la marca: en el suelo
pulga_coge_fuerza:		; Mientras se aprieta, hasta 16
	ld a,(08e52h)		;1140   ; las teclas con que se coge fuerza
	ld c,a			;1143   ; las teclas con que se coge fuerza, a C
	ld a,(092a6h)		;1144   ; las teclas pulsadas
	cp c			;1147   ; las teclas pulsadas, contra las teclas con que se coge fuerza
	jr nz,$+26		;1148   ; no: hacia arriba lo que ha cogido, y de lado la mitad
	ld a,(08e53h)		;114a   ; la fuerza del salto
	add a,002h		;114d   ; la fuerza del salto + 2
	cp 010h		;114f   ; la fuerza del salto: 0x10?
	jr c,pinta_la_fuerza		;1151   ; si: la barra de abajo
	ld a,010h		;1153   ; 0x10, para la fuerza del salto
pinta_la_fuerza:		; La barra de abajo
	ld (08e53h),a		;1155   ; guarda la fuerza del salto
	ld iy,057ffh		;1158   ; la barra del salto
	srl a		;115c   ; la fuerza del salto: entre 2
	jp cambia_cuantos		;115e   ; A, en la fila IY, sin repintarla toda

; ----------------------------------------------------------------------
; DATOS suelto_1161: Un ret al que no se llega
;   0x1161..0x1162  (1 bytes)
DATA_suelto_1161:
	defb 0c9h	; 1161

; ======================================================================
; CODIGO 0x1162..0x1615  (1203 bytes)
; ======================================================================


pulga_salta:		; Hacia arriba lo que ha cogido, y de lado la mitad
	ld hl,(08b93h)		;1162   ; el de saltar
	call pon_efecto		;1165   ; HL, en el primer canal libre
	ld a,(08e53h)		;1168   ; la fuerza del salto
	neg		;116b   ; la fuerza del salto, con el signo cambiado
	ld (ix+009h),a		;116d   ; guarda velocidad en Y
	sra a		;1170   ; la fuerza del salto: entre 2, con signo
	ld b,a			;1172   ; la fuerza del salto, a B
	xor a			;1173   ; A a cero, y sin acarreo
	bit 2,c		;1174   ; bit 2 de C?
	jr z,pulga_salta_1		;1176   ; no: adelante, a 0x1179: velocidad en X
	add a,b			;1178   ; A + la fuerza del salto
pulga_salta_1:
	bit 3,c		;1179   ; bit 3 de C?
	jr z,pulga_salta_2		;117b   ; no: adelante, a 0x117E: velocidad en X
	sub b			;117d   ; A - la fuerza del salto
pulga_salta_2:
	ld (ix+008h),a		;117e   ; guarda velocidad en X
	ld hl,pulga_en_el_aire		;1181   ; la rutina: sube y cae
	ld (ix+002h),l		;1184   ; guarda lo que hace
	ld (ix+003h),h		;1187   ; guarda lo que hace, byte alto
	ld hl,05c4dh		;118a   ; salta recta
	bit 0,c		;118d   ; bit 0 de C?
	jr nz,pulga_salta_4		;118f   ; si: adelante, a 0x119F: animacion
	bit 2,c		;1191   ; bit 2 de C?
	jr nz,pulga_salta_3		;1193   ; si: adelante, a 0x1198: salta a la izquierda
	ld hl,05c48h		;1195   ; salta a la derecha
pulga_salta_3:
	bit 3,c		;1198   ; bit 3 de C?
	jr nz,pulga_salta_4		;119a   ; si: adelante, a 0x119F: animacion
	ld hl,05c43h		;119c   ; salta a la izquierda
pulga_salta_4:
	ld (ix+00ch),l		;119f   ; guarda animacion
	ld (ix+00dh),h		;11a2   ; guarda animacion, byte alto
	ld (ix+00eh),000h		;11a5   ; por donde va la animacion, a cero
	set 1,(ix+000h)		;11a9   ; pone la marca: animada
	jp pulga_en_el_aire		;11ad   ; sube y cae
pulga_en_el_aire:		; Sube y cae; si sale por arriba, hoyo acabado
	res 3,(ix+000h)		;11b0   ; quita la marca: en el suelo
	res 0,(ix+00ah)		;11b4   ; quita el bit 0: postura
	ld c,(ix+009h)		;11b8   ; velocidad en Y
	call con_signo_en_bc		;11bb   ; C, a 16 bits
	ld l,(ix+004h)		;11be   ; Y
	ld h,(ix+005h)		;11c1   ; Y, byte alto
	add hl,bc			;11c4   ; HL + BC
	call mira_si_sale_por_arriba		;11c5   ; acarreo si Y es menor que 16
	jr nc,pulga_choca		;11c8   ; no: con el suelo, se posa
	ld (ix+004h),l		;11ca   ; guarda Y
	ld (ix+005h),h		;11cd   ; guarda Y, byte alto
	ld (ix+00ah),001h		;11d0   ; postura: 1
	ld a,002h		;11d4   ; 2, para si se juega
	ld (08623h),a		;11d6   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ret			;11d9   ; fin de pulga_en_el_aire
pulga_choca:		; Con el suelo, se posa
	call pesa		;11da   ; un punto mas de caida, hasta 16
	jr z,pulga_dispara		;11dd   ; si: en el aire, con el boton
	call mira_la_telarania		;11df   ; si la toca, sale la arania
	ret c			;11e2   ; sale de pulga_choca si mira_la_telarania vuelve con C
	ld a,(ix+001h)		;11e3   ; contra que ha chocado
	and 003h		;11e6   ; contra que ha chocado: solo los bits de 3
	jr z,pulga_choca_1		;11e8   ; si: adelante, a 0x11FF: la rutina: mira si se cae, y las teclas
	ld hl,(08b8fh)		;11ea   ; el de posarse
	call pon_efecto		;11ed   ; HL, en el primer canal libre
	res 1,(ix+000h)		;11f0   ; quita la marca: animada
	ld (ix+00ah),002h		;11f4   ; postura: 2
	and 001h		;11f8   ; A: solo los bits de 1
	jr z,pulga_choca_1		;11fa   ; si: adelante, a 0x11FF: la rutina: mira si se cae, y las teclas
	inc (ix+00ah)		;11fc   ; postura, uno mas
pulga_choca_1:
	ld hl,01096h		;11ff   ; la rutina: mira si se cae, y las teclas
	ld (ix+002h),l		;1202   ; guarda lo que hace
	ld (ix+003h),h		;1205   ; guarda lo que hace, byte alto
	set 3,(ix+000h)		;1208   ; pone la marca: en el suelo
	ret			;120c   ; fin de pulga_choca
pulga_dispara:		; En el aire, con el boton
	call mira_la_telarania		;120d   ; si la toca, sale la arania
	ret c			;1210   ; sale de pulga_dispara si mira_la_telarania vuelve con C
	ld a,(08e62h)		;1211   ; las teclas recien pulsadas
	bit 4,a		;1214   ; bit 4 de las teclas recien pulsadas?
	ret z			;1216   ; sale de pulga_dispara si es cero: las teclas recien pulsadas
	ld hl,(08b9bh)		;1217
	call pon_efecto		;121a   ; HL, en el primer canal libre
	push ix		;121d   ; guarda IX, que saldra en IY
	ld bc,00606h		;121f
	call sitio_mas_velocidad		;1222   ; con C de lado y B a lo alto
	ld a,003h		;1225
	call crea_una_ficha		;1227   ; del tipo A, en X = HL, Y = DE
	pop iy		;122a   ; IY, con lo que habia en IX
	ret nz			;122c   ; sale de pulga_dispara si no es cero: del tipo A, en X = HL, Y = DE
	ld (ix+010h),008h		;122d   ; cuenta atras: 8
	ld c,(iy+008h)		;1231   ; velocidad en X
	call con_signo_en_bc		;1234   ; C, a 16 bits
	ld e,c			;1237
	ld d,b			;1238
	ld c,(iy+009h)		;1239   ; velocidad en Y
	call con_signo_en_bc		;123c   ; C, a 16 bits
	ld l,c			;123f
	ld h,b			;1240
	call rumbo_de_una_diferencia		;1241   ; de ocho en ocho treintaidosavos
	call rumbo_a_velocidad		;1244   ; en X y en Y, de 16 bits
	ld a,(08e54h)		;1247   ; la velocidad en X del rumbo
	sla a		;124a   ; la velocidad en X del rumbo: x 2
	sla a		;124c   ; la velocidad en X del rumbo: x 2
	ld (ix+008h),a		;124e   ; guarda velocidad en X
	ld a,(08e56h)		;1251   ; la velocidad en Y del rumbo
	sla a		;1254   ; la velocidad en Y del rumbo: x 2
	sla a		;1256   ; la velocidad en Y del rumbo: x 2
	ld (ix+009h),a		;1258   ; guarda velocidad en Y
	ret			;125b   ; fin de pulga_dispara
pulga_oculta:		; Se la ha llevado el pterodactilo
	set 5,(ix+000h)		;125c   ; pone la marca: sin pintar
	ret			;1260   ; fin de pulga_oculta
pulga_en_la_telarania:		; Patalea; una pulga menos, y otra vez a la entrada
	ld a,001h		;1261   ; 1, para postura
	xor (ix+00ah)		;1263   ; postura
	ld (ix+00ah),a		;1266   ; guarda postura
	call cuenta_atras		;1269   ; acarreo mientras queda
	ret c			;126c   ; sale de pulga_en_la_telarania si cuenta_atras vuelve con C
	call guarda_donde_sale		;126d   ; la entrada del hoyo
	ld iy,05817h		;1270   ; las que quedan
	call uno_menos		;1274   ; en la fila IY
	ld a,001h		;1277   ; 1, para si se juega
	jr z,pulga_en_la_telarania_1		;1279   ; si: adelante, a 0x127C: si se juega
	xor a			;127b   ; A a cero, para si se juega
pulga_en_la_telarania_1:
	ld (08623h),a		;127c   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ret			;127f   ; fin de pulga_en_la_telarania
pulga_se_queda_quieta:		; Sin velocidad
	ld hl,01096h		;1280   ; la rutina: mira si se cae, y las teclas
	ld (ix+002h),l		;1283   ; guarda lo que hace
	ld (ix+003h),h		;1286   ; guarda lo que hace, byte alto
	res 1,(ix+000h)		;1289   ; quita la marca: animada
	ld (ix+00ah),000h		;128d   ; postura, a cero
	ld (ix+008h),000h		;1291   ; velocidad en X, a cero
	ld (ix+009h),000h		;1295   ; velocidad en Y, a cero
	ret			;1299   ; fin de pulga_se_queda_quieta
pesa:		; Un punto mas de caida, hasta 16
	xor a			;129a   ; A a cero, para contra que caracteres ha chocado
	ld (08e5ch),a		;129b   ; guarda contra que caracteres ha chocado
	ld bc,01010h		;129e
	call mueve_con_choque		;12a1   ; lo que pueda
	ret nz			;12a4   ; sale de pesa si mueve_con_choque vuelve con NZ
	ld a,(ix+009h)		;12a5   ; velocidad en Y
	inc a			;12a8   ; velocidad en Y + 1
	bit 7,a		;12a9   ; bit 7 de velocidad en Y?
	jr nz,pesa_1		;12ab   ; si: adelante, a 0x12B3: velocidad en Y
	cp 010h		;12ad   ; velocidad en Y: 0x10?
	jr c,pesa_1		;12af   ; si: adelante, a 0x12B3: velocidad en Y
	ld a,010h		;12b1   ; 0x10, para velocidad en Y
pesa_1:
	ld (ix+009h),a		;12b3   ; guarda velocidad en Y
	xor a			;12b6   ; A a cero y Z
	ret			;12b7   ; sale con A a cero y Z de pesa
mira_la_telarania:		; Si la toca, sale la arania
	ld a,(08e5ch)		;12b8   ; contra que caracteres ha chocado
	and 0f0h		;12bb   ; contra que caracteres ha chocado: solo los bits de 0xF0
	ret z			;12bd   ; sale de mira_la_telarania si es cero: contra que caracteres ha chocado
	ld hl,pulga_en_la_telarania		;12be   ; la rutina: patalea
	ld (ix+002h),l		;12c1   ; guarda lo que hace
	ld (ix+003h),h		;12c4   ; guarda lo que hace, byte alto
	set 2,(ix+000h)		;12c7   ; pone la marca: se la ha llevado algo
	res 1,(ix+000h)		;12cb   ; quita la marca: animada
	ld (ix+010h),019h		;12cf   ; cuenta atras: 0x19
	call saca_a_la_arania		;12d3   ; de la zona de la pulga
	ld a,003h		;12d6   ; 3, para si se juega
	ld (08623h),a		;12d8   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ld hl,(08b89h)		;12db   ; diez partituras
	call pon_efecto		;12de   ; HL, en el primer canal libre
	ld (ix+00ah),004h		;12e1   ; postura: 4
	scf			;12e5   ; acarreo: mira_la_telarania dice que no
	ret			;12e6   ; sale con acarreo de mira_la_telarania
saca_a_la_arania:		; De la zona de la pulga
	push ix		;12e7   ; guarda IX mientras llama a distancia_a_iy y compara
	ld iy,(08e4eh)		;12e9   ; la ficha de la pulga
	ld ix,(04473h)		;12ed   ; el hoyo que se juega
	ld b,(ix+019h)		;12f1   ; cuantas telaranias tiene el hoyo
	ld de,0001ah		;12f4   ; 26: para sumarlo
	add ix,de		;12f7   ; IX, 26 mas: a lo que sigue
saca_a_la_arania_1:
	push bc			;12f9   ; guarda BC mientras llama a distancia_a_iy y compara
	ld e,(ix+000h)		;12fa   ; X de la telarania
	ld d,(ix+001h)		;12fd   ; X, byte alto
	ld l,(ix+002h)		;1300   ; Y de la telarania
	ld h,(ix+003h)		;1303   ; Y, byte alto
	call distancia_a_iy		;1306   ; la mayor y la mitad de la menor
	ld bc,00030h		;1309
	call compara		;130c   ; acarreo si HL es menor que BC
	pop bc			;130f   ; BC otra vez, como en 0x12F9
	jr c,saca_a_la_arania_2		;1310   ; si: adelante, a 0x1319: X de su arania
	ld de,00008h		;1312   ; 8: para sumarlo
	add ix,de		;1315   ; IX, 8 mas: a lo que sigue
	djnz saca_a_la_arania_1		;1317   ; repite desde 0x12F9, B vueltas: X de la telarania
saca_a_la_arania_2:
	ld e,(ix+004h)		;1319   ; X de su arania
	ld d,(ix+005h)		;131c   ; X de su arania, byte alto
	ld l,(ix+006h)		;131f   ; Y de su arania
	ld h,(ix+007h)		;1322   ; Y de su arania, byte alto
	ld a,004h		;1325
	call crea_una_ficha		;1327   ; del tipo A, en X = HL, Y = DE
	pop ix		;132a   ; IX otra vez, como en 0x12E7
	ret			;132c   ; fin de saca_a_la_arania
a_otra_esquina:		; La contraria a la de IY
	xor a			;132d   ; A a cero, y sin acarreo
	bit 0,(iy+005h)		;132e   ; mira el bit 0: Y, byte alto
	jr nz,a_otra_esquina_1		;1332   ; no: adelante, a 0x1336: mira el bit 0: X, byte alto
	ld a,008h		;1334
a_otra_esquina_1:
	bit 0,(iy+007h)		;1336   ; mira el bit 0: X, byte alto
	jr nz,pon_en_la_esquina		;133a   ; no: la A
	add a,004h		;133c   ; A + 4
pon_en_la_esquina:		; La A: X e Y de la cabecera del hoyo
	ld h,000h		;133e
	ld l,a			;1340
	ld bc,(04473h)		;1341   ; el hoyo que se juega
	add hl,bc			;1345   ; HL + el hoyo que se juega
	ld de,00006h		;1346   ; 6: para sumarlo
	add hl,de			;1349   ; el hoyo que se juega + 6: para sumarlo
	ld a,(hl)			;134a   ; lee el byte que toca: X
	ld (ix+006h),a		;134b   ; guarda X
	inc hl			;134e   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;134f   ; lee el byte que toca: X, byte alto
	ld (ix+007h),a		;1350   ; guarda X, byte alto
	inc hl			;1353   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;1354   ; lee el byte que toca: Y
	ld (ix+004h),a		;1355   ; guarda Y
	inc hl			;1358   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;1359   ; lee el byte que toca: Y, byte alto
	ld (ix+005h),a		;135a   ; guarda Y, byte alto
	ret			;135d   ; fin de pon_en_la_esquina
velocidad_del_rumbo:		; De A, de 0 a 31
	call rumbo_a_velocidad		;135e   ; en X y en Y, de 16 bits
	ld a,(08e54h)		;1361   ; la velocidad en X del rumbo
	ld (ix+008h),a		;1364   ; guarda velocidad en X
	ld a,(08e56h)		;1367   ; la velocidad en Y del rumbo
	ld (ix+009h),a		;136a   ; guarda velocidad en Y
	ret			;136d   ; fin de velocidad_del_rumbo
avanza_con_rumbo:		; Mueve la ficha hacia A
	call rumbo_a_velocidad		;136e   ; en X y en Y, de 16 bits
	ld bc,(08e54h)		;1371   ; la velocidad en X del rumbo
	ld l,(ix+006h)		;1375   ; X
	ld h,(ix+007h)		;1378   ; X, byte alto
	add hl,bc			;137b   ; HL + la velocidad en X del rumbo
	ld (ix+006h),l		;137c   ; guarda X
	ld (ix+007h),h		;137f   ; guarda X, byte alto
	ld bc,(08e56h)		;1382   ; la velocidad en Y del rumbo
	ld l,(ix+004h)		;1386   ; Y
	ld h,(ix+005h)		;1389   ; Y, byte alto
	add hl,bc			;138c   ; HL + la velocidad en Y del rumbo
	ld (ix+004h),l		;138d   ; guarda Y
	ld (ix+005h),h		;1390   ; guarda Y, byte alto
	ret			;1393   ; fin de avanza_con_rumbo
rumbo_a_velocidad:		; En X y en Y, de 16 bits
	call fila_de_rumbos		;1394   ; HL, la pareja del rumbo A
	ld c,(hl)			;1397
	call con_signo_en_bc		;1398   ; C, a 16 bits
	ld (08e54h),bc		;139b   ; guarda la velocidad en X del rumbo
	inc hl			;139f   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;13a0
	call con_signo_en_bc		;13a1   ; C, a 16 bits
	ld (08e56h),bc		;13a4   ; guarda la velocidad en Y del rumbo
	ret			;13a8   ; fin de rumbo_a_velocidad
fila_de_rumbos:		; HL, la pareja del rumbo A
	and 01fh		;13a9   ; A: solo los bits de 0x1F
	ld l,a			;13ab
	ld h,000h		;13ac   ; H a cero, para multiplicar solo L
	add hl,hl			;13ae   ; HL x 2, y ya esta
	ld de,01615h		;13af   ; los 32
	add hl,de			;13b2   ; HL + los 32
	ret			;13b3   ; fin de fila_de_rumbos
rumbo_de_una_diferencia:		; De ocho en ocho treintaidosavos
	ld a,e			;13b4   ; DE es cero?
	or d			;13b5   ; cero si los dos bytes de DE lo son
	jr z,rumbo_de_una_diferencia_4		;13b6   ; si: adelante, a 0x13D4
	bit 7,d		;13b8   ; bit 7 de D?
	jr z,rumbo_de_una_diferencia_2		;13ba   ; no: adelante, a 0x13C8
	ld a,l			;13bc
	or h			;13bd
	jr z,rumbo_de_una_diferencia_1		;13be   ; si: adelante, a 0x13C6
	bit 7,h		;13c0   ; bit 7 de H?
	jr nz,rumbo_de_una_diferencia_12		;13c2   ; si: adelante, a 0x13F1
	jr rumbo_de_una_diferencia_10		;13c4   ; adelante, a 0x13EB
rumbo_de_una_diferencia_1:
	jr rumbo_de_una_diferencia_11		;13c6   ; adelante, a 0x13EE
rumbo_de_una_diferencia_2:
	ld a,l			;13c8
	or h			;13c9
	jr z,rumbo_de_una_diferencia_3		;13ca   ; si: adelante, a 0x13D2
	bit 7,h		;13cc   ; bit 7 de H?
	jr nz,rumbo_de_una_diferencia_6		;13ce   ; si: adelante, a 0x13DF
	jr rumbo_de_una_diferencia_8		;13d0   ; adelante, a 0x13E5
rumbo_de_una_diferencia_3:
	jr rumbo_de_una_diferencia_7		;13d2   ; adelante, a 0x13E2
rumbo_de_una_diferencia_4:
	ld a,l			;13d4
	or h			;13d5
	jr z,rumbo_de_una_diferencia_5		;13d6   ; si: adelante, a 0x13DC
	bit 7,h		;13d8   ; bit 7 de H?
	jr z,rumbo_de_una_diferencia_9		;13da   ; no: adelante, a 0x13E8
rumbo_de_una_diferencia_5:
	ld a,000h		;13dc
	ret			;13de   ; fin de rumbo_de_una_diferencia
rumbo_de_una_diferencia_6:
	ld a,004h		;13df
	ret			;13e1   ; fin de rumbo_de_una_diferencia
rumbo_de_una_diferencia_7:
	ld a,008h		;13e2
	ret			;13e4   ; fin de rumbo_de_una_diferencia
rumbo_de_una_diferencia_8:
	ld a,00ch		;13e5
	ret			;13e7   ; fin de rumbo_de_una_diferencia
rumbo_de_una_diferencia_9:
	ld a,010h		;13e8
	ret			;13ea   ; fin de rumbo_de_una_diferencia
rumbo_de_una_diferencia_10:
	ld a,014h		;13eb
	ret			;13ed   ; fin de rumbo_de_una_diferencia
rumbo_de_una_diferencia_11:
	ld a,018h		;13ee
	ret			;13f0   ; fin de rumbo_de_una_diferencia
rumbo_de_una_diferencia_12:
	ld a,01ch		;13f1
	ret			;13f3   ; fin de rumbo_de_una_diferencia
centro_de_la_figura:		; DE, X; HL, Y
	ld l,(ix+00bh)		;13f4   ; tipo
	ld c,(ix+00ah)		;13f7   ; postura
	call busca_dibujo		;13fa   ; HL, el del tipo L y la postura C
	sla b		;13fd   ; B: x 2
	sra c		;13ff   ; C: entre 2, con signo
	ld a,c			;1401
	ld c,b			;1402
	ld b,000h		;1403   ; B a cero: solo cuenta C
	ld l,(ix+006h)		;1405   ; X
	ld h,(ix+007h)		;1408   ; X, byte alto
	add hl,bc			;140b   ; HL + BC
	ex de,hl			;140c   ; HL pasa a DE: X, byte alto
	ld c,a			;140d
	ld l,(ix+004h)		;140e   ; Y
	ld h,(ix+005h)		;1411   ; Y, byte alto
	add hl,bc			;1414   ; HL + BC
	ret			;1415   ; fin de centro_de_la_figura
centro_de_la_figura_1:
	ld e,(ix+006h)		;1416   ; X
	ld d,(ix+007h)		;1419   ; X, byte alto
	ld l,(ix+004h)		;141c   ; Y
	ld h,(ix+005h)		;141f   ; Y, byte alto
distancia_a_iy:		; La mayor y la mitad de la menor
	ld c,(iy+004h)		;1422   ; Y
	ld b,(iy+005h)		;1425   ; Y, byte alto
	or a			;1428   ; sin acarreo, para restar bien
	sbc hl,bc		;1429   ; HL - BC
	call c,cambia_el_signo		;142b   ; de HL
	ex de,hl			;142e   ; HL pasa a DE: de HL
	ld c,(iy+006h)		;142f   ; X
	ld b,(iy+007h)		;1432   ; X, byte alto
	or a			;1435   ; sin acarreo, para restar bien
	sbc hl,bc		;1436   ; HL - BC
	call c,cambia_el_signo		;1438   ; de HL
	jp distancia_aproximada		;143b   ; HL mas la mitad de lo menor
mueve_con_choque:		; Lo que pueda; en +01, por donde ha chocado
	ld (ix+001h),000h		;143e   ; contra que ha chocado, a cero
mueve_con_choque_1:
	push bc			;1442   ; guarda BC mientras llama a sitio_mas_velocidad
	ld c,(ix+008h)		;1443   ; velocidad en X
	ld b,(ix+009h)		;1446   ; velocidad en Y
	call sitio_mas_velocidad		;1449   ; con C de lado y B a lo alto
	pop bc			;144c   ; BC otra vez: las cuatro esquinas de la ficha
	push bc			;144d   ; guarda BC mientras llama a mira_alrededor
	call mira_alrededor		;144e   ; las cuatro esquinas de la ficha
	pop bc			;1451   ; BC otra vez: velocidad en X
	jr c,mueve_con_choque_2		;1452   ; si: adelante, a 0x1468: DE, X
	ld a,(ix+008h)		;1454   ; velocidad en X
	call un_paso_menos		;1457   ; acerca A a cero
	ld (ix+008h),a		;145a   ; guarda velocidad en X
	ld a,(ix+009h)		;145d   ; velocidad en Y
	call un_paso_menos		;1460   ; acerca A a cero
	ld (ix+009h),a		;1463   ; guarda velocidad en Y
	jr mueve_con_choque_3		;1466   ; adelante, a 0x146D: velocidad en X
mueve_con_choque_2:
	call guarda_el_sitio		;1468   ; DE, X
	jr mueve_con_choque_4		;146b   ; adelante, a 0x1475: contra que ha chocado
mueve_con_choque_3:
	ld a,(ix+008h)		;146d   ; velocidad en X
	or (ix+009h)		;1470   ; velocidad en Y
	jr nz,mueve_con_choque_1		;1473   ; no: atras, a 0x1442: velocidad en X
mueve_con_choque_4:
	ld a,(ix+001h)		;1475   ; contra que ha chocado
	or a			;1478   ; contra que ha chocado: es cero?
	ret z			;1479   ; sale de mueve_con_choque si es cero: contra que ha chocado
	ld (ix+008h),000h		;147a   ; velocidad en X, a cero
	ld (ix+009h),000h		;147e   ; velocidad en Y, a cero
	ret			;1482   ; fin de mueve_con_choque
guarda_el_sitio:		; DE, X; HL, Y
	ld (ix+006h),e		;1483   ; guarda X
	ld (ix+007h),d		;1486   ; guarda X, byte alto
	ld (ix+004h),l		;1489   ; guarda Y
	ld (ix+005h),h		;148c   ; guarda Y, byte alto
	ret			;148f   ; fin de guarda_el_sitio
lee_el_sitio:		; DE, X; HL, Y
	ld e,(ix+006h)		;1490   ; X
	ld d,(ix+007h)		;1493   ; X, byte alto
	ld l,(ix+004h)		;1496   ; Y
	ld h,(ix+005h)		;1499   ; Y, byte alto
	ret			;149c   ; fin de lee_el_sitio
sitio_mas_velocidad:		; Con C de lado y B a lo alto
	ld a,b			;149d
	call con_signo_en_bc		;149e   ; C, a 16 bits
	ld l,(ix+006h)		;14a1   ; X
	ld h,(ix+007h)		;14a4   ; X, byte alto
	add hl,bc			;14a7   ; HL + BC
	ex de,hl			;14a8   ; HL pasa a DE: X, byte alto
	ld c,a			;14a9
	call con_signo_en_bc		;14aa   ; C, a 16 bits
	ld l,(ix+004h)		;14ad   ; Y
	ld h,(ix+005h)		;14b0   ; Y, byte alto
	add hl,bc			;14b3   ; HL + BC
	ret			;14b4   ; fin de sitio_mas_velocidad
cuenta_atras:		; Acarreo mientras queda
	ld a,(ix+010h)		;14b5   ; cuenta atras
	or a			;14b8   ; cuenta atras: es cero?
	jr nz,cuenta_atras_1		;14b9   ; no: adelante, a 0x14BF: cuenta atras, uno menos
	ld (ix+010h),c		;14bb   ; guarda cuenta atras
	ret			;14be   ; fin de cuenta_atras
cuenta_atras_1:
	dec (ix+010h)		;14bf   ; cuenta atras, uno menos
	scf			;14c2   ; acarreo: cuenta_atras dice que no
	ret			;14c3   ; sale con acarreo de cuenta_atras
cuenta_atras_al_azar:		; Acarreo mientras queda
	ld a,(ix+011h)		;14c4   ; cuenta hasta cambiar de giro
	or a			;14c7   ; cuenta hasta cambiar de giro: es cero?
	jr nz,cuenta_atras_al_azar_1		;14c8   ; no: adelante, a 0x14D2: cuenta hasta cambiar de giro, uno menos
	call azar		;14ca   ; un numero al azar en A
	and c			;14cd
	ld (ix+011h),a		;14ce   ; guarda cuenta hasta cambiar de giro
	ret			;14d1   ; fin de cuenta_atras_al_azar
cuenta_atras_al_azar_1:
	dec (ix+011h)		;14d2   ; cuenta hasta cambiar de giro, uno menos
	scf			;14d5   ; acarreo: cuenta_atras_al_azar dice que no
	ret			;14d6   ; sale con acarreo de cuenta_atras_al_azar
mira_alrededor:		; Las cuatro esquinas de la ficha
	push bc			;14d7   ; guarda BC mientras llama a mira_el_mapa
	push de			;14d8   ; guarda DE mientras llama a mira_el_mapa
	push hl			;14d9   ; guarda HL mientras llama a mira_el_mapa
	call mira_el_mapa		;14da   ; acarreo si ese punto esta libre
	pop hl			;14dd   ; HL otra vez: pone el bit 0: contra que ha chocado
	pop de			;14de   ; DE otra vez: pone el bit 0: contra que ha chocado
	pop bc			;14df   ; BC otra vez: pone el bit 0: contra que ha chocado
	jr c,mira_alrededor_1		;14e0   ; si: adelante, a 0x14E7: el punto a C de lado y B a lo alto
	set 0,(ix+001h)		;14e2   ; pone el bit 0: contra que ha chocado
	ret			;14e6   ; fin de mira_alrededor
mira_alrededor_1:
	dec b			;14e7
	dec c			;14e8
	push bc			;14e9   ; guarda BC mientras llama a mira_a_esa_distancia
	ld c,000h		;14ea
	call mira_a_esa_distancia		;14ec   ; el punto a C de lado y B a lo alto
	pop bc			;14ef   ; BC otra vez: pone el bit 1: contra que ha chocado
	jr c,mira_alrededor_2		;14f0   ; si: adelante, a 0x14F7: el punto a C de lado y B a lo alto
	set 1,(ix+001h)		;14f2   ; pone el bit 1: contra que ha chocado
	ret			;14f6   ; fin de mira_alrededor
mira_alrededor_2:
	push bc			;14f7   ; guarda BC mientras llama a mira_a_esa_distancia
	srl b		;14f8   ; B: entre 2
	call mira_a_esa_distancia		;14fa   ; el punto a C de lado y B a lo alto
	pop bc			;14fd   ; BC otra vez: pone el bit 4: contra que ha chocado
	jr c,mira_alrededor_3		;14fe   ; si: adelante, a 0x1505: el punto a C de lado y B a lo alto
	set 4,(ix+001h)		;1500   ; pone el bit 4: contra que ha chocado
	ret			;1504   ; fin de mira_alrededor
mira_alrededor_3:
	push bc			;1505   ; guarda BC mientras llama a mira_a_esa_distancia
	ld b,000h		;1506
	call mira_a_esa_distancia		;1508   ; el punto a C de lado y B a lo alto
	pop bc			;150b   ; BC otra vez: pone el bit 2: contra que ha chocado
	jr c,mira_alrededor_4		;150c   ; si: adelante, a 0x1512: el punto a C de lado y B a lo alto
	set 2,(ix+001h)		;150e   ; pone el bit 2: contra que ha chocado
mira_alrededor_4:
	call mira_a_esa_distancia		;1512   ; el punto a C de lado y B a lo alto
	jr c,mira_alrededor_5		;1515   ; si: adelante, a 0x151B: contra que ha chocado
	set 3,(ix+001h)		;1517   ; pone el bit 3: contra que ha chocado
mira_alrededor_5:
	ld a,(ix+001h)		;151b   ; contra que ha chocado
	and 00ch		;151e   ; contra que ha chocado: solo los bits de 0x0C
	jr nz,mira_alrededor_6		;1520   ; no: adelante, a 0x1523
	ccf			;1522   ; el acarreo, del reves: ahora avisa de lo contrario
mira_alrededor_6:
	ret			;1523   ; sale con el acarreo del reves de mira_alrededor
mira_a_esa_distancia:		; El punto a C de lado y B a lo alto
	push de			;1524   ; guarda DE mientras llama a mira_el_mapa
	push hl			;1525   ; guarda HL mientras llama a mira_el_mapa
	ld a,b			;1526
	ld b,000h		;1527   ; B a cero: solo cuenta C
	add hl,bc			;1529   ; HL + BC
	ld c,a			;152a
	ex de,hl			;152b   ; HL pasa a DE, y al reves
	add hl,bc			;152c   ; HL + BC
	ex de,hl			;152d   ; HL pasa a DE, y al reves
	call mira_el_mapa		;152e   ; acarreo si ese punto esta libre
	pop hl			;1531   ; HL otra vez, como en 0x1525
	pop de			;1532   ; DE otra vez, como en 0x1524
	ret			;1533   ; fin de mira_a_esa_distancia
mira_si_sale_por_arriba:		; Acarreo si Y es menor que 16
	push hl			;1534   ; guarda HL: hace falta para otra cosa
	ld bc,00010h		;1535   ; 16: para restarlo
	or a			;1538   ; sin acarreo, para restar bien
	sbc hl,bc		;1539   ; HL - 16: para restarlo
	pop hl			;153b   ; HL otra vez, como en 0x1534
	ret			;153c   ; fin de mira_si_sale_por_arriba
mira_el_mapa:		; Acarreo si ese punto esta libre
	call mira_si_sale_por_arriba		;153d   ; acarreo si Y es menor que 16
	jr nc,mira_el_mapa_1		;1540   ; no: adelante, a 0x1544: A, el caracter de X = DE, Y = HL
	ccf			;1542   ; el acarreo, del reves: ahora avisa de lo contrario
	ret			;1543   ; sale con el acarreo del reves de mira_el_mapa
mira_el_mapa_1:
	push de			;1544   ; guarda DE mientras llama a loseta_del_mapa
	push hl			;1545   ; guarda HL mientras llama a loseta_del_mapa
	call loseta_del_mapa		;1546   ; A, el caracter de X = DE, Y = HL
	pop hl			;1549   ; HL otra vez, como en 0x1545
	pop de			;154a   ; DE otra vez, como en 0x1544
	cp 039h		;154b   ; 0x39?
	ret c			;154d   ; sale de mira_el_mapa si es menor
	ld c,002h		;154e
	bit 3,l		;1550   ; bit 3 de L?
	jr z,mira_el_mapa_2		;1552   ; no: adelante, a 0x1556
	ld c,008h		;1554
mira_el_mapa_2:
	bit 3,e		;1556   ; bit 3 de E?
	jr z,mira_el_mapa_3		;1558   ; no: adelante, a 0x155C
	srl c		;155a   ; C: entre 2
mira_el_mapa_3:
	ld e,a			;155c
	ld d,000h		;155d   ; D a cero: solo cuenta E
	ld hl,0161ch		;155f   ; 0x161C: a lo que se suma
	add hl,de			;1562   ; 0x161C: a lo que se suma + DE
	ld a,(hl)			;1563   ; lee el byte que toca
	push af			;1564   ; guarda A y banderas: hace falta para otra cosa (contra que caracteres ha chocado)
	ld hl,08e5ch		;1565   ; contra que caracteres ha chocado
	or (hl)			;1568   ; 0x161C: a lo que se suma, junto con contra que caracteres ha chocado
	ld (hl),a			;1569   ; lo guarda en contra que caracteres ha chocado
	pop af			;156a   ; A y banderas otra vez, como en 0x1564
	and c			;156b
	ret nz			;156c   ; sale de mira_el_mapa si no es cero
	scf			;156d   ; acarreo: mira_el_mapa dice que no
	ret			;156e   ; sale con acarreo de mira_el_mapa
loseta_del_mapa:		; A, el caracter de X = DE, Y = HL
	ld c,e			;156f
	ld b,l			;1570
	call fila_del_mapa		;1571   ; HL, la casilla
	ld l,(hl)			;1574
	ld de,(0204ah)		;1575   ; donde estan las losetas
	ld h,000h		;1579   ; H a cero, para multiplicar solo L
	add hl,hl			;157b   ; x 4: donde estan las losetas
	add hl,hl			;157c   ; x 4: donde estan las losetas
	add hl,de			;157d   ; HL + donde estan las losetas
	ld a,b			;157e
	and 010h		;157f   ; A: solo los bits de 0x10
	jr z,loseta_del_mapa_1		;1581   ; si: adelante, a 0x1585
	inc hl			;1583   ; HL al byte siguiente, para la proxima
	inc hl			;1584   ; HL al byte siguiente, para la proxima
loseta_del_mapa_1:
	ld a,c			;1585
	and 010h		;1586   ; A: solo los bits de 0x10
	jr z,loseta_del_mapa_2		;1588   ; si: adelante, a 0x158B
	inc hl			;158a   ; HL al byte siguiente, que es el que toca
loseta_del_mapa_2:
	ld a,(hl)			;158b   ; lee el byte que toca
	ret			;158c   ; fin de loseta_del_mapa
fila_del_mapa:		; HL, la casilla
	ld a,0e0h		;158d
	and l			;158f
	srl h		;1590   ; H: entre 2
	rra			;1592   ; A: a la derecha: el bit 0 sale al acarreo
	ld l,a			;1593
	rl e		;1594   ; E: a la izquierda, con el acarreo
	rl d		;1596   ; D: a la izquierda, con el acarreo
	rl e		;1598   ; E: a la izquierda, con el acarreo
	rl d		;159a   ; D: a la izquierda, con el acarreo
	rl e		;159c   ; E: a la izquierda, con el acarreo
	rl d		;159e   ; D: a la izquierda, con el acarreo
	ld e,d			;15a0
	ld d,000h		;15a1   ; D a cero: solo cuenta E
	add hl,de			;15a3   ; HL + DE
	ld de,(02048h)		;15a4   ; donde esta el mapa del hoyo
	add hl,de			;15a8   ; HL + donde esta el mapa del hoyo
	ret			;15a9   ; fin de fila_del_mapa
elige_giro:		; Hacia donde hay mas sitio
	push de			;15aa   ; guarda DE mientras llama a mide_el_hueco
	push hl			;15ab   ; guarda HL mientras llama a mide_el_hueco
	push af			;15ac   ; guarda A y banderas mientras llama a mide_el_hueco
	sub 002h		;15ad   ; A - 2
	call mide_el_hueco		;15af   ; ocho pasos en esa direccion
	ld b,a			;15b2
	pop af			;15b3   ; A y banderas otra vez, como en 0x15AC
	pop hl			;15b4   ; HL otra vez: ocho pasos en esa direccion
	pop de			;15b5   ; DE otra vez: ocho pasos en esa direccion
	push bc			;15b6   ; guarda BC mientras llama a mide_el_hueco
	add a,002h		;15b7   ; A + 2
	call mide_el_hueco		;15b9   ; ocho pasos en esa direccion
	pop bc			;15bc   ; BC otra vez, como en 0x15B6
	sub b			;15bd
	jr z,elige_giro_1		;15be   ; si: adelante, a 0x15C3
	jp signo_de_a		;15c0   ; 1, 0 o -1
elige_giro_1:
	ld a,b			;15c3
	cp 008h		;15c4   ; 8?
	jr nz,elige_giro_2		;15c6   ; no: adelante, a 0x15CA: un numero al azar en A
	xor a			;15c8   ; A a cero y Z
	ret			;15c9   ; sale con A a cero y Z de elige_giro
elige_giro_2:
	cp 005h		;15ca   ; 5?
	jr c,elige_giro_3		;15cc   ; si: adelante, a 0x15D7
	call azar		;15ce   ; un numero al azar en A
	and 002h		;15d1   ; A: solo los bits de 2
	neg		;15d3   ; A, con el signo cambiado
	inc a			;15d5
	ret			;15d6   ; fin de elige_giro
elige_giro_3:
	ld a,010h		;15d7
	ret			;15d9   ; fin de elige_giro
mide_el_hueco:		; Ocho pasos en esa direccion
	push de			;15da   ; guarda DE mientras llama a fila_de_rumbos y con_signo_en_bc
	push hl			;15db   ; guarda HL mientras llama a fila_de_rumbos y con_signo_en_bc
	call fila_de_rumbos		;15dc   ; HL, la pareja del rumbo A
	ld c,(hl)			;15df
	sla c		;15e0   ; C: x 2
	call con_signo_en_bc		;15e2   ; C, a 16 bits
	ld (08e54h),bc		;15e5   ; guarda la velocidad en X del rumbo
	inc hl			;15e9   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;15ea
	sla c		;15eb   ; C: x 2
	call con_signo_en_bc		;15ed   ; C, a 16 bits
	ld (08e56h),bc		;15f0   ; guarda la velocidad en Y del rumbo
	pop hl			;15f4   ; HL otra vez: 8 vueltas
	pop de			;15f5   ; DE otra vez: 8 vueltas
	ld b,008h		;15f6   ; 8 vueltas
mide_el_hueco_1:
	push bc			;15f8   ; guarda BC mientras llama a mira_el_mapa
	ld bc,(08e54h)		;15f9   ; la velocidad en X del rumbo
	ex de,hl			;15fd   ; HL pasa a DE: la velocidad en X del rumbo
	add hl,bc			;15fe   ; HL + la velocidad en X del rumbo
	ex de,hl			;15ff   ; HL pasa a DE, y al reves
	ld bc,(08e56h)		;1600   ; la velocidad en Y del rumbo
	add hl,bc			;1604   ; HL + la velocidad en Y del rumbo
	push de			;1605   ; guarda DE mientras llama a mira_el_mapa
	push hl			;1606   ; guarda HL mientras llama a mira_el_mapa
	call mira_el_mapa		;1607   ; acarreo si ese punto esta libre
	pop hl			;160a   ; HL otra vez, como en 0x1606
	pop de			;160b   ; DE otra vez, como en 0x1605
	pop bc			;160c   ; BC otra vez, como en 0x15F8
	jr nc,mide_el_hueco_2		;160d   ; no: adelante, a 0x1611
	djnz mide_el_hueco_1		;160f   ; repite desde 0x15F8, 8 vueltas: la velocidad en X del rumbo
mide_el_hueco_2:
	ld a,008h		;1611   ; 8 menos B
	sub b			;1613   ; 8 menos B - B
	ret			;1614   ; fin de mide_el_hueco

; ----------------------------------------------------------------------
; DATOS rumbos: Los 32: velocidad en X y en Y
;   0x1615..0x1655  (64 bytes)
DATA_rumbos:
	defb 000h,0fch,001h,0fch,002h,0fch,003h,0fch,004h,0fch,004h,0fdh,004h,0feh,004h,0ffh	; 1615  ................
	defb 004h,000h,004h,001h,004h,002h,004h,003h,004h,004h,003h,004h,002h,004h,001h,004h	; 1625  ................
	defb 000h,004h,0ffh,004h,0feh,004h,0fdh,004h,0fch,004h,0fch,003h,0fch,002h,0fch,001h	; 1635  ................
	defb 0fch,000h,0fch,0ffh,0fch,0feh,0fch,0fdh,0fch,0fch,0fdh,0fch,0feh,0fch,001h,0fch	; 1645  ................

; ----------------------------------------------------------------------
; DATOS choque_de_cada_caracter: Que cuartos paran, desde el caracter 0x39;
;   0x80, telarania
;   0x1655..0x16c3  (110 bytes)
DATA_choque_de_cada_caracter:
	defb 00bh,00bh,007h,007h,00eh,00eh,00eh,00dh,00dh,00dh,00fh,00fh,00fh,00fh,00fh,00ah	; 1655  ................
	defb 005h,00ah,00ah,005h,00fh,00fh,00fh,00fh,00fh,003h,003h,003h,00fh,00fh,00fh,00ch	; 1665  ................
	defb 00ch,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 1675  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 1685  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 1695  ................
	defb 00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,080h	; 16a5  ................
	defb 080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h,080h	; 16b5  ..............

; ======================================================================
; CODIGO 0x16c3..0x186f  (428 bytes)
; ======================================================================


salta_a_hl:		; jp (hl)
	jp (hl)			;16c3   ; salta a donde diga HL
divide_24:		; HL y A entre C
	xor a			;16c4   ; A a cero, y sin acarreo
	ld d,a			;16c5
	ld b,010h		;16c6   ; 16 vueltas
divide_24_1:
	adc hl,hl		;16c8   ; HL + HL
	rla			;16ca   ; A: a la izquierda, con el acarreo
	rl d		;16cb   ; D: a la izquierda, con el acarreo
	sub c			;16cd
	ld e,a			;16ce
	ld a,d			;16cf
	sbc a,000h		;16d0   ; A - 0, con el acarreo
	jp c,divide_24_2		;16d2   ; si: adelante, a 0x16DD
	ld d,a			;16d5
	ld a,e			;16d6
	ccf			;16d7   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_24_1		;16d8   ; repite desde 0x16C8, 16 vueltas
	adc hl,hl		;16da   ; HL + HL
	ret			;16dc   ; fin de divide_24
divide_24_2:
	ld a,e			;16dd
	add a,c			;16de
	or a			;16df   ; sin acarreo
	djnz divide_24_1		;16e0   ; repite desde 0x16C8, 16 vueltas
	adc hl,hl		;16e2   ; HL + HL
	ret			;16e4   ; fin de divide_24
con_signo_en_bc:		; C, a 16 bits
	ld b,000h		;16e5   ; 0 vueltas
	bit 7,c		;16e7   ; bit 7 de C?
	ret z			;16e9   ; sale de con_signo_en_bc si es cero: 0 vueltas
	dec b			;16ea   ; 0 vueltas - 1
	ret			;16eb   ; fin de con_signo_en_bc
signo_de_a:		; 1, 0 o -1
	or a			;16ec   ; A es cero?
	ret z			;16ed   ; sale de signo_de_a si es cero
	bit 7,a		;16ee   ; bit 7 de A?
	jr z,signo_de_a_1		;16f0   ; no: adelante, a 0x16F5
	ld a,0ffh		;16f2
	ret			;16f4   ; fin de signo_de_a
signo_de_a_1:
	ld a,001h		;16f5
	ret			;16f7   ; fin de signo_de_a
un_paso_menos:		; Acerca A a cero
	or a			;16f8   ; A es cero?
	ret z			;16f9   ; sale de un_paso_menos si es cero
	bit 7,a		;16fa   ; bit 7 de A?
	jr nz,un_paso_menos_1		;16fc   ; si: adelante, a 0x1700
	dec a			;16fe
	ret			;16ff   ; fin de un_paso_menos
un_paso_menos_1:
	inc a			;1700
	ret			;1701   ; fin de un_paso_menos
distancia_aproximada:		; HL mas la mitad de lo menor
	push hl			;1702   ; guarda HL: hace falta para otra cosa
	or a			;1703   ; sin acarreo, para restar bien
	sbc hl,de		;1704   ; HL - DE
	pop hl			;1706   ; HL otra vez, como en 0x1702
	ret nc			;1707   ; sale de distancia_aproximada si no hay acarreo
	ex de,hl			;1708   ; HL pasa a DE, y al reves
	ret			;1709   ; fin de distancia_aproximada
compara:		; Acarreo si HL es menor que BC
	push hl			;170a   ; guarda HL: hace falta para otra cosa
	or a			;170b   ; sin acarreo, para restar bien
	sbc hl,bc		;170c   ; HL - BC
	pop hl			;170e   ; HL otra vez, como en 0x170A
	ret			;170f   ; fin de compara
cambia_el_signo:		; De HL
	push de			;1710   ; guarda DE: hace falta para otra cosa
cambia_el_signo_1:
	ex de,hl			;1711   ; HL pasa a DE, y al reves
	ld hl,00000h		;1712
	or a			;1715   ; sin acarreo, para restar bien
	sbc hl,de		;1716   ; HL - DE
	pop de			;1718   ; DE otra vez, como en 0x1710
	ret			;1719   ; fin de cambia_el_signo
resto:		; C, el resto de dividir DE entre A
	push hl			;171a   ; guarda HL: el bucle lo gasta
divide:		; DE entre A; el resto, en C
	ld b,010h		;171b   ; 16 vueltas
	ld c,000h		;171d
	ld l,a			;171f
divide_1:
	rl e		;1720   ; E: a la izquierda, con el acarreo
	rl d		;1722   ; D: a la izquierda, con el acarreo
	rl c		;1724   ; C: a la izquierda, con el acarreo
	ld a,c			;1726
	sub l			;1727
	jr c,divide_2		;1728   ; si: adelante, a 0x172B
	ld c,a			;172a
divide_2:
	djnz divide_1		;172b   ; repite desde 0x1720, 16 vueltas
	pop hl			;172d   ; HL otra vez, como en 0x171A
	ret			;172e   ; fin de divide
multiplica:		; HL = A x DE
	push bc			;172f   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;1730   ; 0: a lo que se suma
	ld b,008h		;1733   ; 8 vueltas
multiplica_1:
	rra			;1735   ; A: a la derecha: el bit 0 sale al acarreo
	jr nc,multiplica_2		;1736   ; no: adelante, a 0x1739
	add hl,de			;1738   ; 0: a lo que se suma + DE
multiplica_2:
	rl e		;1739   ; E: a la izquierda, con el acarreo
	rl d		;173b   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;173d   ; repite desde 0x1735, 8 vueltas
	pop bc			;173f   ; BC otra vez, como en 0x172F
	ret			;1740   ; fin de multiplica
multiplica_y_suma:		; HL = A x DE, mas el HL de antes
	push hl			;1741   ; guarda HL, que saldra en DE
	call multiplica		;1742   ; HL = A x DE
	pop de			;1745   ; DE, con lo que habia en HL
	add hl,de			;1746   ; HL + DE
	ret			;1747   ; fin de multiplica_y_suma
azar:		; Un numero al azar en A
	push hl			;1748   ; guarda HL: hace falta para otra cosa (la semilla del azar)
	push de			;1749   ; guarda DE: hace falta para otra cosa (la semilla del azar)
	ld de,(08e5dh)		;174a   ; la semilla del azar
	ld h,e			;174e   ; la semilla del azar, byte bajo, a H
	ld l,0fdh		;174f
	ld a,d			;1751   ; la semilla del azar, byte alto, a A
	sbc hl,de		;1752   ; HL - la semilla del azar
	sbc a,000h		;1754   ; la semilla del azar, byte alto - 0, con el acarreo
	sbc hl,de		;1756   ; HL - la semilla del azar
	sbc a,000h		;1758   ; la semilla del azar, byte alto - 0, con el acarreo
	ld e,a			;175a   ; la semilla del azar, byte alto, a E
	ld d,000h		;175b
	sbc hl,de		;175d   ; HL - DE
	jr nc,azar_1		;175f   ; no: adelante, a 0x1762: la semilla del azar
	inc hl			;1761   ; HL al byte siguiente, para la proxima
azar_1:
	ld (08e5dh),hl		;1762   ; guarda la semilla del azar
	ld a,l			;1765
	pop de			;1766   ; DE otra vez, como en 0x1749
	pop hl			;1767   ; HL otra vez, como en 0x1748
	ret			;1768   ; fin de azar
llena:		; BC bytes con A desde HL, y uno mas
	ld (hl),a			;1769   ; lo guarda donde apunta HL
	ld e,l			;176a
	ld d,h			;176b
	inc de			;176c   ; DE al byte siguiente, para la proxima
	dec bc			;176d   ; BC, al byte de antes
	ldir		;176e   ; copia BC bytes de HL a DE
	ret			;1770   ; fin de llena
en_dos_cifras:		; A, en B y C
	ld c,a			;1771
	and 00fh		;1772   ; A: solo los bits de 0x0F
	ld b,a			;1774
	srl c		;1775   ; C: entre 2
	srl c		;1777   ; C: entre 2
	srl c		;1779   ; C: entre 2
	srl c		;177b   ; C: entre 2
	ret			;177d   ; fin de en_dos_cifras
en_cuatro_cifras:		; DE, en B, C, D y E
	ld a,e			;177e
	call en_dos_cifras		;177f   ; A, en B y C
	push bc			;1782   ; guarda BC, que saldra en DE
	ld a,d			;1783
	call en_dos_cifras		;1784   ; A, en B y C
	pop de			;1787   ; DE, con lo que habia en BC
	ret			;1788   ; fin de en_cuatro_cifras
suma_cifras:		; Las C cifras de HL a las de DE
	ld b,000h		;1789   ; 0 vueltas
	add hl,bc			;178b   ; HL + BC
	ex de,hl			;178c   ; HL pasa a DE: 0 vueltas
	add hl,bc			;178d   ; HL + BC
	ld b,c			;178e
	ld c,000h		;178f
suma_cifras_1:
	dec hl			;1791   ; HL, al byte de antes
	dec de			;1792   ; DE, al byte de antes
	ld a,(de)			;1793   ; lee el byte que toca
	add a,(hl)			;1794
	add a,c			;1795
	ld c,000h		;1796
	cp 00ah		;1798   ; 0x0A?
	jr c,suma_cifras_2		;179a   ; si: adelante, a 0x179F
	inc c			;179c
	sub 00ah		;179d   ; A - 0x0A
suma_cifras_2:
	ld (de),a			;179f   ; lo guarda donde apunta DE
	djnz suma_cifras_1		;17a0   ; repite desde 0x1791, 256 vueltas
	xor a			;17a2   ; A a cero, y sin acarreo
	or c			;17a3
	ret			;17a4   ; fin de suma_cifras
espera:		; BC vueltas
	dec c			;17a5
	jr nz,espera		;17a6   ; no: BC vueltas
	djnz espera		;17a8   ; repite desde 0x17A5, B vueltas
	ret			;17aa   ; fin de espera
compara_cifras:		; B bytes
	ld a,(de)			;17ab   ; lee el byte que toca
	sub (hl)			;17ac
	ret nz			;17ad   ; sale de compara_cifras si no es cero
	inc de			;17ae   ; DE al byte siguiente, para la proxima
	inc hl			;17af   ; HL al byte siguiente, para la proxima
	djnz compara_cifras		;17b0   ; repite desde 0x17AB, B vueltas
	ret			;17b2   ; fin de compara_cifras
calcula_la_clave:		; Pagina, linea y columna, y sus cuatro letras
	call azar		;17b3   ; un numero al azar en A
	and 001h		;17b6   ; A: solo los bits de 1
	ld (0188dh),a		;17b8   ; guarda la pagina, 0 o 1
	ld l,a			;17bb
	ld h,000h		;17bc
	ld bc,(0186fh)		;17be   ; lo que suma la letra de la linea
	add hl,bc			;17c2   ; HL + lo que suma la letra de la linea
	ld (0188bh),hl		;17c3   ; guarda lo que se suma a la clave, segun la pagina
	call azar		;17c6   ; un numero al azar en A
	ld e,a			;17c9
	ld d,000h		;17ca
	ld a,01ah		;17cc
	call resto		;17ce   ; C, el resto de dividir DE entre A
	ld b,000h		;17d1
	ld (0188eh),bc		;17d3   ; guarda la linea de la clave
	call azar		;17d7   ; un numero al azar en A
	ld e,a			;17da
	ld d,000h		;17db
	ld a,009h		;17dd
	call resto		;17df   ; C, el resto de dividir DE entre A
	ld b,000h		;17e2
	ld (01890h),bc		;17e4   ; guarda la columna de la clave
	ld hl,(0188eh)		;17e8   ; la linea de la clave
	call por_16		;17eb   ; HL
	ex de,hl			;17ee   ; HL pasa a DE: HL
	ld hl,(01890h)		;17ef   ; la columna de la clave
	call por_32		;17f2   ; HL
	add hl,de			;17f5   ; HL + DE
	ex de,hl			;17f6   ; HL pasa a DE: HL
	ld hl,(0188bh)		;17f7   ; lo que se suma a la clave, segun la pagina
	call por_8		;17fa   ; HL
	add hl,de			;17fd   ; HL + DE
	call letra_de_la_clave		;17fe   ; una de las 26 de la tabla
	ld hl,(0188eh)		;1801   ; la linea de la clave
	inc hl			;1804   ; HL al byte siguiente de la linea de la clave
	call por_16		;1805   ; HL
	ld de,(01890h)		;1808   ; la columna de la clave
	add hl,de			;180c   ; HL + la columna de la clave
	ld de,00008h		;180d   ; 8: para sumarlo
	add hl,de			;1810   ; la columna de la clave + 8: para sumarlo
	ld de,(0188bh)		;1811   ; lo que se suma a la clave, segun la pagina
	add hl,de			;1815   ; la columna de la clave + lo que se suma a la clave
	call letra_de_la_clave		;1816   ; una de las 26 de la tabla
	ld hl,(0188eh)		;1819   ; la linea de la clave
	add hl,hl			;181c   ; x 2: la linea de la clave
	ex de,hl			;181d   ; HL pasa a DE: la linea de la clave
	ld hl,(01890h)		;181e   ; la columna de la clave
	add hl,hl			;1821   ; x 2: la columna de la clave
	add hl,de			;1822   ; la columna de la clave + la linea de la clave
	ld de,00004h		;1823   ; 4: para sumarlo
	add hl,de			;1826   ; la columna de la clave + 4: para sumarlo
	ex de,hl			;1827   ; HL pasa a DE: la columna de la clave
	ld hl,(0188bh)		;1828   ; lo que se suma a la clave, segun la pagina
	call por_4		;182b   ; HL
	add hl,de			;182e   ; HL + DE
	call por_16		;182f   ; HL
	call letra_de_la_clave		;1832   ; una de las 26 de la tabla
	ld a,c			;1835
	add a,003h		;1836   ; A + 3
	ld e,a			;1838
	ld d,000h		;1839   ; D a cero: solo cuenta E
	ld hl,(0188eh)		;183b   ; la linea de la clave
	add hl,de			;183e   ; la linea de la clave + DE
	ex de,hl			;183f   ; HL pasa a DE: la linea de la clave
	ld hl,(01890h)		;1840   ; la columna de la clave
	add hl,hl			;1843   ; x 2: la columna de la clave
	add hl,de			;1844   ; la columna de la clave + la linea de la clave
	call letra_de_la_clave		;1845   ; una de las 26 de la tabla
	ld a,(0188dh)		;1848   ; la pagina, 0 o 1
	ld bc,(0188eh)		;184b   ; la linea de la clave
	ld de,(01890h)		;184f   ; la columna de la clave
	ret			;1853   ; fin de calcula_la_clave
letra_de_la_clave:		; Una de las 26 de la tabla
	ex de,hl			;1854   ; HL pasa a DE, y al reves
	ld a,01ah		;1855
	call resto		;1857   ; C, el resto de dividir DE entre A
	ld b,000h		;185a   ; B a cero: solo cuenta C
	ld hl,01871h		;185c   ; las 26 de las que sale la respuesta
	add hl,bc			;185f   ; las 26 de las que sale la respuesta + BC
	ld a,(hl)			;1860   ; lee las 26 de las que sale la respuesta
	sub 037h		;1861   ; las 26 de las que sale la respuesta - 0x37
	ld (iy+000h),a		;1863   ; guarda una letra de la respuesta
	inc iy		;1866   ; IY al byte siguiente
	ret			;1868   ; fin de letra_de_la_clave
por_32:		; HL
	add hl,hl			;1869   ; HL x 2, y quedan 4
por_16:		; HL
	add hl,hl			;186a   ; HL x 2, y quedan 3
por_8:		; HL
	add hl,hl			;186b   ; HL x 2, y quedan 2
por_4:		; HL
	add hl,hl			;186c   ; HL x 2, y quedan 1
	add hl,hl			;186d   ; HL x 2, y ya esta
	ret			;186e   ; fin de por_4

; ----------------------------------------------------------------------
; DATOS suma_de_la_linea: Lo que se le suma a la linea de la clave
;   0x186f..0x1871  (2 bytes)
DATA_suma_de_la_linea:
	defb 007h,000h	; 186f

; ----------------------------------------------------------------------
; DATOS letras_de_la_clave: Las 26 de las que sale la respuesta
;   0x1871..0x188b  (26 bytes)
DATA_letras_de_la_clave:
	defb 045h,049h,041h,044h,046h,048h,04ah,043h,042h,047h,044h,047h,046h,041h,049h,043h	; 1871  EIADFHJCBGDGFAIC
	defb 042h,045h,048h,04ah,04ah,046h,042h,045h,047h,043h	; 1881  BEHJJFBEGC

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_clave: Pagina, linea y columna, mientras se calcula
;   0x188b..0x1892  (7 bytes)
DATA_cuentas_de_la_clave:
	defb 000h,000h,000h,000h,000h,000h,000h	; 188b

; ======================================================================
; CODIGO 0x1892..0x19f3  (353 bytes)
; ======================================================================


vuelta_principal:		; Prepara el sonido, y a dar vueltas
	ld a,0a0h		;1892
	call borra_la_pantalla		;1894   ; todo, con el color A
	call calla		;1897   ; los tres canales
una_vuelta:		; Teclas, lo que toque, y pintar
	ld hl,(08e5fh)		;189a   ; las vueltas desde que se puso a cero
	inc hl			;189d   ; HL al byte siguiente de las vueltas desde que se puso a cero
	ld (08e5fh),hl		;189e   ; guarda las vueltas desde que se puso a cero
	ld a,(092a6h)		;18a1   ; las teclas pulsadas
	ld (08e61h),a		;18a4   ; guarda las teclas de la vuelta anterior
	call lee_o_reproduce		;18a7   ; las teclas de verdad o las grabadas
	ld a,(08e61h)		;18aa   ; las teclas de la vuelta anterior
	ld hl,092a6h		;18ad   ; las teclas pulsadas
	xor (hl)			;18b0   ; las teclas de la vuelta anterior, comparado, bit a bit, con las teclas pulsadas
	and (hl)			;18b1   ; las teclas de la vuelta anterior, solo lo comun con las teclas pulsadas
	ld (08e62h),a		;18b2   ; guarda las teclas recien pulsadas
	ld hl,(0205eh)		;18b5   ; por donde sigue el programa en la proxima vuelta
	call salta_a_hl		;18b8   ; jp
	ld a,(02052h)		;18bb   ; marcas de como se pinta
	bit 1,a		;18be   ; bit 1 de marcas de como se pinta?
	jr z,pinta_el_juego		;18c0   ; no: mueve las fichas y saca el cuadro
	ld bc,007d0h		;18c2
	call espera		;18c5   ; BC vueltas
	jr pinta_los_marcadores		;18c8   ; los que hayan cambiado
pinta_el_juego:		; Mueve las fichas y saca el cuadro
	call mueve_las_fichas		;18ca   ; cada una, con su rutina
	call saca_una_imagen		;18cd   ; la ventana, las fichas y a la pantalla
pinta_los_marcadores:		; Los que hayan cambiado
	ld hl,(0205ch)		;18d0   ; el control que hay que pintar
	call pinta_un_control		;18d3   ; HL, y los que cuelgan de el
	jr una_vuelta		;18d6   ; teclas, lo que toque, y pintar
mueve_las_fichas:		; Cada una, con su rutina
	ld ix,08e75h		;18d8   ; las fichas
mueve_las_fichas_1:
	ld a,(ix+000h)		;18dc   ; marcas
	cp 0ffh		;18df   ; es 0xFF? (marcas)
	ret z			;18e1   ; sale de mueve_las_fichas si es igual (marcas)
	bit 7,a		;18e2   ; bit 7 de marcas?
	jr z,mueve_las_fichas_2		;18e4   ; no: adelante, a 0x18FC
	push ix		;18e6   ; guarda IX mientras llama a salta_a_hl
	ld l,(ix+002h)		;18e8   ; lo que hace
	ld h,(ix+003h)		;18eb   ; lo que hace, byte alto
	ld a,l			;18ee   ; lo que hace, a A
	or h			;18ef   ; lo que hace, junto con lo que hace, byte alto
	call nz,salta_a_hl		;18f0   ; jp
	pop ix		;18f3   ; IX otra vez: animada
	bit 1,(ix+000h)		;18f5   ; animada?
	call nz,pasa_la_animacion		;18f9   ; la postura siguiente de su lista
mueve_las_fichas_2:
	ld bc,00012h		;18fc   ; 18: para sumarlo
	add ix,bc		;18ff   ; IX, 18 mas: a lo que sigue
	jp mueve_las_fichas_1		;1901   ; atras, a 0x18DC: marcas
pasa_la_animacion:		; La postura siguiente de su lista
	ld l,(ix+00ch)		;1904   ; animacion
	ld h,(ix+00dh)		;1907   ; animacion, byte alto
	ld a,l			;190a   ; animacion, a A
	or h			;190b   ; animacion, junto con animacion, byte alto
	ret z			;190c   ; sale de pasa_la_animacion si es cero
	ld c,(ix+00eh)		;190d   ; por donde va la animacion
	ld b,000h		;1910   ; B a cero: solo cuenta C
	add hl,bc			;1912   ; HL + BC
	ld a,(hl)			;1913   ; lee el byte que toca
	cp 0ffh		;1914   ; es 0xFF?
	ret z			;1916   ; sale de pasa_la_animacion si es igual
	cp 0feh		;1917   ; 0xFE?
	jr z,pasa_la_animacion_1		;1919   ; si: adelante, a 0x1926: animacion
	cp 0fdh		;191b   ; 0xFD?
	jr z,pasa_la_animacion_2		;191d   ; si: adelante, a 0x1935: animacion
	ld (ix+00ah),a		;191f   ; guarda postura
	inc (ix+00eh)		;1922   ; por donde va la animacion, uno mas
	ret			;1925   ; fin de pasa_la_animacion
pasa_la_animacion_1:
	ld l,(ix+00ch)		;1926   ; animacion
	ld h,(ix+00dh)		;1929   ; animacion, byte alto
	ld a,(hl)			;192c   ; lee el byte que toca: postura
	ld (ix+00ah),a		;192d   ; guarda postura
	ld (ix+00eh),001h		;1930   ; por donde va la animacion: 1
	ret			;1934   ; fin de pasa_la_animacion
pasa_la_animacion_2:
	inc hl			;1935   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;1936   ; lee el byte que toca: animacion
	ld (ix+00ch),a		;1937   ; guarda animacion
	inc hl			;193a   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;193b   ; lee el byte que toca: animacion, byte alto
	ld (ix+00dh),a		;193c   ; guarda animacion, byte alto
	ld (ix+00eh),000h		;193f   ; por donde va la animacion, a cero
	jr pasa_la_animacion		;1943   ; la postura siguiente de su lista
espera_a_soltar:		; Hasta que no hay nada pulsado
	ld a,(092a6h)		;1945   ; las teclas pulsadas
	or a			;1948   ; las teclas pulsadas: es cero?
	ret z			;1949   ; sale de espera_a_soltar si es cero: las teclas pulsadas
	call lee_los_mandos		;194a   ; teclas, y palanca si se ha elegido
	xor a			;194d   ; A a cero, para las teclas recien pulsadas
	ld (08e62h),a		;194e   ; guarda las teclas recien pulsadas
	jr espera_a_soltar		;1951   ; hasta que no hay nada pulsado
suelto_graba:		; Empieza a grabar las teclas; nadie la llama
	ld a,001h		;1953
	jr reproduce_1		;1955   ; adelante, a 0x1959: que se hace con las teclas
reproduce:		; Las teclas grabadas en HL
	ld a,002h		;1957   ; 2, para que se hace con las teclas: 1 grabar, 2 reproducir
reproduce_1:
	ld (019f3h),a		;1959   ; guarda que se hace con las teclas: 1 grabar, 2 reproducir
	ld (019f4h),hl		;195c   ; guarda por donde van las teclas grabadas
	dec bc			;195f   ; BC, al byte de antes
	ld a,0feh		;1960   ; 0xFE, para cuantas vueltas quedan de esta tecla
	and c			;1962   ; 0xFE, solo lo comun con C
	ld c,a			;1963   ; 0xFE, para cuantas vueltas quedan de esta tecla, a C
	add hl,bc			;1964   ; HL + BC
	ld (019f6h),hl		;1965   ; guarda hasta donde llegan
	xor a			;1968   ; A a cero, para cuantas vueltas quedan de esta tecla
	ld (019f8h),a		;1969   ; guarda cuantas vueltas quedan de esta tecla
	ret			;196c   ; fin de reproduce
acaba_la_grabacion:		; Y con ella, la partida
	ld a,001h		;196d   ; 1, para si se juega
	ld (08623h),a		;196f   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ld a,000h		;1972   ; 0, para que se hace con las teclas: 1 grabar, 2 reproducir
	ld (019f3h),a		;1974   ; guarda que se hace con las teclas: 1 grabar, 2 reproducir
	ret			;1977   ; fin de acaba_la_grabacion
lee_o_reproduce:		; Las teclas de verdad o las grabadas
	ld a,(019f3h)		;1978   ; que se hace con las teclas: 1 grabar, 2 reproducir
	cp 002h		;197b   ; que se hace con las teclas: 1 grabar, 2 reproducir: 2?
	jp z,reproduce_una		;197d   ; si: cuantas vueltas, y que teclas
	call lee_los_mandos		;1980   ; teclas, y palanca si se ha elegido
	ld a,(019f3h)		;1983   ; que se hace con las teclas: 1 grabar, 2 reproducir
	cp 001h		;1986   ; que se hace con las teclas: 1 grabar, 2 reproducir: 1?
	jp z,graba_una		;1988   ; si: cuantas vueltas, y que teclas
	ret			;198b   ; fin de lee_o_reproduce
reproduce_una:		; Cuantas vueltas, y que teclas
	ld a,(019f8h)		;198c   ; cuantas vueltas quedan de esta tecla
	or a			;198f   ; cuantas vueltas quedan de esta tecla: es cero?
	jr z,reproduce_una_1		;1990   ; si: adelante, a 0x199D: por donde van las teclas grabadas
	dec a			;1992   ; cuantas vueltas quedan de esta tecla - 1
	ld (019f8h),a		;1993   ; guarda cuantas vueltas quedan de esta tecla
	ld a,(019f9h)		;1996   ; las teclas de estas vueltas
	ld (092a6h),a		;1999   ; guarda las teclas pulsadas
	ret			;199c   ; fin de reproduce_una
reproduce_una_1:
	ld hl,(019f4h)		;199d   ; por donde van las teclas grabadas
	ld a,(hl)			;19a0   ; lee por donde van las teclas grabadas
	or a			;19a1   ; por donde van las teclas grabadas: es cero?
	jp z,acaba_la_grabacion		;19a2   ; si: Y con ella, la partida
	inc hl			;19a5   ; HL al byte siguiente de por donde van las teclas grabadas
	dec a			;19a6   ; por donde van las teclas grabadas - 1
	ld (019f8h),a		;19a7   ; guarda cuantas vueltas quedan de esta tecla
	ld a,(hl)			;19aa   ; lee por donde van las teclas grabadas
	inc hl			;19ab   ; HL al byte siguiente de por donde van las teclas grabadas
	ld (019f4h),hl		;19ac   ; guarda por donde van las teclas grabadas
	ld (019f9h),a		;19af   ; guarda las teclas de estas vueltas
	ld (092a6h),a		;19b2   ; guarda las teclas pulsadas
	ret			;19b5   ; fin de reproduce_una
graba_una:		; Cuantas vueltas, y que teclas
	ld a,(019f8h)		;19b6   ; cuantas vueltas quedan de esta tecla
	or a			;19b9   ; cuantas vueltas quedan de esta tecla: es cero?
	jr z,graba_una_2		;19ba   ; si: adelante, a 0x19E7: las teclas pulsadas
	ld a,(092a6h)		;19bc   ; las teclas pulsadas
	ld hl,019f9h		;19bf   ; las teclas de estas vueltas
	cp (hl)			;19c2   ; las teclas pulsadas, contra las teclas de estas vueltas
	jr nz,graba_una_1		;19c3   ; no: adelante, a 0x19CB: por donde van las teclas grabadas
	ld a,(019f8h)		;19c5   ; cuantas vueltas quedan de esta tecla
	inc a			;19c8   ; cuantas vueltas quedan de esta tecla + 1
	jr nz,graba_una_3		;19c9   ; no: adelante, a 0x19EF: cuantas vueltas quedan de esta tecla
graba_una_1:
	ld hl,(019f4h)		;19cb   ; por donde van las teclas grabadas
	ld bc,(019f6h)		;19ce   ; hasta donde llegan
	call compara		;19d2   ; acarreo si HL es menor que BC
	jp nc,acaba_la_grabacion		;19d5   ; no: Y con ella, la partida
	ld a,(019f8h)		;19d8   ; cuantas vueltas quedan de esta tecla
	ld (hl),a			;19db   ; lo guarda donde apunta HL: cuantas vueltas quedan de esta tecla
	inc hl			;19dc   ; HL al byte siguiente, que es el que toca
	ld a,(019f9h)		;19dd   ; las teclas de estas vueltas
	ld (hl),a			;19e0   ; lo guarda donde apunta HL: las teclas de estas vueltas
	inc hl			;19e1   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;19e2
	ld (019f4h),hl		;19e4   ; guarda por donde van las teclas grabadas
graba_una_2:
	ld a,(092a6h)		;19e7   ; las teclas pulsadas
	ld (019f9h),a		;19ea   ; guarda las teclas de estas vueltas
	ld a,001h		;19ed   ; 1, para cuantas vueltas quedan de esta tecla
graba_una_3:
	ld (019f8h),a		;19ef   ; guarda cuantas vueltas quedan de esta tecla
	ret			;19f2   ; fin de graba_una

; ----------------------------------------------------------------------
; DATOS cuentas_de_la_grabacion: Que se hace, por donde va, hasta donde y lo
;   que queda
;   0x19f3..0x19fa  (7 bytes)
DATA_cuentas_de_la_grabacion:
	defb 000h,000h,000h,000h,000h,000h,000h	; 19f3

; ======================================================================
; CODIGO 0x19fa..0x1cc1  (711 bytes)
; ======================================================================


vacia_las_fichas:		; Todas
	ld hl,08e63h		;19fa   ; el hueco de delante de las fichas
vacia_desde_hl:		; Las fichas desde HL
	ld e,l			;19fd
	ld d,h			;19fe
	inc de			;19ff   ; DE al byte siguiente, para la proxima
	push hl			;1a00   ; guarda HL: hace falta para otra cosa (el final de las fichas)
	ld c,e			;1a01
	ld b,d			;1a02
	ld hl,090b5h		;1a03   ; el final de las fichas
	or a			;1a06   ; sin acarreo, para restar bien
	sbc hl,bc		;1a07   ; el final de las fichas - BC
	ld c,l			;1a09   ; el final de las fichas, byte bajo, a C
	ld b,h			;1a0a   ; el final de las fichas, byte alto, a B
	pop hl			;1a0b   ; HL otra vez: el hueco de delante de las fichas
	ld (hl),000h		;1a0c
	ldir		;1a0e   ; copia BC bytes de HL a DE
	ld a,0ffh		;1a10   ; 0xFF, para el hueco de delante de las fichas
	ld (08e63h),a		;1a12   ; guarda el hueco de delante de las fichas
	ld (090b5h),a		;1a15   ; guarda el final de las fichas
	ret			;1a18   ; fin de vacia_desde_hl
crea_una_ficha:		; Del tipo A, en X = HL, Y = DE
	push af			;1a19   ; guarda A y banderas, que saldra en BC
	push hl			;1a1a   ; guarda HL mientras llama a busca_ficha_libre
	push de			;1a1b   ; guarda DE mientras llama a busca_ficha_libre
	call busca_ficha_libre		;1a1c   ; IX
	jr z,crea_una_ficha_1		;1a1f   ; si: adelante, a 0x1A25: BC bytes con A desde HL, y uno mas
	pop de			;1a21   ; DE otra vez, como en 0x1A1B
	pop hl			;1a22   ; HL otra vez, como en 0x1A1A
	pop bc			;1a23   ; BC, con lo que habia en A y banderas
	ret			;1a24   ; fin de crea_una_ficha
crea_una_ficha_1:
	push ix		;1a25   ; IX pasa a HL
	pop hl			;1a27   ; y ya esta en HL
	ld bc,00012h		;1a28
	xor a			;1a2b   ; A a cero, para BC bytes con A desde HL, y uno mas
	call llena		;1a2c   ; BC bytes con A desde HL, y uno mas
	pop de			;1a2f   ; saca DE, que se guardo antes de llegar aqui
	pop hl			;1a30   ; saca HL, que se guardo antes de llegar aqui
	pop bc			;1a31   ; saca BC, que se guardo antes de llegar aqui
	set 7,(ix+000h)		;1a32   ; pone la marca: en uso
	ld (ix+006h),e		;1a36   ; guarda X
	ld (ix+007h),d		;1a39   ; guarda X, byte alto
	ld (ix+004h),l		;1a3c   ; guarda Y
	ld (ix+005h),h		;1a3f   ; guarda Y, byte alto
	ld l,b			;1a42
	ld (ix+00bh),l		;1a43   ; guarda tipo
	call rutina_del_tipo		;1a46   ; DE, la del tipo L
	ld (ix+002h),e		;1a49   ; guarda lo que hace
	ld (ix+003h),d		;1a4c   ; guarda lo que hace, byte alto
	xor a			;1a4f   ; A a cero y Z
	ret			;1a50   ; sale con A a cero y Z de crea_una_ficha
busca_ficha_libre:		; IX; Z si la hay
	ld ix,08e75h		;1a51   ; las fichas
busca_ficha_libre_1:
	ld a,(ix+000h)		;1a55   ; marcas
	cp 0ffh		;1a58   ; es 0xFF? (marcas)
	jr nz,busca_ficha_libre_2		;1a5a   ; no: adelante, a 0x1A5E
	dec a			;1a5c   ; marcas - 1
	ret			;1a5d   ; fin de busca_ficha_libre
busca_ficha_libre_2:
	bit 7,a		;1a5e   ; bit 7 de marcas?
	ret z			;1a60   ; sale de busca_ficha_libre si es cero
	ld bc,00012h		;1a61   ; 18: para sumarlo
	add ix,bc		;1a64   ; IX, 18 mas: a lo que sigue
	jp busca_ficha_libre_1		;1a66   ; atras, a 0x1A55: marcas
rutina_del_tipo:		; DE, la del tipo L
	xor a			;1a69   ; A a cero, y sin acarreo
	ld h,a			;1a6a
	add hl,hl			;1a6b   ; HL x 2, y quedan 2
	add hl,hl			;1a6c   ; HL x 2, y quedan 1
	add hl,hl			;1a6d   ; HL x 2, y ya esta
	ld de,05bd7h		;1a6e   ; pulga, mosca, pterodactilo, disparo, arania y letra
	add hl,de			;1a71   ; HL + pulga
	ld e,(hl)			;1a72   ; E, byte bajo de la direccion leida
	inc hl			;1a73   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1a74   ; D, byte alto de la direccion leida
	inc hl			;1a75   ; HL al byte siguiente, para la proxima
	ret			;1a76   ; fin de rutina_del_tipo
pinta_un_control:		; HL, y los que cuelgan de el
	ld a,l			;1a77
	or h			;1a78
	ret z			;1a79   ; sale de pinta_un_control si es cero
	push hl			;1a7a   ; HL pasa a IX
	pop ix		;1a7b   ; y ya esta en IX
	bit 0,(ix+000h)		;1a7d   ; mira el bit 0: marcas del control
	jr nz,pinta_un_control_1		;1a81   ; no: adelante, a 0x1A88: cuantos cuelgan
	bit 1,(ix+000h)		;1a83   ; mira el bit 1: marcas del control
	ret z			;1a87   ; sale de pinta_un_control si es cero: mira el bit 1: marcas del control
pinta_un_control_1:
	ld a,(ix+001h)		;1a88   ; cuantos cuelgan de el
	or a			;1a8b   ; cuantos cuelgan de el: es cero?
	jr z,pinta_un_control_3		;1a8c   ; si: adelante, a 0x1AAA: la rutina que lo pinta
	ld b,a			;1a8e   ; cuantos cuelgan de el, a B
	push ix		;1a8f   ; guarda IX mientras llama a pinta_un_control
pinta_un_control_2:
	push bc			;1a91   ; guarda BC mientras llama a pinta_un_control
	push ix		;1a92   ; guarda IX mientras llama a pinta_un_control
	ld l,(ix+002h)		;1a94   ; la rutina que lo pinta
	ld h,(ix+003h)		;1a97   ; la rutina, byte alto
	call pinta_un_control		;1a9a   ; HL, y los que cuelgan de el
	pop ix		;1a9d   ; IX otra vez, como en 0x1A92
	pop bc			;1a9f   ; BC otra vez, como en 0x1A91
	inc ix		;1aa0   ; IX al byte siguiente
	inc ix		;1aa2   ; IX al byte siguiente
	djnz pinta_un_control_2		;1aa4   ; repite desde 0x1A91, B vueltas: la rutina que lo pinta
	pop ix		;1aa6   ; IX otra vez, como en 0x1A8F
	jr pinta_un_control_4		;1aa8   ; adelante, a 0x1AB7: mira el bit 2: marcas del control
pinta_un_control_3:
	ld l,(ix+002h)		;1aaa   ; la rutina que lo pinta
	ld h,(ix+003h)		;1aad   ; la rutina, byte alto
	push ix		;1ab0   ; guarda IX mientras llama a salta_a_hl
	call salta_a_hl		;1ab2   ; jp
	pop ix		;1ab5   ; IX otra vez: mira el bit 2: marcas del control
pinta_un_control_4:
	bit 2,(ix+000h)		;1ab7   ; mira el bit 2: marcas del control
	ret nz			;1abb   ; sale de pinta_un_control si no es cero: mira el bit 2: marcas del control
	res 0,(ix+000h)		;1abc   ; quita el bit 0: marcas del control
	res 1,(ix+000h)		;1ac0   ; quita el bit 1: marcas del control
	ret			;1ac4   ; fin de pinta_un_control
que_se_pinten:		; Marca HL y los que cuelgan de el
	ld a,l			;1ac5
	or h			;1ac6
	ret z			;1ac7   ; sale de que_se_pinten si es cero
	push hl			;1ac8   ; HL pasa a IX
	pop ix		;1ac9   ; y ya esta en IX
	set 0,(ix+000h)		;1acb   ; pone el bit 0: marcas del control
	set 1,(ix+000h)		;1acf   ; pone el bit 1: marcas del control
	ld a,(ix+001h)		;1ad3   ; cuantos cuelgan de el
	or a			;1ad6   ; cuantos cuelgan de el: es cero?
	ret z			;1ad7   ; sale de que_se_pinten si es cero: cuantos cuelgan
	ld b,a			;1ad8   ; cuantos cuelgan de el, a B
	push ix		;1ad9   ; guarda IX mientras llama a que_se_pinten
que_se_pinten_1:
	push bc			;1adb   ; guarda BC mientras llama a que_se_pinten
	push ix		;1adc   ; guarda IX mientras llama a que_se_pinten
	ld l,(ix+002h)		;1ade   ; la rutina que lo pinta
	ld h,(ix+003h)		;1ae1   ; la rutina, byte alto
	call que_se_pinten		;1ae4   ; marca HL y los que cuelgan de el
	pop ix		;1ae7   ; IX otra vez, como en 0x1ADC
	pop bc			;1ae9   ; BC otra vez, como en 0x1ADB
	inc ix		;1aea   ; IX al byte siguiente
	inc ix		;1aec   ; IX al byte siguiente
	djnz que_se_pinten_1		;1aee   ; repite desde 0x1ADB, B vueltas: la rutina que lo pinta
	pop ix		;1af0   ; IX otra vez, como en 0x1AD9
	ret			;1af2   ; fin de que_se_pinten
control_fila:		; Una fila de dibujos: pulgas, moscas o fuerza
	bit 1,(ix+000h)		;1af3   ; mira el bit 1: marcas del control
	jr nz,control_fila_2		;1af7   ; no: adelante, a 0x1B13: cuantos hay
	ld a,(ix+00dh)		;1af9   ; cuantos estan pintados
	sub (ix+00ch)		;1afc   ; cuantos hay
	jr nc,control_fila_1		;1aff   ; no: adelante, a 0x1B0B: cuantos hay
	ld d,(ix+00dh)		;1b01   ; cuantos estan pintados
	ld e,(ix+00ch)		;1b04   ; cuantos hay
	ld l,001h		;1b07
	jr control_fila_2		;1b09   ; adelante, a 0x1B13: cuantos hay
control_fila_1:
	ld d,(ix+00ch)		;1b0b   ; cuantos hay
	ld e,(ix+00dh)		;1b0e   ; cuantos estan pintados
	ld l,000h		;1b11
control_fila_2:
	ld a,(ix+00ch)		;1b13   ; cuantos hay
	ld (ix+00dh),a		;1b16   ; guarda cuantos estan pintados
	ld h,000h		;1b19
	ld b,(ix+005h)		;1b1b   ; Y del primero
	ld a,(ix+009h)		;1b1e   ; cuantas lineas
control_fila_3:
	push af			;1b21   ; guarda A y banderas mientras llama a pinta_o_borra_uno
	ld c,(ix+004h)		;1b22   ; X del primero
	ld a,(ix+008h)		;1b25   ; cuantos por linea
control_fila_4:
	push af			;1b28   ; guarda A y banderas mientras llama a pinta_o_borra_uno
	bit 1,(ix+000h)		;1b29   ; mira el bit 1: marcas del control
	jr nz,control_fila_5		;1b2d   ; no: adelante, a 0x1B39: cuantos hay
	ld a,h			;1b2f
	cp e			;1b30   ; A, contra cuantos estan pintados
	jr nc,control_fila_8		;1b31   ; no: adelante, a 0x1B5B
	cp d			;1b33   ; A, contra cuantos hay
	call nc,pinta_o_borra_uno		;1b34   ; L, si hay que pintarlo
	jr control_fila_7		;1b37   ; adelante, a 0x1B47: de uno a otro, de lado
control_fila_5:
	ld a,(ix+00ch)		;1b39   ; cuantos hay
	cp h			;1b3c   ; cuantos hay, contra H
	ld l,000h		;1b3d
	jr c,control_fila_6		;1b3f   ; si: adelante, a 0x1B44: L, si hay que pintarlo
	jr z,control_fila_6		;1b41   ; si: adelante, a 0x1B44: L, si hay que pintarlo
	inc l			;1b43
control_fila_6:
	call pinta_o_borra_uno		;1b44   ; L, si hay que pintarlo
control_fila_7:
	inc h			;1b47
	ld a,(ix+006h)		;1b48   ; de uno a otro, de lado
	add a,c			;1b4b   ; de uno a otro, de lado + C
	ld c,a			;1b4c
	pop af			;1b4d   ; A y banderas otra vez: de uno a otro, a lo alto
	dec a			;1b4e
	jr nz,control_fila_4		;1b4f   ; no: atras, a 0x1B28: mira el bit 1: marcas del control
	ld a,(ix+007h)		;1b51   ; de uno a otro, a lo alto
	add a,b			;1b54   ; de uno a otro, a lo alto + B
	ld b,a			;1b55
	pop af			;1b56   ; A y banderas otra vez, como en 0x1B21
	dec a			;1b57
	jr nz,control_fila_3		;1b58   ; no: atras, a 0x1B21: X del primero
	ret			;1b5a   ; fin de control_fila
control_fila_8:
	pop af			;1b5b   ; saca A y banderas, que se guardo antes de llegar aqui
	pop af			;1b5c   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;1b5d   ; fin de control_fila
pinta_o_borra_uno:		; L, si hay que pintarlo
	push bc			;1b5e   ; guarda BC mientras llama a pinta_dibujo y rectangulo_liso
	push de			;1b5f   ; guarda DE mientras llama a pinta_dibujo y rectangulo_liso
	push hl			;1b60   ; guarda HL mientras llama a pinta_dibujo y rectangulo_liso
	xor a			;1b61   ; A a cero, para el HL, en X = C, Y = B
	or l			;1b62
	jr z,pinta_o_borra_uno_1		;1b63   ; si: adelante, a 0x1B70: de uno a otro, de lado
	ld l,(ix+00ah)		;1b65   ; su dibujo
	ld h,(ix+00bh)		;1b68   ; su dibujo, byte alto
	call pinta_dibujo		;1b6b   ; el HL, en X = C, Y = B
	jr pinta_o_borra_uno_2		;1b6e   ; adelante, a 0x1B79
pinta_o_borra_uno_1:
	ld d,(ix+006h)		;1b70   ; de uno a otro, de lado
	ld e,(ix+007h)		;1b73   ; de uno a otro, a lo alto
	call rectangulo_liso		;1b76   ; en caracteres
pinta_o_borra_uno_2:
	pop hl			;1b79   ; HL otra vez, como en 0x1B60
	pop de			;1b7a   ; DE otra vez, como en 0x1B5F
	pop bc			;1b7b   ; BC otra vez, como en 0x1B5E
	ret			;1b7c   ; fin de pinta_o_borra_uno
control_dibujo:		; Un dibujo fijo
	ld c,(ix+004h)		;1b7d   ; X del dibujo
	ld b,(ix+005h)		;1b80   ; Y del dibujo
	ld l,(ix+006h)		;1b83   ; el dibujo
	ld h,(ix+007h)		;1b86   ; el dibujo, byte alto
	jp pinta_dibujo		;1b89   ; el HL, en X = C, Y = B
control_texto:		; Un texto en su ventana
	ld l,(ix+004h)		;1b8c   ; su ventana
	ld h,(ix+005h)		;1b8f   ; su ventana, byte alto
	push hl			;1b92   ; HL pasa a IY
	pop iy		;1b93   ; y ya esta en IY
	ld a,(ix+008h)		;1b95   ; su columna
	ld (iy+004h),a		;1b98   ; guarda columna del cursor
	ld a,(ix+009h)		;1b9b   ; su linea
	ld (iy+005h),a		;1b9e   ; guarda linea del cursor
	ld a,(ix+00ah)		;1ba1   ; su color
	ld (iy+006h),a		;1ba4   ; guarda su color
	ld l,(ix+006h)		;1ba7   ; el texto
	ld h,(ix+007h)		;1baa   ; el texto, byte alto
	jp escribe		;1bad   ; el texto HL en la ventana IY
control_opciones:		; Las del menu, con la elegida de otro color
	ld l,(ix+004h)		;1bb0   ; su ventana
	ld h,(ix+005h)		;1bb3   ; su ventana, byte alto
	push hl			;1bb6   ; HL pasa a IY
	pop iy		;1bb7   ; y ya esta en IY
	ld e,(ix+006h)		;1bb9   ; el color de la elegida
	ld d,(iy+006h)		;1bbc   ; su color
	ld a,(ix+008h)		;1bbf   ; cuantas opciones
	sub (ix+009h)		;1bc2   ; la elegida
	ld c,a			;1bc5   ; cuantas opciones, a C
	ld b,(ix+008h)		;1bc6   ; cuantas opciones
control_opciones_1:
	push bc			;1bc9   ; guarda BC mientras llama a escribe
	push de			;1bca   ; guarda DE mientras llama a escribe
	ld a,c			;1bcb   ; cuantas opciones, a A
	cp b			;1bcc   ; cuantas opciones, contra cuantas opciones
	jr nz,control_opciones_2		;1bcd   ; no: adelante, a 0x1BD4: su color
	ld (iy+006h),e		;1bcf   ; guarda su color
	jr control_opciones_3		;1bd2   ; adelante, a 0x1BD7: columna de una opcion
control_opciones_2:
	ld (iy+006h),d		;1bd4   ; guarda su color
control_opciones_3:
	ld l,(ix+00ah)		;1bd7   ; columna de una opcion
	ld (iy+004h),l		;1bda   ; guarda columna del cursor
	ld l,(ix+00bh)		;1bdd   ; linea de una opcion
	ld (iy+005h),l		;1be0   ; guarda linea del cursor
	ld l,(ix+00ch)		;1be3   ; su texto
	ld h,(ix+00dh)		;1be6   ; su texto, byte alto
	call escribe		;1be9   ; el texto HL en la ventana IY
	ld de,00004h		;1bec   ; 4: para sumarlo
	add ix,de		;1bef   ; IX, 4 mas: a lo que sigue
	pop de			;1bf1   ; DE otra vez: su color
	pop bc			;1bf2   ; BC otra vez: su color
	djnz control_opciones_1		;1bf3   ; repite desde 0x1BC9, B vueltas
	ld (iy+006h),d		;1bf5   ; guarda su color
	ret			;1bf8   ; fin de control_opciones
mueve_por_el_menu:		; Acarreo si se pulsa disparo
	ld a,(08e62h)		;1bf9   ; las teclas recien pulsadas
	bit 4,a		;1bfc   ; bit 4 de las teclas recien pulsadas?
	jr z,mueve_por_el_menu_1		;1bfe   ; no: adelante, a 0x1C02: A, las recien pulsadas o las que se repiten
	scf			;1c00   ; acarreo: mueve_por_el_menu dice que no
	ret			;1c01   ; sale con acarreo de mueve_por_el_menu
mueve_por_el_menu_1:
	call teclas_con_repeticion		;1c02   ; A, las recien pulsadas o las que se repiten
	bit 1,a		;1c05   ; bit 1 de A?
	jr nz,mueve_por_el_menu_2		;1c07   ; si: adelante, a 0x1C0D: la elegida
	bit 3,a		;1c09   ; bit 3 de A?
	jr z,mueve_por_el_menu_3		;1c0b   ; no: adelante, a 0x1C19: la elegida
mueve_por_el_menu_2:
	ld a,(ix+009h)		;1c0d   ; la elegida
	inc a			;1c10   ; la elegida + 1
	cp (ix+008h)		;1c11   ; cuantas opciones
	jr c,mueve_por_el_menu_5		;1c14   ; si: adelante, a 0x1C2C: la elegida
	xor a			;1c16   ; A a cero, y sin acarreo
	jr mueve_por_el_menu_5		;1c17   ; adelante, a 0x1C2C: la elegida
mueve_por_el_menu_3:
	bit 0,a		;1c19   ; bit 0 de A?
	jr nz,mueve_por_el_menu_4		;1c1b   ; si: adelante, a 0x1C21: la elegida
	bit 2,a		;1c1d   ; bit 2 de A?
	jr z,mueve_por_el_menu_6		;1c1f   ; no: adelante, a 0x1C33
mueve_por_el_menu_4:
	ld a,(ix+009h)		;1c21   ; la elegida
	dec a			;1c24   ; la elegida - 1
	jp p,mueve_por_el_menu_5		;1c25   ; si no ha pasado de la primera opcion
	ld a,(ix+008h)		;1c28   ; cuantas opciones
	dec a			;1c2b   ; cuantas opciones - 1
mueve_por_el_menu_5:
	ld (ix+009h),a		;1c2c   ; guarda la elegida
	set 0,(ix+000h)		;1c2f   ; pone el bit 0: marcas del control
mueve_por_el_menu_6:
	xor a			;1c33   ; A a cero y Z
	ret			;1c34   ; sale con A a cero y Z de mueve_por_el_menu
pinta_ventana:		; El fondo y el marco
	call borra_ventana		;1c35   ; O la llena con su dibujo
	bit 1,(iy+008h)		;1c38   ; mira el bit 1: marcas de la ventana
	ret z			;1c3c   ; sale de pinta_ventana si es cero: O la llena con su dibujo
	ld a,(iy+002h)		;1c3d   ; su ancho
	srl a		;1c40   ; entre 8: su ancho
	srl a		;1c42   ; entre 8: su ancho
	srl a		;1c44   ; entre 8: su ancho
	dec a			;1c46   ; su ancho - 1
	dec a			;1c47   ; su ancho - 1
	ld (01cc6h),a		;1c48   ; guarda el ancho del marco, por arriba
	ld (01ccch),a		;1c4b   ; guarda el ancho del marco, por en medio
	ld (01cd2h),a		;1c4e   ; guarda el ancho del marco, por abajo
	ld hl,01cc2h		;1c51   ; esquina, raya y esquina
	call escribe		;1c54   ; el texto HL en la ventana IY
	ld b,(iy+003h)		;1c57   ; su alto
	srl b		;1c5a   ; su alto: entre 2
	srl b		;1c5c   ; su alto: entre 2
	srl b		;1c5e   ; su alto: entre 2
	dec b			;1c60   ; su alto - 1
	dec b			;1c61   ; su alto - 1
pinta_ventana_1:
	push bc			;1c62   ; guarda BC mientras llama a escribe
	ld hl,01cc9h		;1c63   ; raya, el fondo sin tocar, y raya
	call escribe		;1c66   ; el texto HL en la ventana IY
	pop bc			;1c69   ; BC otra vez: esquina, raya y esquina
	djnz pinta_ventana_1		;1c6a   ; repite desde 0x1C62, B vueltas: raya, el fondo sin tocar, y raya
	ld hl,01ccfh		;1c6c   ; esquina, raya y esquina
	jp escribe		;1c6f   ; el texto HL en la ventana IY
borra_ventana:		; O la llena con su dibujo
	xor a			;1c72   ; A a cero, para columna del cursor
	ld (iy+004h),a		;1c73   ; guarda columna del cursor
	ld (iy+005h),a		;1c76   ; guarda linea del cursor
	ld c,(iy+000h)		;1c79   ; X de la ventana
	ld b,(iy+001h)		;1c7c   ; Y de la ventana
	bit 0,(iy+008h)		;1c7f   ; mira el bit 0: marcas de la ventana
	jp nz,borra_ventana_1		;1c83   ; no: adelante, a 0x1C92: el dibujo del fondo
	ld a,(iy+007h)		;1c86   ; el color del fondo
	ld d,(iy+002h)		;1c89   ; su ancho
	ld e,(iy+003h)		;1c8c   ; su alto
	jp rectangulo_liso		;1c8f   ; en caracteres
borra_ventana_1:
	push bc			;1c92   ; guarda BC mientras llama a pinta_dibujo
borra_ventana_2:
	push bc			;1c93   ; guarda BC mientras llama a pinta_dibujo
	ld l,(iy+009h)		;1c94   ; el dibujo del fondo
	ld h,(iy+00ah)		;1c97   ; el dibujo del fondo, byte alto
	ld a,0ffh		;1c9a   ; 0xFF, para si el dibujo lleva el color de la ventana
	ld (01cc1h),a		;1c9c   ; guarda si el dibujo lleva el color de la ventana
	call pinta_dibujo		;1c9f   ; el HL, en X = C, Y = B
	xor a			;1ca2   ; A a cero, para si el dibujo lleva el color de la ventana
	ld (01cc1h),a		;1ca3   ; guarda si el dibujo lleva el color de la ventana
	pop bc			;1ca6   ; BC otra vez: X de la ventana
	ld a,020h		;1ca7
	add a,c			;1ca9
	ld c,a			;1caa
	sub (iy+000h)		;1cab   ; X de la ventana
	cp (iy+002h)		;1cae   ; su ancho
	jr c,borra_ventana_2		;1cb1   ; si: atras, a 0x1C93: el dibujo del fondo
	pop bc			;1cb3   ; BC otra vez: Y de la ventana
	ld a,020h		;1cb4
	add a,b			;1cb6
	ld b,a			;1cb7
	sub (iy+001h)		;1cb8   ; Y de la ventana
	cp (iy+003h)		;1cbb   ; su alto
	jr c,borra_ventana_1		;1cbe   ; si: atras, a 0x1C92: el dibujo del fondo
	ret			;1cc0   ; fin de borra_ventana

; ----------------------------------------------------------------------
; DATOS letra_en_color: Si se pinta con el color de la ventana
;   0x1cc1..0x1cc2  (1 bytes)
DATA_letra_en_color:
	defb 000h	; 1cc1

; ----------------------------------------------------------------------
; DATOS marco_de_arriba: Esquina, raya y esquina
;   0x1cc2..0x1cc9  (7 bytes)
DATA_marco_de_arriba:
	defb 03dh,02ah,03ch,02fh,016h,02bh,03bh	; 1cc2

; ----------------------------------------------------------------------
; DATOS marco_de_los_lados: Raya, el fondo sin tocar, y raya
;   0x1cc9..0x1ccf  (6 bytes)
DATA_marco_de_los_lados:
	defb 02eh,03ch,03eh,016h,030h,03bh	; 1cc9

; ----------------------------------------------------------------------
; DATOS marco_de_abajo: Esquina, raya y esquina
;   0x1ccf..0x1cd6  (7 bytes)
DATA_marco_de_abajo:
	defb 02dh,03ch,031h,016h,02ch,03dh,03bh	; 1ccf

; ======================================================================
; CODIGO 0x1cd6..0x1e95  (447 bytes)
; ======================================================================


escribe:		; El texto HL en la ventana IY
	ld a,(hl)			;1cd6   ; lee el byte que toca
	inc hl			;1cd7   ; HL al byte siguiente, para la proxima
	cp 03bh		;1cd8   ; 0x3B?
	ret z			;1cda   ; sale de escribe si es igual
	cp 03ch		;1cdb   ; 0x3C?
	jr nz,escribe_2		;1cdd   ; no: adelante, a 0x1CEF: su color
	ld c,(hl)			;1cdf   ; C, byte bajo de la direccion leida
	inc hl			;1ce0   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;1ce1   ; B, byte alto de la direccion leida
	inc hl			;1ce2   ; HL al byte siguiente, para la proxima
	push hl			;1ce3   ; guarda HL mientras llama a letra_u_orden
escribe_1:
	push bc			;1ce4   ; guarda BC mientras llama a letra_u_orden
	ld a,c			;1ce5
	call letra_u_orden		;1ce6   ; A
	pop bc			;1ce9   ; BC otra vez, como en 0x1CE4
	djnz escribe_1		;1cea   ; repite desde 0x1CE4, B vueltas: A
	pop hl			;1cec   ; HL otra vez, como en 0x1CE3
	jr escribe		;1ced   ; el texto HL en la ventana IY
escribe_2:
	cp 03fh		;1cef   ; 0x3F?
	jr nz,escribe_3		;1cf1   ; no: adelante, a 0x1CFA
	ld c,(hl)			;1cf3
	inc hl			;1cf4   ; HL al byte siguiente, para la proxima
	ld (iy+006h),c		;1cf5   ; guarda su color
	jr escribe		;1cf8   ; el texto HL en la ventana IY
escribe_3:
	cp 039h		;1cfa   ; 0x39?
	jr nz,escribe_4		;1cfc   ; no: adelante, a 0x1D0A: A
	ld e,(hl)			;1cfe   ; E, byte bajo de la direccion leida
	inc hl			;1cff   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;1d00   ; D, byte alto: el texto HL en la ventana IY
	inc hl			;1d01   ; HL al byte siguiente, para la proxima
	push hl			;1d02   ; guarda HL mientras llama a escribe
	ex de,hl			;1d03   ; HL pasa a DE, y al reves
	call escribe		;1d04   ; el texto HL en la ventana IY
	pop hl			;1d07   ; HL otra vez, como en 0x1D02
	jr escribe		;1d08   ; el texto HL en la ventana IY
escribe_4:
	push hl			;1d0a   ; guarda HL mientras llama a letra_u_orden
	call letra_u_orden		;1d0b   ; A
	pop hl			;1d0e   ; HL otra vez, como en 0x1D0A
	jr escribe		;1d0f   ; el texto HL en la ventana IY
letra_u_orden:		; A
	call letra_a_dibujo		;1d11   ; su numero en el juego de letras
	cp 038h		;1d14   ; 0x38?
	jr nc,letra_u_orden_1		;1d16   ; no: adelante, a 0x1D21
	ld e,(iy+006h)		;1d18   ; su color
	ld d,(iy+007h)		;1d1b   ; el color del fondo
	jp pinta_letra		;1d1e   ; la A, en el cursor
letra_u_orden_1:
	cp 03ah		;1d21   ; 0x3A?
	jr z,linea_siguiente		;1d23   ; si: al principio de la de debajo
	cp 03eh		;1d25   ; 0x3E?
	jr z,columna_siguiente		;1d27   ; si: Y si no cabe, a otra linea
	cp 03dh		;1d29   ; 0x3D?
	jr z,letra_u_orden_2		;1d2b   ; si: adelante, a 0x1D33: columna del cursor, a cero
	cp 038h		;1d2d   ; 0x38?
	jp z,pinta_ventana		;1d2f   ; si: el fondo y el marco
	ret			;1d32   ; fin de letra_u_orden
letra_u_orden_2:
	ld (iy+004h),000h		;1d33   ; columna del cursor, a cero
	ld (iy+005h),000h		;1d37   ; linea del cursor, a cero
	ret			;1d3b   ; fin de letra_u_orden
columna_siguiente:		; Y si no cabe, a otra linea
	ld c,(iy+004h)		;1d3c   ; columna del cursor
	ld a,(01f9dh)		;1d3f   ; el ancho de la letra
	add a,c			;1d42   ; el ancho de la letra + columna del cursor
	cp (iy+002h)		;1d43   ; su ancho
	jr nc,linea_siguiente		;1d46   ; no: al principio de la de debajo
	ld (iy+004h),a		;1d48   ; guarda columna del cursor
	ret			;1d4b   ; fin de columna_siguiente
linea_siguiente:		; Al principio de la de debajo
	ld (iy+004h),000h		;1d4c   ; columna del cursor, a cero
	ld c,(iy+005h)		;1d50   ; linea del cursor
	ld a,(01f9eh)		;1d53   ; el alto de la letra
	add a,c			;1d56   ; el alto de la letra + linea del cursor
	cp (iy+003h)		;1d57   ; su alto
	jr nc,linea_siguiente_1		;1d5a   ; no: adelante, a 0x1D60: linea del cursor, a cero
	ld (iy+005h),a		;1d5c   ; guarda linea del cursor
	ret			;1d5f   ; fin de linea_siguiente
linea_siguiente_1:
	ld (iy+005h),000h		;1d60   ; linea del cursor, a cero
	ret			;1d64   ; fin de linea_siguiente
letra_a_dibujo:		; Su numero en el juego de letras
	bit 6,a		;1d65   ; bit 6 de A?
	ret z			;1d67   ; sale de letra_a_dibujo si es cero
	and 01fh		;1d68   ; A: solo los bits de 0x1F
	add a,009h		;1d6a   ; A + 9
	ret			;1d6c   ; fin de letra_a_dibujo
pinta_letra:		; La A, en el cursor
	call prepara_la_letra		;1d6d   ; copia su dibujo detras del color
	ld a,(iy+004h)		;1d70   ; columna del cursor
	add a,(iy+000h)		;1d73   ; X de la ventana
	ld c,a			;1d76   ; columna del cursor, a C
	ld a,(iy+005h)		;1d77   ; linea del cursor
	add a,(iy+001h)		;1d7a   ; Y de la ventana
	ld b,a			;1d7d   ; linea del cursor, a B
	ld hl,01fa0h		;1d7e   ; el dibujo que se prepara: su ancho
	call pinta_dibujo		;1d81   ; el HL, en X = C, Y = B
	call columna_siguiente		;1d84   ; Y si no cabe, a otra linea
	ret			;1d87   ; fin de pinta_letra
empieza_a_escribir:		; Prepara la casilla del nombre o de la clave
	call reloj_a_cero		;1d88   ; los segundos que cuentan las esperas
	ld (ix+00bh),000h		;1d8b   ; que letra se cambia, a cero
pinta_la_casilla:		; Lo escrito, y el cursor
	ld l,(ix+000h)		;1d8f   ; su ventana
	ld h,(ix+001h)		;1d92   ; su ventana, byte alto
	push hl			;1d95   ; HL pasa a IY
	pop iy		;1d96   ; y ya esta en IY
	ld l,(ix+002h)		;1d98   ; donde se escribe
	ld h,(ix+003h)		;1d9b   ; donde se escribe, byte alto
	ld e,(ix+004h)		;1d9e   ; columna de la casilla
	ld d,(ix+005h)		;1da1   ; linea de la casilla
	ld c,(ix+00bh)		;1da4   ; que letra se cambia
	ld b,(ix+006h)		;1da7   ; cuantas letras
	ld (iy+004h),e		;1daa   ; guarda columna del cursor
	ld (iy+005h),d		;1dad   ; guarda linea del cursor
pinta_la_casilla_1:
	push bc			;1db0   ; guarda BC mientras llama a pinta_letra
	ld e,(iy+006h)		;1db1   ; su color
	ld d,(iy+007h)		;1db4   ; el color del fondo
	ld a,(ix+006h)		;1db7   ; cuantas letras
	sub b			;1dba   ; cuantas letras - cuantas letras
	cp c			;1dbb   ; cuantas letras - cuantas letras, contra que letra se cambia
	jr nz,pinta_la_casilla_2		;1dbc   ; no: adelante, a 0x1DCA: la A, en el cursor
	ld a,(08624h)		;1dbe   ; los segundos que pasan
	bit 1,a		;1dc1   ; bit 1 de los segundos que pasan?
	jr nz,pinta_la_casilla_2		;1dc3   ; si: adelante, a 0x1DCA: la A, en el cursor
	ld a,(01f9fh)		;1dc5   ; el dibujo del cursor
	jr pinta_la_casilla_3		;1dc8   ; adelante, a 0x1DCB: la A, en el cursor
pinta_la_casilla_2:
	ld a,(hl)			;1dca   ; lee el byte que toca
pinta_la_casilla_3:
	push hl			;1dcb   ; guarda HL mientras llama a pinta_letra
	call pinta_letra		;1dcc   ; la A, en el cursor
	pop hl			;1dcf   ; HL otra vez, como en 0x1DCB
	inc hl			;1dd0   ; HL al byte siguiente, para la proxima
	pop bc			;1dd1   ; BC otra vez, como en 0x1DB0
	djnz pinta_la_casilla_1		;1dd2   ; repite desde 0x1DB0, B vueltas: su color
	ret			;1dd4   ; fin de pinta_la_casilla
escribe_en_la_casilla:		; Con las direcciones; acarreo al acabar
	ld hl,(08624h)		;1dd5   ; los segundos que pasan
	ld c,(ix+009h)		;1dd8   ; los segundos que hay
	ld b,(ix+00ah)		;1ddb   ; los segundos, byte alto
	call compara		;1dde   ; acarreo si HL es menor que BC
	jr nc,escribe_en_la_casilla_1		;1de1   ; no: adelante, a 0x1DEA
	ld a,(08e62h)		;1de3   ; las teclas recien pulsadas
	bit 4,a		;1de6   ; bit 4 de las teclas recien pulsadas?
	jr z,escribe_en_la_casilla_2		;1de8   ; no: adelante, a 0x1DEC: A, las recien pulsadas o las que se repiten
escribe_en_la_casilla_1:
	scf			;1dea   ; acarreo: escribe_en_la_casilla dice que no
	ret			;1deb   ; sale con acarreo de escribe_en_la_casilla
escribe_en_la_casilla_2:
	call teclas_con_repeticion		;1dec   ; A, las recien pulsadas o las que se repiten
	bit 3,a		;1def   ; bit 3 de A?
	jr z,escribe_en_la_casilla_3		;1df1   ; no: adelante, a 0x1E03: que letra se cambia
	ld c,(ix+00bh)		;1df3   ; que letra se cambia
	ld b,(ix+006h)		;1df6   ; cuantas letras
	ld a,c			;1df9   ; que letra se cambia, a A
	inc a			;1dfa   ; que letra se cambia + 1
	cp b			;1dfb   ; que letra se cambia, contra cuantas letras
	jr nc,escribe_en_la_casilla_10		;1dfc   ; no: adelante, a 0x1E48: lo escrito, y el cursor
	ld (ix+00bh),a		;1dfe   ; guarda que letra se cambia
	jr escribe_en_la_casilla_9		;1e01   ; adelante, a 0x1E44: los segundos que pasan
escribe_en_la_casilla_3:
	bit 2,a		;1e03   ; bit 2 de A?
	jr z,escribe_en_la_casilla_4		;1e05   ; no: adelante, a 0x1E17: HL, su sitio
	ld c,(ix+00bh)		;1e07   ; que letra se cambia
	ld b,(ix+006h)		;1e0a   ; cuantas letras
	ld a,c			;1e0d   ; que letra se cambia, a A
	dec a			;1e0e   ; que letra se cambia - 1
	jp m,escribe_en_la_casilla_10		;1e0f   ; antes de la primera letra no hay nada
	ld (ix+00bh),a		;1e12   ; guarda que letra se cambia
	jr escribe_en_la_casilla_9		;1e15   ; adelante, a 0x1E44: los segundos que pasan
escribe_en_la_casilla_4:
	bit 0,a		;1e17   ; bit 0 de A?
	jr z,escribe_en_la_casilla_6		;1e19   ; no: adelante, a 0x1E2A: HL, su sitio
	call letra_del_cursor		;1e1b   ; HL, su sitio
	inc a			;1e1e
	cp (ix+007h)		;1e1f   ; la ultima letra que vale
	jr c,escribe_en_la_casilla_5		;1e22   ; si: adelante, a 0x1E27
	ld a,(ix+008h)		;1e24   ; la primera letra que vale
escribe_en_la_casilla_5:
	ld (hl),a			;1e27   ; lo guarda donde apunta HL
	jr escribe_en_la_casilla_8		;1e28   ; adelante, a 0x1E3D: los segundos que pasan
escribe_en_la_casilla_6:
	bit 1,a		;1e2a   ; bit 1 de A?
	jr z,escribe_en_la_casilla_10		;1e2c   ; no: adelante, a 0x1E48: lo escrito, y el cursor
	call letra_del_cursor		;1e2e   ; HL, su sitio
	dec a			;1e31
	cp (ix+008h)		;1e32   ; la primera letra que vale
	jp p,escribe_en_la_casilla_7		;1e35   ; si todavia vale como letra
	ld a,(ix+007h)		;1e38   ; la ultima letra que vale
	dec a			;1e3b   ; la ultima letra que vale - 1
escribe_en_la_casilla_7:
	ld (hl),a			;1e3c   ; lo guarda donde apunta HL
escribe_en_la_casilla_8:
	ld a,002h		;1e3d   ; 2, para los segundos que pasan
	ld (08624h),a		;1e3f   ; guarda los segundos que pasan
	jr escribe_en_la_casilla_10		;1e42   ; adelante, a 0x1E48: lo escrito, y el cursor
escribe_en_la_casilla_9:
	xor a			;1e44   ; A a cero, para los segundos que pasan
	ld (08624h),a		;1e45   ; guarda los segundos que pasan
escribe_en_la_casilla_10:
	call pinta_la_casilla		;1e48   ; lo escrito, y el cursor
	xor a			;1e4b   ; A a cero y Z
	ret			;1e4c   ; sale con A a cero y Z de escribe_en_la_casilla
letra_del_cursor:		; HL, su sitio; A, la letra
	ld l,(ix+00bh)		;1e4d   ; que letra se cambia
	ld h,000h		;1e50
	ld e,(ix+002h)		;1e52   ; donde se escribe
	ld d,(ix+003h)		;1e55   ; donde se escribe, byte alto
	add hl,de			;1e58   ; HL + DE
	ld a,(hl)			;1e59   ; lee el byte que toca
	ret			;1e5a   ; fin de letra_del_cursor
reloj_a_cero:		; Los segundos que cuentan las esperas
	push hl			;1e5b   ; guarda HL: hace falta para otra cosa (los segundos que pasan)
	ld hl,00000h		;1e5c
	ld (08624h),hl		;1e5f   ; guarda los segundos que pasan
	pop hl			;1e62   ; HL otra vez, como en 0x1E5B
	ret			;1e63   ; fin de reloj_a_cero
teclas_con_repeticion:		; A, las recien pulsadas o las que se repiten
	ld a,(092a6h)		;1e64   ; las teclas pulsadas
	or a			;1e67   ; las teclas pulsadas: es cero?
	ret z			;1e68   ; sale de teclas_con_repeticion si es cero: las teclas pulsadas
	ld a,(08e62h)		;1e69   ; las teclas recien pulsadas
	or a			;1e6c   ; las teclas recien pulsadas: es cero?
	jr z,teclas_con_repeticion_1		;1e6d   ; si: adelante, a 0x1E73: lo que falta para repetir la tecla
	ld a,019h		;1e6f
	jr teclas_con_repeticion_2		;1e71   ; adelante, a 0x1E7B: lo que falta para repetir la tecla
teclas_con_repeticion_1:
	ld a,(090b6h)		;1e73   ; lo que falta para repetir la tecla
	or a			;1e76   ; lo que falta para repetir la tecla: es cero?
	jr nz,teclas_con_repeticion_3		;1e77   ; no: adelante, a 0x1E82: lo que falta para repetir la tecla
	ld a,004h		;1e79   ; 4, para lo que falta para repetir la tecla
teclas_con_repeticion_2:
	ld (090b6h),a		;1e7b   ; guarda lo que falta para repetir la tecla
	ld a,(092a6h)		;1e7e   ; las teclas pulsadas
	ret			;1e81   ; fin de teclas_con_repeticion
teclas_con_repeticion_3:
	dec a			;1e82   ; lo que falta para repetir la tecla - 1
	ld (090b6h),a		;1e83   ; guarda lo que falta para repetir la tecla
	xor a			;1e86   ; A a cero y Z
	ret			;1e87   ; sale con A a cero y Z de teclas_con_repeticion
borra_la_pantalla:		; Todo, con el color A
	ld (01e95h),a		;1e88   ; guarda el color del rectangulo
	ld bc,00000h		;1e8b
	ld d,040h		;1e8e
	ld e,0c0h		;1e90
	jp borra_rectangulo		;1e92   ; D por E, en X = C, Y = B

; ----------------------------------------------------------------------
; DATOS color_que_borra: El del rectangulo
;   0x1e95..0x1e96  (1 bytes)
DATA_color_que_borra:
	defb 0ffh	; 1e95

; ----------------------------------------------------------------------
; DATOS suelto_1E96: El principio de una instruccion a la que no se llega
;   0x1e96..0x1e98  (2 bytes)
DATA_suelto_1E96:
	defb 0fdh,036h	; 1e96

; ======================================================================
; CODIGO 0x1e98..0x1ef3  (91 bytes)
; ======================================================================


suelto_pon_cuantos:		; Una cuenta sin repintarlo todo; nadie la llama
	dec c			;1e98
	nop			;1e99
	jr cambia_cuantos		;1e9a   ; A, en la fila IY, sin repintarla toda
pon_cuantos:		; A, en la fila IY
	ld (iy+00dh),a		;1e9c   ; guarda cuantos estan pintados
	xor a			;1e9f   ; A a cero, para cuantos hay
cambia_cuantos:		; A, en la fila IY, sin repintarla toda
	set 1,(iy+000h)		;1ea0   ; pone el bit 1: marcas del control
	set 0,(iy+000h)		;1ea4   ; pone el bit 0: marcas del control
	ld (iy+00ch),a		;1ea8   ; guarda cuantos hay
	ret			;1eab   ; fin de cambia_cuantos
uno_mas:		; En la fila IY
	set 0,(iy+000h)		;1eac   ; pone el bit 0: marcas del control
	inc (iy+00ch)		;1eb0   ; cuantos hay, uno mas
	ld a,(iy+00ch)		;1eb3   ; cuantos hay
	ret			;1eb6   ; fin de uno_mas
uno_menos:		; En la fila IY; Z si no queda ninguno
	set 0,(iy+000h)		;1eb7   ; pone el bit 0: marcas del control
	dec (iy+00ch)		;1ebb   ; cuantos hay, uno menos
	ld a,(iy+00ch)		;1ebe   ; cuantos hay
	ret			;1ec1   ; fin de uno_menos
cifras_a_cero:		; Las seis de la ficha IY
	xor a			;1ec2   ; A a cero, para BC bytes con A desde HL, y uno mas
	ld l,(iy+006h)		;1ec3   ; el texto
	ld h,(iy+007h)		;1ec6   ; el texto, byte alto
	ld bc,00006h		;1ec9
	call llena		;1ecc   ; BC bytes con A desde HL, y uno mas
	set 0,(iy+000h)		;1ecf   ; pone el bit 0: marcas del control
	ret			;1ed3   ; fin de cifras_a_cero
suma_a_las_cifras:		; DE, a las seis de IY
	call en_cuatro_cifras		;1ed4   ; DE, en B, C, D y E
	ld (01ef5h),bc		;1ed7   ; guarda las dos primeras cifras que se suman
	ld (01ef7h),de		;1edb   ; guarda las dos ultimas cifras que se suman
	ld de,01ef3h		;1edf   ; las cifras que se suman
	ld l,(iy+006h)		;1ee2   ; el texto
	ld h,(iy+007h)		;1ee5   ; el texto, byte alto
	ld bc,00006h		;1ee8
	call suma_cifras		;1eeb   ; las C cifras de HL a las de DE
	set 0,(iy+000h)		;1eee   ; pone el bit 0: marcas del control
	ret			;1ef2   ; fin de suma_a_las_cifras

; ----------------------------------------------------------------------
; DATOS cifras_que_se_suman: Seis
;   0x1ef3..0x1ef9  (6 bytes)
DATA_cifras_que_se_suman:
	defb 000h,000h,000h,000h,000h,000h	; 1ef3

; ======================================================================
; CODIGO 0x1ef9..0x1f99  (160 bytes)
; ======================================================================


pon_el_tiempo:		; DE, minutos y segundos
	ld iy,0584dh		;1ef9   ; el tiempo
	call en_cuatro_cifras		;1efd   ; DE, en B, C, D y E
	ld (05885h),bc		;1f00   ; guarda los minutos, en cifras
	ld (05888h),de		;1f04   ; guarda las decenas de los segundos
	set 0,(iy+000h)		;1f08   ; pone el bit 0: marcas del control
	ret			;1f0c   ; fin de pon_el_tiempo
diez_segundos_mas:		; Por cada mosca
	ld iy,08623h		;1f0d   ; si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ld (iy+000h),001h		;1f11   ; marcas del control: 1
	ld a,(05888h)		;1f15   ; las decenas de los segundos
	inc a			;1f18   ; las decenas de los segundos + 1
	cp 006h		;1f19   ; las decenas de los segundos: 6?
	jr nc,diez_segundos_mas_1		;1f1b   ; no: adelante, a 0x1F22: las decenas de los segundos
	ld (05888h),a		;1f1d   ; guarda las decenas de los segundos
	jr diez_segundos_mas_2		;1f20   ; adelante, a 0x1F2B: marcas del control, a cero
diez_segundos_mas_1:
	sub 006h		;1f22   ; las decenas de los segundos - 6
	ld (05888h),a		;1f24   ; guarda las decenas de los segundos
	ld hl,05886h		;1f27   ; el segundo numero de los minutos
	inc (hl)			;1f2a   ; el segundo numero de los minutos + 1
diez_segundos_mas_2:
	ld (iy+000h),000h		;1f2b   ; marcas del control, a cero
	ld iy,0584dh		;1f2f   ; el tiempo
	set 0,(iy+000h)		;1f33   ; pone el bit 0: marcas del control
	ret			;1f37   ; fin de diez_segundos_mas
prepara_la_letra:		; Copia su dibujo detras del color
	call pon_su_color		;1f38   ; el de la ventana
	exx			;1f3b   ; cambia al otro juego de registros: HL
	call dibujo_de_la_letra		;1f3c   ; HL
	ld de,01fa4h		;1f3f   ; los puntos de la letra que se prepara
	ex de,hl			;1f42   ; HL pasa a DE: los puntos de la letra que se prepara
	ld a,(01f9bh)		;1f43   ; lo que ocupa cada letra
	ld b,a			;1f46   ; lo que ocupa cada letra, a B
prepara_la_letra_1:
	ld a,(de)			;1f47   ; lee el byte que toca
	ld (hl),a			;1f48   ; lo guarda donde apunta HL
	inc hl			;1f49   ; HL al byte siguiente, para la proxima
	inc de			;1f4a   ; DE al byte siguiente, para la proxima
	djnz prepara_la_letra_1		;1f4b   ; repite desde 0x1F47, B vueltas
	ret			;1f4d   ; fin de prepara_la_letra
pon_su_color:		; El de la ventana
	push af			;1f4e   ; guarda A y banderas: hace falta para otra cosa (el color de la letra que se prepara)
	ld a,e			;1f4f
	ld (01fe4h),a		;1f50   ; guarda el color de la letra que se prepara
	ld a,(01fa0h)		;1f53   ; el dibujo que se prepara: su ancho
	or 040h		;1f56   ; el dibujo que se prepara: su ancho, con los bits de 0x40 puestos
	ld (01fa0h),a		;1f58   ; guarda el dibujo que se prepara: su ancho
	pop af			;1f5b   ; A y banderas otra vez, como en 0x1F4E
	ret			;1f5c   ; fin de pon_su_color
dibujo_de_la_letra:		; HL
	ld de,(01f9bh)		;1f5d   ; lo que ocupa cada letra
	call multiplica		;1f61   ; HL = A x DE
	ld bc,(01f99h)		;1f64   ; donde empieza el juego de letras
	add hl,bc			;1f68   ; HL + donde empieza el juego de letras
	ret			;1f69   ; fin de dibujo_de_la_letra
elige_las_letras:		; Las pequenias o las griegas
	ld l,(ix+000h)		;1f6a   ; el juego de letras
	ld h,(ix+001h)		;1f6d   ; el juego, byte alto
	ld (01f99h),hl		;1f70   ; guarda donde empieza el juego de letras
	ld l,(ix+002h)		;1f73   ; lo que ocupa cada una
	ld h,(ix+003h)		;1f76   ; lo que ocupa, byte alto
	ld (01f9bh),hl		;1f79   ; guarda lo que ocupa cada letra
	ld a,(ix+004h)		;1f7c   ; su ancho
	ld (01f9dh),a		;1f7f   ; guarda el ancho de la letra
	srl a		;1f82   ; entre 4: su ancho
	srl a		;1f84   ; entre 4: su ancho
	ld (01fa0h),a		;1f86   ; guarda el dibujo que se prepara: su ancho
	ld a,(ix+005h)		;1f89   ; su alto
	ld (01f9eh),a		;1f8c   ; guarda el alto de la letra
	ld (01fa1h),a		;1f8f   ; guarda el dibujo que se prepara: su alto
	ld a,(ix+006h)		;1f92   ; su cursor
	ld (01f9fh),a		;1f95   ; guarda el dibujo del cursor
	ret			;1f98   ; fin de elige_las_letras

; ----------------------------------------------------------------------
; DATOS letras_de_ahora: Las griegas o las pequenias
;   0x1f99..0x1fa0  (7 bytes)
DATA_letras_de_ahora:
	defb 03bh,068h,010h,000h,008h,008h,031h	; 1f99

; ----------------------------------------------------------------------
; DATOS letra_preparada: Su ancho, su alto y donde esta su color
;   0x1fa0..0x1fa4  (4 bytes)
DATA_letra_preparada:
	defb 042h,008h,0e4h,01fh	; 1fa0

; ----------------------------------------------------------------------
; DATOS puntos_de_la_letra: Los de la letra que se va a pintar
;   0x1fa4..0x1fe4  (64 bytes)
DATA_puntos_de_la_letra:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1fa4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1fb4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1fc4  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 1fd4  ................

; ----------------------------------------------------------------------
; DATOS color_de_la_letra: El de la ventana
;   0x1fe4..0x1fe5  (1 bytes)
DATA_color_de_la_letra:
	defb 001h	; 1fe4

; ======================================================================
; CODIGO 0x1fe5..0x2021  (60 bytes)
; ======================================================================


rectangulo_liso:		; En caracteres
	srl d		;1fe5   ; su ancho: entre 2
	srl d		;1fe7   ; su ancho: entre 2
borra_rectangulo:		; D por E, en X = C, Y = B
	ld hl,02052h		;1fe9   ; marcas de como se pinta
	bit 1,(hl)		;1fec   ; bit 1 de marcas de como se pinta?
	jr nz,borra_rectangulo_1		;1fee   ; si: adelante, a 0x1FFA: en la pantalla
	push af			;1ff0   ; guarda A y banderas mientras llama a llena_rectangulo
	push de			;1ff1   ; guarda DE mientras llama a llena_rectangulo
	push bc			;1ff2   ; guarda BC mientras llama a llena_rectangulo
	call llena_rectangulo		;1ff3   ; en la pantalla
	pop bc			;1ff6   ; BC otra vez, como en 0x1FF2
	pop de			;1ff7   ; DE otra vez, como en 0x1FF1
	pop af			;1ff8   ; A y banderas otra vez, como en 0x1FF0
	ret			;1ff9   ; fin de borra_rectangulo
borra_rectangulo_1:
	push af			;1ffa   ; guarda A y banderas mientras llama a llena_rectangulo
	push de			;1ffb   ; guarda DE mientras llama a llena_rectangulo
	push bc			;1ffc   ; guarda BC mientras llama a llena_rectangulo
	call llena_rectangulo		;1ffd   ; en la pantalla
	pop bc			;2000   ; BC otra vez, como en 0x1FFC
	pop de			;2001   ; DE otra vez, como en 0x1FFB
	pop af			;2002   ; A y banderas otra vez, como en 0x1FFA
	ret			;2003   ; fin de borra_rectangulo
llena_rectangulo:		; En la pantalla
	push af			;2004   ; guarda A y banderas mientras llama a dir_vram_y_color y dir_vram
	push de			;2005   ; guarda DE, que saldra en BC
	push bc			;2006   ; guarda BC mientras llama a dir_vram_y_color
	call dir_vram_y_color		;2007   ; DE, los puntos
	pop bc			;200a   ; BC otra vez: DE, la direccion de los puntos en B y C
	call dir_vram		;200b   ; DE, la direccion de los puntos en B y C
	ex de,hl			;200e   ; HL pasa a DE: DE, la direccion de los puntos en B y C
	pop bc			;200f   ; BC, con lo que habia en DE
	pop af			;2010   ; A y banderas otra vez, como en 0x2004
	jp borra_en_la_pantalla		;2011   ; rectangulo sin puntos y del color puesto
pinta_dibujo:		; El HL, en X = C, Y = B
	ld a,(02052h)		;2014   ; marcas de como se pinta
	bit 1,a		;2017   ; bit 1 de marcas de como se pinta?
	jr z,pinta_dibujo_1		;2019   ; no: adelante, a 0x201E: el HL, en X = C, Y = B
	jp dibujo_a_la_pantalla		;201b   ; el HL, en X = C, Y = B
pinta_dibujo_1:
	jp dibujo_a_la_pantalla		;201e   ; el HL, en X = C, Y = B

; ----------------------------------------------------------------------
; DATOS suelto_2021: Un ret al que no se llega
;   0x2021..0x2022  (1 bytes)
DATA_suelto_2021:
	defb 0c9h	; 2021

; ======================================================================
; CODIGO 0x2022..0x202d  (11 bytes)
; ======================================================================


suelto_parpadeo:		; Cambia un byte del codigo de pintar; nadie la llama
	push af			;2022   ; guarda A y banderas: hace falta para otra cosa (un byte del codigo de pintar)
	ld a,(0288eh)		;2023   ; un byte del codigo de pintar
	xor 040h		;2026   ; un byte del codigo de pintar, con los bits de 0x40 del reves
	ld (0288eh),a		;2028   ; guarda un byte del codigo de pintar
	pop af			;202b   ; A y banderas otra vez, como en 0x2022
	ret			;202c   ; fin de suelto_parpadeo

; ----------------------------------------------------------------------
; DATOS ventana: Marcas, margenes, sitio, a quien sigue, sus topes, y donde
;   estan el mapa y las losetas
;   0x202d..0x2054  (39 bytes)
DATA_ventana:
	defb 000h,00ah,0b6h,00ah,096h,000h,000h,000h,000h,075h,08eh,010h,000h,010h,000h,000h	; 202d  .........u......
	defb 000h,000h,000h,000h,002h,000h,002h,030h,001h,050h,001h,000h,000h,023h,042h,043h	; 203d  .......0.P...#BC
	defb 02dh,000h,000h,000h,000h,000h,000h	; 204d

; ----------------------------------------------------------------------
; DATOS ventana_en_la_pantalla: X, Y, ancho y alto
;   0x2054..0x205c  (8 bytes)
DATA_ventana_en_la_pantalla:
	defb 000h,000h,000h,000h,0d0h,000h,0b0h,000h	; 2054  ........

; ----------------------------------------------------------------------
; DATOS control_de_ahora: El que se pinta
;   0x205c..0x205e  (2 bytes)
DATA_control_de_ahora:
	defb 08bh,058h	; 205c

; ----------------------------------------------------------------------
; DATOS sigue_por_aqui: Donde continua el programa; y un byte que sobra
;   0x205e..0x2061  (3 bytes)
DATA_sigue_por_aqui:
	defb 072h,003h,000h	; 205e

; ======================================================================
; CODIGO 0x2061..0x2461  (1024 bytes)
; ======================================================================


saca_una_imagen:		; La ventana, las fichas y a la pantalla
	ld de,(02058h)		;2061   ; el ancho de la ventana
	srl d		;2065   ; el ancho de la ventana, byte alto: entre 2
	rr e		;2067   ; el ancho de la ventana, byte bajo: a la derecha, con el acarreo
	srl d		;2069   ; el ancho de la ventana, byte alto: entre 2
	rr e		;206b   ; el ancho de la ventana, byte bajo: a la derecha, con el acarreo
	srl d		;206d   ; el ancho de la ventana, byte alto: entre 2
	rr e		;206f   ; el ancho de la ventana, byte bajo: a la derecha, con el acarreo
	ld (02a5bh),de		;2071   ; guarda los caracteres de una fila del cuadro
	call mira_la_ventana		;2075   ; A quien sigue, y el decorado
	call pinta_las_fichas		;2078   ; una a una
	call cuadro_a_la_pantalla		;207b   ; lo que cabe en la ventana, a la VRAM
	ret			;207e   ; fin de saca_una_imagen
mira_la_ventana:		; A quien sigue, y el decorado
	ld iy,0202dh		;207f   ; marcas de la ventana
	ld ix,(02036h)		;2083   ; la ficha a la que sigue la ventana
	call sitio_de_la_ficha		;2087   ; lo copia para pintarla
	call ventana_a_lo_ancho		;208a   ; con sus dos topes
	call ventana_a_lo_alto		;208d   ; con sus dos topes
	xor a			;2090   ; A a cero, para si hay que pintar los colores
	ld (090d2h),a		;2091   ; guarda si hay que pintar los colores
	ld a,(02052h)		;2094   ; marcas de como se pinta
	bit 2,a		;2097   ; bit 2 de marcas de como se pinta?
	jp nz,cuadro_vacio		;2099   ; si: sin decorado
	jp pinta_el_decorado		;209c   ; las losetas que se ven
ventana_a_lo_ancho:		; Con sus dos topes
	ld a,(0202dh)		;209f   ; marcas de la ventana
	and 080h		;20a2   ; marcas de la ventana: solo los bits de 0x80
	ret nz			;20a4   ; sale de ventana_a_lo_ancho si no es cero: marcas de la ventana
	ld de,(02032h)		;20a5   ; X de la ventana
	ld hl,(090c3h)		;20a9   ; X de lo que se pinta
	sbc hl,de		;20ac   ; X de lo que se pinta - X de la ventana
	jp m,ventana_a_lo_ancho_2		;20ae   ; la pulga esta a la izquierda de la ventana
	ld bc,(0202eh)		;20b1   ; lo que sobra a la izquierda
	ld b,000h		;20b5
	push hl			;20b7   ; guarda HL, que saldra en BC
	sbc hl,bc		;20b8   ; X de lo que se pinta - BC
	pop bc			;20ba   ; BC, con lo que habia en HL
	ret z			;20bb   ; sale de ventana_a_lo_ancho si es cero
	jr c,ventana_a_lo_ancho_2		;20bc   ; si: adelante, a 0x20E8: quita el bit 4: marcas de la ventana
	ld l,c			;20be
	ld h,b			;20bf
	res 5,(iy+000h)		;20c0   ; quita el bit 5: marcas de la ventana
	ld bc,(0202fh)		;20c4   ; lo que sobra a la derecha
	ld b,000h		;20c8
	sbc hl,bc		;20ca   ; HL - BC
	ret c			;20cc   ; sale de ventana_a_lo_ancho si hay acarreo
	add hl,de			;20cd   ; HL + X de la ventana
	ex de,hl			;20ce   ; HL pasa a DE, y al reves
	ld hl,(02040h)		;20cf   ; el ancho del hoyo, en puntos
	ld bc,(02058h)		;20d2   ; el ancho de la ventana
	sbc hl,bc		;20d6   ; el ancho del hoyo, en puntos - el ancho de la ventana
	push hl			;20d8   ; guarda HL: hace falta para otra cosa (pone el bit 5: marcas de la ventana)
	sbc hl,de		;20d9   ; el ancho del hoyo, en puntos - X de la ventana
	pop hl			;20db   ; HL otra vez: pone el bit 5: marcas de la ventana
	jr nc,ventana_a_lo_ancho_1		;20dc   ; no: adelante, a 0x20E3: X de la ventana
	ex de,hl			;20de   ; HL pasa a DE, y al reves
	set 5,(iy+000h)		;20df   ; pone el bit 5: marcas de la ventana
ventana_a_lo_ancho_1:
	ld (02032h),de		;20e3   ; guarda X de la ventana
	ret			;20e7   ; fin de ventana_a_lo_ancho
ventana_a_lo_ancho_2:
	res 4,(iy+000h)		;20e8   ; quita el bit 4: marcas de la ventana
	add hl,de			;20ec   ; X de lo que se pinta + X de la ventana
	ex de,hl			;20ed   ; HL pasa a DE: quita el bit 4: marcas de la ventana
	ld hl,(0203ch)		;20ee   ; lo minimo de X de la ventana
	or a			;20f1   ; sin acarreo, para restar bien
	sbc hl,de		;20f2   ; lo minimo de X de la ventana - X de lo que se pinta
	jp m,ventana_a_lo_ancho_3		;20f4   ; no puede ir mas a la izquierda
	ld de,(0203ch)		;20f7   ; lo minimo de X de la ventana
	set 4,(iy+000h)		;20fb   ; pone el bit 4: marcas de la ventana
ventana_a_lo_ancho_3:
	ld (02032h),de		;20ff   ; guarda X de la ventana
	ret			;2103   ; fin de ventana_a_lo_ancho
ventana_a_lo_alto:		; Con sus dos topes
	ld a,(0202dh)		;2104   ; marcas de la ventana
	and 040h		;2107   ; marcas de la ventana: solo los bits de 0x40
	ret nz			;2109   ; sale de ventana_a_lo_alto si no es cero: marcas de la ventana
	ld de,(02034h)		;210a   ; Y de la ventana
	ld hl,(090c5h)		;210e   ; Y de lo que se pinta
	sbc hl,de		;2111   ; Y de lo que se pinta - Y de la ventana
	jp m,ventana_a_lo_alto_2		;2113   ; la pulga esta por encima de la ventana
	ld bc,(02030h)		;2116   ; lo que sobra arriba
	ld b,000h		;211a
	push hl			;211c   ; guarda HL, que saldra en BC
	sbc hl,bc		;211d   ; Y de lo que se pinta - BC
	pop bc			;211f   ; BC, con lo que habia en HL
	ret z			;2120   ; sale de ventana_a_lo_alto si es cero
	jr c,ventana_a_lo_alto_2		;2121   ; si: adelante, a 0x214D: quita el bit 3: marcas de la ventana
	ld l,c			;2123
	ld h,b			;2124
	res 2,(iy+000h)		;2125   ; quita el bit 2: marcas de la ventana
	ld bc,(02031h)		;2129   ; lo que sobra abajo
	ld b,000h		;212d
	sbc hl,bc		;212f   ; HL - BC
	ret c			;2131   ; sale de ventana_a_lo_alto si hay acarreo
	add hl,de			;2132   ; HL + Y de la ventana
	ex de,hl			;2133   ; HL pasa a DE, y al reves
	ld hl,(02042h)		;2134   ; el alto del hoyo, en puntos
	ld bc,(0205ah)		;2137   ; el alto de la ventana
	sbc hl,bc		;213b   ; el alto del hoyo, en puntos - el alto de la ventana
	push hl			;213d   ; guarda HL: hace falta para otra cosa (pone el bit 2: marcas de la ventana)
	sbc hl,de		;213e   ; el alto del hoyo, en puntos - Y de la ventana
	pop hl			;2140   ; HL otra vez: pone el bit 2: marcas de la ventana
	jr nc,ventana_a_lo_alto_1		;2141   ; no: adelante, a 0x2148: Y de la ventana
	ex de,hl			;2143   ; HL pasa a DE, y al reves
	set 2,(iy+000h)		;2144   ; pone el bit 2: marcas de la ventana
ventana_a_lo_alto_1:
	ld (02034h),de		;2148   ; guarda Y de la ventana
	ret			;214c   ; fin de ventana_a_lo_alto
ventana_a_lo_alto_2:
	res 3,(iy+000h)		;214d   ; quita el bit 3: marcas de la ventana
	add hl,de			;2151   ; Y de lo que se pinta + Y de la ventana
	ex de,hl			;2152   ; HL pasa a DE: quita el bit 3: marcas de la ventana
	ld hl,(0203eh)		;2153   ; lo minimo de Y de la ventana
	or a			;2156   ; marcas de la ventana: es cero?
	push hl			;2157   ; guarda HL: hace falta para otra cosa (no puede ir mas arriba)
	sbc hl,de		;2158   ; lo minimo de Y de la ventana - Y de lo que se pinta
	pop hl			;215a   ; HL otra vez: no puede ir mas arriba
	jp m,ventana_a_lo_alto_3		;215b   ; no puede ir mas arriba
	ld de,(0203eh)		;215e   ; lo minimo de Y de la ventana
	set 3,(iy+000h)		;2162   ; pone el bit 3: marcas de la ventana
ventana_a_lo_alto_3:
	ld (02034h),de		;2166   ; guarda Y de la ventana
	ret			;216a   ; fin de ventana_a_lo_alto
pinta_el_decorado:		; Las losetas que se ven
	call donde_mira_la_ventana		;216b   ; la X y la Y de su esquina
	call losetas_a_la_vista		;216e   ; los dibujos de los caracteres que se ven
	jp pinta_las_losetas		;2171   ; A golpe de pila
pinta_las_fichas:		; Una a una
	call donde_mira_la_ventana		;2174   ; la X y la Y de su esquina
	ld ix,08e75h		;2177   ; las fichas
pinta_las_fichas_1:
	ld a,(ix+000h)		;217b   ; marcas
	cp 0ffh		;217e   ; es 0xFF? (marcas)
	ret z			;2180   ; sale de pinta_las_fichas si es igual (marcas)
	bit 7,a		;2181   ; bit 7 de marcas?
	jr z,pinta_las_fichas_2		;2183   ; no: adelante, a 0x2190
	set 6,(ix+000h)		;2185   ; pone la marca: no se ve en la ventana
	push ix		;2189   ; guarda IX mientras llama a pinta_una_ficha
	call pinta_una_ficha		;218b   ; su postura, por piezas o entera
	pop ix		;218e   ; IX otra vez, como en 0x2189
pinta_las_fichas_2:
	ld bc,00012h		;2190   ; 18: para sumarlo
	add ix,bc		;2193   ; IX, 18 mas: a lo que sigue
	jp pinta_las_fichas_1		;2195   ; atras, a 0x217B: marcas
pinta_una_ficha:		; Su postura, por piezas o entera
	call sitio_de_la_ficha		;2198   ; lo copia para pintarla
	ld a,(090c3h)		;219b   ; X de lo que se pinta
	and 0fch		;219e   ; X de lo que se pinta: solo los bits de 0xFC
	ld (090c3h),a		;21a0   ; guarda X de lo que se pinta
	ld l,(ix+00bh)		;21a3   ; tipo
	ld c,(ix+00ah)		;21a6   ; postura
	call busca_dibujo		;21a9   ; HL, el del tipo L y la postura C
	bit 7,b		;21ac   ; bit 7 de B?
	jp z,pinta_un_dibujo		;21ae   ; no: si cae dentro de la ventana
	res 7,b		;21b1   ; quita el bit 7 de B
	ld a,b			;21b3
	jp pinta_por_piezas		;21b4   ; una figura hecha de varias
busca_dibujo:		; HL, el del tipo L y la postura C
	xor a			;21b7   ; A a cero, para si el dibujo va del reves
	ld (090d4h),a		;21b8   ; guarda si el dibujo va del reves
	ld h,a			;21bb
	add hl,hl			;21bc   ; x 8: si el dibujo va del reves
	add hl,hl			;21bd   ; x 8: si el dibujo va del reves
	add hl,hl			;21be   ; x 8: si el dibujo va del reves
	ld de,05bddh		;21bf   ; 23517: para sumarlo
	add hl,de			;21c2   ; HL + 23517: para sumarlo
	ld e,(hl)			;21c3   ; E, byte bajo de la direccion leida
	inc hl			;21c4   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;21c5   ; D, byte alto de la direccion leida
	ld l,c			;21c6
	ld h,a			;21c7
	add hl,hl			;21c8   ; x 2: D, byte alto de la direccion leida
	add hl,de			;21c9   ; HL + DE
	ld a,(hl)			;21ca   ; lee el byte que toca
	inc hl			;21cb   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;21cc
	ld l,a			;21cd
	call borra_lo_de_antes		;21ce   ; dos marcas a cero
	bit 7,h		;21d1   ; bit 7 de H?
	jr z,ancho_y_alto		;21d3   ; no: B y C, los del dibujo
	ld a,004h		;21d5   ; 4, para si el dibujo va del reves
	ld (090d4h),a		;21d7   ; guarda si el dibujo va del reves
	res 7,h		;21da   ; quita el bit 7 de H
ancho_y_alto:		; B y C, los del dibujo
	ld b,(hl)			;21dc
	inc hl			;21dd   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;21de
	inc hl			;21df   ; HL al byte siguiente, para la proxima
	ret			;21e0   ; fin de ancho_y_alto
borra_lo_de_antes:		; Dos marcas a cero
	ld a,000h		;21e1   ; 0, para como se pinta el dibujo
	ld (090d5h),a		;21e3   ; guarda como se pinta el dibujo
	ret			;21e6   ; fin de borra_lo_de_antes
pinta_un_dibujo:		; Si cae dentro de la ventana
	call recorta_el_dibujo		;21e7   ; lo que cae dentro
	ret c			;21ea   ; sale de pinta_un_dibujo si recorta_el_dibujo vuelve con C
	res 6,(ix+000h)		;21eb   ; quita la marca: no se ve en la ventana
	bit 5,(ix+000h)		;21ef   ; sin pintar?
	ret nz			;21f3   ; si: sale de pinta_un_dibujo
	push hl			;21f4   ; guarda HL, que saldra en BC
	push de			;21f5   ; guarda DE mientras llama a salta_lo_recortado
	call salta_lo_recortado		;21f6   ; HL, lo que hay que saltarse del dibujo
	pop de			;21f9   ; DE otra vez: el ancho del dibujo, en columnas
	pop bc			;21fa   ; BC, con lo que habia en HL
	add hl,bc			;21fb   ; HL + BC
	ld bc,(090d1h)		;21fc   ; el ancho del dibujo, en columnas
	ld a,(090c1h)		;2200   ; el alto que se ve del dibujo
	ld b,a			;2203   ; el alto que se ve del dibujo, a B
	ld a,(090bfh)		;2204   ; el ancho que se ve del dibujo
	jp pinta_en_el_cuadro_2		;2207   ; elige la rutina segun el lado y los puntos
recorta_el_dibujo:		; Lo que cae dentro
	ld a,b			;220a
	ld (090d1h),a		;220b   ; guarda el ancho del dibujo, en columnas
	ld b,000h		;220e
	ld (090b9h),bc		;2210   ; guarda el alto del dibujo, en puntos
	ld c,a			;2214
	sla c		;2215   ; C: x 2
	rl b		;2217   ; B: a la izquierda, con el acarreo
	sla c		;2219   ; C: x 2
	rl b		;221b   ; B: a la izquierda, con el acarreo
	ld (090b7h),bc		;221d   ; guarda el ancho del dibujo, en puntos
donde_se_pinta:		; DE, su sitio en el cuadro; acarreo si no se ve
	push hl			;2221   ; guarda HL mientras llama a recorta_a_la_ventana y dir_en_la_ventana
	call recorta_a_la_ventana		;2222   ; por los cuatro lados
	jr c,donde_se_pinta_1		;2225   ; si: adelante, a 0x2235
	ld a,(090bdh)		;2227   ; Y del dibujo en la ventana
	ld b,a			;222a   ; Y del dibujo en la ventana, a B
	ld a,(090bbh)		;222b   ; X del dibujo en la ventana
	ld c,a			;222e   ; X del dibujo en la ventana, a C
	call dir_en_la_ventana		;222f   ; DE, la direccion en el cuadro
	pop hl			;2232   ; HL otra vez, como en 0x2221
	or a			;2233   ; sin acarreo; Z si A es cero
	ret			;2234   ; fin de donde_se_pinta
donde_se_pinta_1:
	pop hl			;2235   ; saca HL, que se guardo antes de llegar aqui
	scf			;2236   ; acarreo: donde_se_pinta dice que no
	ret			;2237   ; sale con acarreo de donde_se_pinta
pinta_por_piezas:		; Una figura hecha de varias; aqui no hay ninguna
	dec hl			;2238   ; HL, al byte de antes
	push hl			;2239   ; HL pasa a IY
	pop iy		;223a   ; y ya esta en IY
	ld l,(iy+000h)		;223c   ; Y de la pieza
	ld h,(iy+001h)		;223f   ; X de la pieza
	ld b,a			;2242
	push hl			;2243   ; HL pasa a IY
	pop iy		;2244   ; y ya esta en IY
	ld a,(090d4h)		;2246   ; si el dibujo va del reves
	jr pinta_las_piezas		;2249   ; una a una
pinta_las_piezas:		; Una a una
	push bc			;224b   ; guarda BC mientras llama a sitio_de_la_ficha y ancho_y_alto
	push iy		;224c   ; guarda IY mientras llama a sitio_de_la_ficha y ancho_y_alto
	push ix		;224e   ; guarda IX mientras llama a sitio_de_la_ficha y ancho_y_alto
	push af			;2250   ; guarda A y banderas mientras llama a sitio_de_la_ficha y ancho_y_alto
	ld c,(iy+001h)		;2251   ; X de la pieza
	ld e,a			;2254   ; si el dibujo va del reves, a E
	or a			;2255   ; si el dibujo va del reves: es cero?
	jr z,pinta_las_piezas_1		;2256   ; si: adelante, a 0x225B: Y de la pieza
	ld c,(iy+002h)		;2258   ; X de la pieza, del reves
pinta_las_piezas_1:
	ld a,(iy+000h)		;225b   ; Y de la pieza
	push bc			;225e   ; guarda BC mientras llama a sitio_de_la_ficha
	ld c,a			;225f   ; Y de la pieza, a C
	ld b,000h		;2260
	and 080h		;2262   ; Y de la pieza: solo los bits de 0x80
	jr z,pinta_las_piezas_2		;2264   ; si: adelante, a 0x2267: lo copia para pintarla
	dec b			;2266
pinta_las_piezas_2:
	call sitio_de_la_ficha		;2267   ; lo copia para pintarla
	ld hl,(090c5h)		;226a   ; Y de lo que se pinta
	add hl,bc			;226d   ; Y de lo que se pinta + BC
	ld (090c5h),hl		;226e   ; guarda Y de lo que se pinta
	pop bc			;2271   ; BC otra vez, como en 0x225E
	ld b,000h		;2272   ; B a cero: solo cuenta C
	bit 7,c		;2274   ; bit 7 de C?
	jr z,pinta_las_piezas_3		;2276   ; no: adelante, a 0x2279: X de lo que se pinta
	dec b			;2278   ; B a cero: solo cuenta C - 1
pinta_las_piezas_3:
	ld hl,(090c3h)		;2279   ; X de lo que se pinta
	add hl,bc			;227c   ; X de lo que se pinta + BC
	ld (090c3h),hl		;227d   ; guarda X de lo que se pinta
	ld l,(iy+003h)		;2280   ; su dibujo
	ld h,(iy+004h)		;2283   ; su dibujo, byte alto
	xor a			;2286   ; A a cero, y sin acarreo
	bit 7,h		;2287   ; bit 7 de su dibujo, byte alto?
	jr nz,pinta_las_piezas_4		;2289   ; si: adelante, a 0x228D: si el dibujo va del reves
	ld a,004h		;228b   ; 4, para si el dibujo va del reves
pinta_las_piezas_4:
	xor e			;228d   ; 4, para si el dibujo va del reves, comparado, bit a bit, con E
	and 004h		;228e   ; 4, para si el dibujo va del reves: solo los bits de 4
	ld (090d4h),a		;2290   ; guarda si el dibujo va del reves
	res 7,h		;2293   ; quita el bit 7 de su dibujo, byte alto
	call ancho_y_alto		;2295   ; B y C, los del dibujo
	call pinta_un_dibujo		;2298   ; si cae dentro de la ventana
	pop af			;229b   ; A y banderas otra vez, como en 0x2250
	pop ix		;229c   ; IX otra vez, como en 0x224E
	pop iy		;229e   ; IY otra vez, como en 0x224C
	ld de,00005h		;22a0   ; 5: para sumarlo
	add iy,de		;22a3   ; IY, 5 mas: a lo que sigue
	pop bc			;22a5   ; BC otra vez, como en 0x224B
	djnz pinta_las_piezas		;22a6   ; repite desde 0x224B, B vueltas: X de la pieza
	ret			;22a8   ; fin de pinta_las_piezas
sitio_de_la_ficha:		; Lo copia para pintarla
	ld l,(ix+004h)		;22a9   ; Y
	ld h,(ix+005h)		;22ac   ; Y, byte alto
	ld (090c5h),hl		;22af   ; guarda Y de lo que se pinta
	ld l,(ix+006h)		;22b2   ; X
	ld h,(ix+007h)		;22b5   ; X, byte alto
	ld (090c3h),hl		;22b8   ; guarda X de lo que se pinta
	ret			;22bb   ; fin de sitio_de_la_ficha
recorta_a_la_ventana:		; Por los cuatro lados
	ld a,(090c3h)		;22bc   ; X de lo que se pinta
	and 0fch		;22bf   ; X de lo que se pinta: solo los bits de 0xFC
	ld (090c3h),a		;22c1   ; guarda X de lo que se pinta
	ld hl,00000h		;22c4
	ld (090c7h),hl		;22c7   ; guarda lo que se corta por la izquierda
	ld (090c9h),hl		;22ca   ; guarda lo que se corta por arriba
	call recorta_de_lado		;22cd   ; izquierda y derecha
	ret c			;22d0   ; sale de recorta_a_la_ventana si recorta_de_lado vuelve con C
	jr recorta_a_lo_alto		;22d1   ; arriba y abajo
recorta_de_lado:		; Izquierda y derecha
	ld hl,(090c3h)		;22d3   ; X de lo que se pinta
	ld de,(090d8h)		;22d6   ; X de la esquina de la ventana
	xor a			;22da   ; A a cero, y sin acarreo
	sbc hl,de		;22db   ; X de lo que se pinta - X de la esquina de la ventana
	jp p,recorta_de_lado_1		;22dd   ; empieza dentro de la ventana, o a su derecha
	ld de,(090b7h)		;22e0   ; el ancho del dibujo, en puntos
	add hl,de			;22e4   ; X de lo que se pinta + el ancho del dibujo, en puntos
	ccf			;22e5   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;22e6   ; sale de recorta_de_lado si hay acarreo
	ld a,l			;22e7   ; X de lo que se pinta, byte bajo, a A
	or h			;22e8   ; X de lo que se pinta, byte bajo, junto con X de lo que se pinta, byte alto
	scf			;22e9   ; acarreo: recorta_de_lado dice que no
	ret z			;22ea   ; sale de recorta_de_lado si es cero
	ld bc,00000h		;22eb
	ld (090bbh),bc		;22ee   ; guarda X del dibujo en la ventana
	ld (090bfh),hl		;22f2   ; guarda el ancho que se ve del dibujo
	ex de,hl			;22f5   ; HL pasa a DE: X de lo que se pinta
	or a			;22f6   ; sin acarreo, para restar bien
	sbc hl,de		;22f7   ; el ancho del dibujo, en puntos - X de lo que se pinta
	ld (090c7h),hl		;22f9   ; guarda lo que se corta por la izquierda
	ret			;22fc   ; fin de recorta_de_lado
recorta_de_lado_1:
	ex de,hl			;22fd   ; HL pasa a DE, y al reves
	ld hl,(02058h)		;22fe   ; el ancho de la ventana
	or a			;2301   ; sin acarreo, para restar bien
	sbc hl,de		;2302   ; el ancho de la ventana - X de lo que se pinta
	ret c			;2304   ; sale de recorta_de_lado si hay acarreo
	scf			;2305   ; acarreo: recorta_de_lado dice que no
	ret z			;2306   ; sale de recorta_de_lado si es cero
	ld (090bbh),de		;2307   ; guarda X del dibujo en la ventana
	ld (090bfh),hl		;230b   ; guarda el ancho que se ve del dibujo
	ld de,(090b7h)		;230e   ; el ancho del dibujo, en puntos
	or a			;2312   ; sin acarreo, para restar bien
	sbc hl,de		;2313   ; el ancho de la ventana - el ancho del dibujo, en puntos
	jr c,recorta_de_lado_2		;2315   ; si: adelante, a 0x231C
	ld (090bfh),de		;2317   ; guarda el ancho que se ve del dibujo
	ret			;231b   ; fin de recorta_de_lado
recorta_de_lado_2:
	or a			;231c   ; sin acarreo; Z si A es cero
	ret			;231d   ; fin de recorta_de_lado
recorta_a_lo_alto:		; Arriba y abajo
	ld hl,(090c5h)		;231e   ; Y de lo que se pinta
	ld de,(090dah)		;2321   ; Y de la esquina de la ventana
	xor a			;2325   ; A a cero, y sin acarreo
	sbc hl,de		;2326   ; Y de lo que se pinta - Y de la esquina de la ventana
	jp p,recorta_a_lo_alto_1		;2328   ; empieza dentro de la ventana, o debajo
	ld de,(090b9h)		;232b   ; el alto del dibujo, en puntos
	add hl,de			;232f   ; Y de lo que se pinta + el alto del dibujo, en puntos
	ccf			;2330   ; el acarreo, del reves: ahora avisa de lo contrario
	ret c			;2331   ; sale de recorta_a_lo_alto si hay acarreo
	ld a,l			;2332   ; Y de lo que se pinta, byte bajo, a A
	or h			;2333   ; Y de lo que se pinta, byte bajo, junto con Y de lo que se pinta, byte alto
	scf			;2334   ; acarreo: recorta_a_lo_alto dice que no
	ret z			;2335   ; sale de recorta_a_lo_alto si es cero
	ld bc,00000h		;2336
	ld (090bdh),bc		;2339   ; guarda Y del dibujo en la ventana
	ld (090c1h),hl		;233d   ; guarda el alto que se ve del dibujo
	ex de,hl			;2340   ; HL pasa a DE: Y de lo que se pinta
	or a			;2341   ; sin acarreo, para restar bien
	sbc hl,de		;2342   ; el alto del dibujo, en puntos - Y de lo que se pinta
	ld (090c9h),hl		;2344   ; guarda lo que se corta por arriba
	ret			;2347   ; fin de recorta_a_lo_alto
recorta_a_lo_alto_1:
	ex de,hl			;2348   ; HL pasa a DE, y al reves
	ld hl,(0205ah)		;2349   ; el alto de la ventana
	or a			;234c   ; sin acarreo, para restar bien
	sbc hl,de		;234d   ; el alto de la ventana - Y de lo que se pinta
	ret c			;234f   ; sale de recorta_a_lo_alto si hay acarreo
	scf			;2350   ; acarreo: recorta_a_lo_alto dice que no
	ret z			;2351   ; sale de recorta_a_lo_alto si es cero
	ld (090bdh),de		;2352   ; guarda Y del dibujo en la ventana
	ld (090c1h),hl		;2356   ; guarda el alto que se ve del dibujo
	ld de,(090b9h)		;2359   ; el alto del dibujo, en puntos
	xor a			;235d   ; A a cero, y sin acarreo
	sbc hl,de		;235e   ; el alto de la ventana - el alto del dibujo, en puntos
	jr c,recorta_a_lo_alto_2		;2360   ; si: adelante, a 0x2367
	ld (090c1h),de		;2362   ; guarda el alto que se ve del dibujo
	ret			;2366   ; fin de recorta_a_lo_alto
recorta_a_lo_alto_2:
	or a			;2367   ; sin acarreo; Z si A es cero
	ret			;2368   ; fin de recorta_a_lo_alto
donde_mira_la_ventana:		; La X y la Y de su esquina
	ld hl,(02034h)		;2369   ; Y de la ventana
	ld (090dah),hl		;236c   ; guarda Y de la esquina de la ventana
	ld hl,(02032h)		;236f   ; X de la ventana
	ld a,l			;2372   ; X de la ventana, byte bajo, a A
	and 0fch		;2373   ; X de la ventana, byte bajo: solo los bits de 0xFC
	ld l,a			;2375   ; X de la ventana, byte bajo, a L
	ld (090d8h),hl		;2376   ; guarda X de la esquina de la ventana
	ret			;2379   ; fin de donde_mira_la_ventana
cuadro_vacio:		; Sin decorado: a cero
	ld hl,02a5fh		;237a   ; los colores del cuadro
	ld (hl),006h		;237d   ; 6, en los colores del cuadro
	ld bc,0023ch		;237f   ; 572 bytes
	push hl			;2382   ; HL pasa a DE
	pop de			;2383   ; y ya esta en DE
	inc de			;2384   ; DE al byte siguiente, para la proxima
	dec bc			;2385   ; BC, al byte de antes de 572 bytes
	ldir		;2386   ; copia los colores del cuadro
	ld hl,09500h		;2388   ; el cuadro que se prepara
	ld (hl),000h		;238b   ; 0, en el cuadro que se prepara
	ld bc,011e0h		;238d   ; 4576 bytes
	push hl			;2390   ; HL pasa a DE
	pop de			;2391   ; y ya esta en DE
	inc de			;2392   ; DE al byte siguiente, para la proxima
	dec bc			;2393   ; BC, al byte de antes de 4576 bytes
	ldir		;2394   ; copia el cuadro que se prepara
	ret			;2396   ; fin de cuadro_vacio
dir_en_la_ventana:		; DE, la direccion en el cuadro
	ld a,(02054h)		;2397   ; X de la ventana en la pantalla
	add a,c			;239a   ; X de la ventana en la pantalla + C
	ld c,a			;239b
	ld a,(02056h)		;239c   ; Y de la ventana en la pantalla
	add a,b			;239f   ; Y de la ventana en la pantalla + B
	ld b,a			;23a0
dir_en_el_cuadro:		; DE, sin mirar la ventana
	xor a			;23a1   ; A a cero, y sin acarreo
	ld e,a			;23a2
	srl c		;23a3   ; C: entre 2
	srl c		;23a5   ; C: entre 2
	srl c		;23a7   ; C: entre 2
	push bc			;23a9   ; guarda BC mientras llama a multiplica
	adc a,000h		;23aa   ; A + 0, con el acarreo
	ld (02a5dh),a		;23ac   ; guarda si el dibujo empieza a media columna
	ld a,b			;23af
	ld de,(02a5bh)		;23b0   ; los caracteres de una fila del cuadro
	call multiplica		;23b4   ; HL = A x DE
	pop bc			;23b7   ; BC otra vez: el cuadro que se prepara
	ld b,000h		;23b8   ; B a cero: solo cuenta C
	add hl,bc			;23ba   ; HL + BC
	ld de,09500h		;23bb   ; el cuadro que se prepara
	add hl,de			;23be   ; HL + el cuadro que se prepara
	ex de,hl			;23bf   ; HL pasa a DE: el cuadro que se prepara
	ret			;23c0   ; fin de dir_en_el_cuadro
salta_lo_recortado:		; HL, lo que hay que saltarse del dibujo
	ld hl,00000h		;23c1
	ld de,(090c9h)		;23c4   ; lo que se corta por arriba
	or a			;23c8   ; sin acarreo, para restar bien
	sbc hl,de		;23c9   ; HL - lo que se corta por arriba
	jr z,salta_lo_recortado_1		;23cb   ; si: adelante, a 0x23D3: el ancho que se ve del dibujo
	ld a,(090d1h)		;23cd   ; el ancho del dibujo, en columnas
	call multiplica		;23d0   ; HL = A x DE
salta_lo_recortado_1:
	ld a,(090bfh)		;23d3   ; el ancho que se ve del dibujo
	srl a		;23d6   ; entre 4: el ancho que se ve del dibujo
	srl a		;23d8   ; entre 4: el ancho que se ve del dibujo
	ld (090bfh),a		;23da   ; guarda el ancho que se ve del dibujo
	ld de,(090c7h)		;23dd   ; lo que se corta por la izquierda
	ld d,000h		;23e1   ; D a cero: solo cuenta E
	srl e		;23e3   ; E: entre 2
	srl e		;23e5   ; E: entre 2
	ld a,(090d4h)		;23e7   ; si el dibujo va del reves
	and 004h		;23ea   ; si el dibujo va del reves: solo los bits de 4
	jr nz,salta_lo_recortado_2		;23ec   ; no: adelante, a 0x23F0: el ancho del dibujo, en columnas
	add hl,de			;23ee   ; HL + DE
	ret			;23ef   ; fin de salta_lo_recortado
salta_lo_recortado_2:
	ld bc,(090d1h)		;23f0   ; el ancho del dibujo, en columnas
	ld b,d			;23f4   ; D a cero: solo cuenta E, a B
	dec c			;23f5
	add hl,bc			;23f6   ; HL + BC
	sbc hl,de		;23f7   ; HL - DE
	ret			;23f9   ; fin de salta_lo_recortado
colores_anulados:		; No hace nada: detras esta lo que pintaba los colores
	ret			;23fa   ; un ret delante: los colores de las fichas se quedaron sin pintar
suelto_colores_2:		; Los colores de una ficha; nadie llega aqui
	ld bc,(090bbh)		;23fb   ; X del dibujo en la ventana
	srl c		;23ff   ; entre 8: X del dibujo en la ventana
	srl c		;2401   ; entre 8: X del dibujo en la ventana
	srl c		;2403   ; entre 8: X del dibujo en la ventana
	ex af,af'			;2405   ; guarda A en el otro juego: Y del dibujo en la ventana
	ld h,000h		;2406
	ld b,h			;2408
	ld a,(090bdh)		;2409   ; Y del dibujo en la ventana
	ld e,a			;240c   ; Y del dibujo en la ventana, a E
	push de			;240d   ; guarda DE: hace falta para otra cosa
	srl a		;240e   ; entre 8: Y del dibujo en la ventana
	srl a		;2410   ; entre 8: Y del dibujo en la ventana
	srl a		;2412   ; entre 8: Y del dibujo en la ventana
	push bc			;2414   ; guarda BC: hace falta para otra cosa
	ld l,a			;2415   ; Y del dibujo en la ventana, a L
	ld h,000h		;2416   ; H a cero, para multiplicar solo L
	add hl,hl			;2418   ; HL x 2, y ya esta
	ld c,l			;2419   ; Y del dibujo en la ventana, a C
	ld b,h			;241a   ; H a cero, para multiplicar solo L, a B
	add hl,hl			;241b   ; HL x 2, y quedan 1
	add hl,hl			;241c   ; HL x 2, y ya esta
	ld e,l			;241d   ; Y del dibujo en la ventana, a E
	ld d,h			;241e   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;241f   ; HL x 2, y ya esta
	add hl,de			;2420   ; HL + DE
	add hl,bc			;2421   ; HL + BC
	pop bc			;2422   ; BC otra vez: los colores del cuadro
	add hl,bc			;2423   ; HL + BC
	ld bc,02a5fh		;2424   ; los colores del cuadro
	add hl,bc			;2427   ; HL + los colores del cuadro
	pop de			;2428   ; DE otra vez: el ancho que se ve del dibujo
	ex af,af'			;2429   ; recupera el A guardado: el ancho que se ve del dibujo
	ld a,(090bfh)		;242a   ; el ancho que se ve del dibujo
	adc a,000h		;242d   ; el ancho que se ve del dibujo + 0, con el acarreo
	rra			;242f   ; el ancho que se ve del dibujo: a la derecha: el bit 0 sale al acarreo
	adc a,000h		;2430   ; el ancho que se ve del dibujo + 0, con el acarreo
	ld b,a			;2432   ; el ancho que se ve del dibujo, a B
	ld a,e			;2433
	and 007h		;2434   ; A: solo los bits de 7
	ld de,(090c1h)		;2436   ; el alto que se ve del dibujo
	add a,e			;243a   ; A + el alto que se ve del dibujo, byte bajo
	ld c,a			;243b
	and 007h		;243c   ; A: solo los bits de 7
	jr z,suelto_colores_2_1		;243e   ; si: adelante, a 0x2442
	ld a,001h		;2440
suelto_colores_2_1:
	srl c		;2442   ; C: entre 2
	srl c		;2444   ; C: entre 2
	srl c		;2446   ; C: entre 2
	add a,c			;2448
	ld c,a			;2449
	ld e,001h		;244a
suelto_colores_2_2:
	push bc			;244c   ; guarda BC: el bucle lo gasta
	push hl			;244d   ; guarda HL: el bucle lo gasta
suelto_colores_2_3:
	ld a,(hl)			;244e   ; lee el byte que toca
	and 0f8h		;244f   ; los colores del cuadro: solo los bits de 0xF8
	or e			;2451   ; los colores del cuadro, junto con E
	ld (hl),a			;2452   ; lo guarda donde apunta HL
	inc hl			;2453   ; HL al byte siguiente, para la proxima
	djnz suelto_colores_2_3		;2454   ; repite desde 0x244E, B vueltas
	pop hl			;2456   ; HL otra vez: los caracteres de una fila del cuadro
	ld bc,(02a5bh)		;2457   ; los caracteres de una fila del cuadro
	add hl,bc			;245b   ; HL + los caracteres de una fila del cuadro
	pop bc			;245c   ; BC otra vez, como en 0x244C
	dec c			;245d
	jr nz,suelto_colores_2_2		;245e   ; no: atras, a 0x244C
	ret			;2460   ; fin de suelto_colores_2

; ----------------------------------------------------------------------
; DATOS rutinas_de_pintar: Por el lado al que mira y donde empieza
;   0x2461..0x2471  (16 bytes)
DATA_rutinas_de_pintar:
	defb 0b1h,024h,0c6h,024h,0dch,024h,0f7h,024h,013h,025h,02eh,025h,04ah,025h,067h,025h	; 2461  .$.$.$.$.%.%J%g%

; ======================================================================
; CODIGO 0x2471..0x2585  (276 bytes)
; ======================================================================


pinta_en_el_cuadro_2:		; Elige la rutina segun el lado y los puntos
	exx			;2471   ; cambia al otro juego de registros: no hace nada
	call colores_anulados		;2472   ; no hace nada
	ld hl,(090d5h)		;2475   ; como se pinta el dibujo
	ld hl,00000h		;2478   ; 0: a lo que se suma
	ld de,(090d4h)		;247b   ; si el dibujo va del reves
	ld d,h			;247f   ; 0: a lo que se suma, byte alto, a D
	add hl,de			;2480   ; 0: a lo que se suma + DE
	ld a,(02a5dh)		;2481   ; si el dibujo empieza a media columna
	add a,a			;2484   ; x 2: si el dibujo empieza a media columna
	add a,l			;2485   ; si el dibujo empieza a media + si el + 0: a lo que se suma, byte bajo
	ld e,a			;2486   ; si el dibujo empieza a media + 0, a E
	ld hl,02461h		;2487   ; por el lado al que mira y donde empieza
	add hl,de			;248a   ; por el lado al que mira y donde empieza + DE
	ld a,(hl)			;248b   ; lee por el lado al que mira y donde empieza
	inc hl			;248c   ; HL al byte siguiente de por el lado al que mira y donde empieza
	ld h,(hl)			;248d   ; H, de por el lado al que mira y donde empieza
	ld l,a			;248e   ; por el lado al que mira y donde empieza, a L
	push hl			;248f   ; HL pasa a IY
	pop iy		;2490   ; y ya esta en IY
	ld hl,00200h		;2492   ; cada byte con sus bits al reves
	exx			;2495   ; vuelve a los de antes
	ex de,hl			;2496   ; HL pasa a DE: cada byte con sus bits al reves
una_linea_del_dibujo:		; Salta a la rutina que toque
	push bc			;2497   ; guarda BC: hace falta para otra cosa (el ancho que se ve del dibujo)
	push de			;2498   ; guarda DE: hace falta para otra cosa (el ancho que se ve del dibujo)
	push hl			;2499   ; guarda HL: hace falta para otra cosa (el ancho que se ve del dibujo)
	ld a,(090bfh)		;249a   ; el ancho que se ve del dibujo
	ld b,a			;249d   ; el ancho que se ve del dibujo, a B
	jp (iy)		;249e
linea_siguiente_del_dibujo:		; Baja una en el cuadro
	pop hl			;24a0   ; HL otra vez: los caracteres de una fila del cuadro
	ld bc,(02a5bh)		;24a1   ; los caracteres de una fila del cuadro
	add hl,bc			;24a5   ; HL + los caracteres de una fila del cuadro
	pop de			;24a6   ; DE otra vez, como en 0x2498
	pop bc			;24a7   ; BC otra vez, como en 0x2497
	ld a,e			;24a8
	add a,c			;24a9
	ld e,a			;24aa
	jr nc,linea_siguiente_del_dibujo_1		;24ab   ; no: adelante, a 0x24AE
	inc d			;24ad
linea_siguiente_del_dibujo_1:
	djnz una_linea_del_dibujo		;24ae   ; repite desde 0x2497, B vueltas: el ancho que se ve del dibujo
	ret			;24b0   ; fin de linea_siguiente_del_dibujo
pinta_a1:		; Del derecho, desde media columna: una mitad
	ld a,(de)			;24b1   ; lee el byte que toca
	rlca			;24b2   ; A: gira a la izquierda
	rlca			;24b3   ; A: gira a la izquierda
	rlca			;24b4   ; A: gira a la izquierda
	rlca			;24b5   ; A: gira a la izquierda
	and 0f0h		;24b6   ; A: solo los bits de 0xF0
	cpl			;24b8
	and (hl)			;24b9
	ld c,a			;24ba
	ld a,(de)			;24bb   ; lee el byte que toca
	and 0f0h		;24bc   ; A: solo los bits de 0xF0
	or c			;24be
	ld (hl),a			;24bf   ; lo guarda donde apunta HL
	inc de			;24c0   ; DE al byte siguiente, que es el que toca
	djnz pinta_a2		;24c1   ; la otra mitad de la columna
	jp linea_siguiente_del_dibujo		;24c3   ; baja una en el cuadro
pinta_a2:		; La otra media
	ld a,(de)			;24c6   ; lee el byte que toca
	and 00fh		;24c7   ; A: solo los bits de 0x0F
	cpl			;24c9
	and (hl)			;24ca
	ld c,a			;24cb
pinta_a2_1:
	ld a,(de)			;24cc   ; lee el byte que toca
	rlca			;24cd   ; A: gira a la izquierda
	rlca			;24ce   ; A: gira a la izquierda
	rlca			;24cf   ; A: gira a la izquierda
	rlca			;24d0   ; A: gira a la izquierda
	and 00fh		;24d1   ; A: solo los bits de 0x0F
	or c			;24d3
	ld (hl),a			;24d4   ; lo guarda donde apunta HL
	inc de			;24d5   ; DE al byte siguiente, para la proxima
	inc hl			;24d6   ; HL al byte siguiente, para la proxima
	djnz pinta_a1		;24d7   ; repite desde 0x24B1, B vueltas
	jp linea_siguiente_del_dibujo		;24d9   ; baja una en el cuadro
pinta_b1:		; Con otra rutina del mismo dibujo
	ld a,(de)			;24dc   ; lee el byte que toca
	exx			;24dd   ; cambia al otro juego de registros
	ld l,a			;24de
	ld a,(hl)			;24df   ; lee el byte que toca
	rlca			;24e0   ; A: gira a la izquierda
	rlca			;24e1   ; A: gira a la izquierda
	rlca			;24e2   ; A: gira a la izquierda
	rlca			;24e3   ; A: gira a la izquierda
	and 0f0h		;24e4   ; A: solo los bits de 0xF0
	exx			;24e6   ; vuelve a los de antes
	cpl			;24e7
	and (hl)			;24e8
	ld c,a			;24e9
	exx			;24ea   ; cambia al otro juego de registros
	ld a,(hl)			;24eb   ; lee el byte que toca
	and 0f0h		;24ec   ; A: solo los bits de 0xF0
	exx			;24ee   ; vuelve a los de antes
	or c			;24ef
	ld (hl),a			;24f0   ; lo guarda donde apunta HL
	dec de			;24f1   ; DE, al byte de antes
	djnz pinta_c1		;24f2   ; repite desde 0x23F7, B vueltas
	jp linea_siguiente_del_dibujo		;24f4   ; baja una en el cuadro
pinta_c1:		; Del derecho, desde el principio
	ld a,(de)			;24f7   ; lee el byte que toca
	exx			;24f8   ; cambia al otro juego de registros
	ld l,a			;24f9
	ld a,(hl)			;24fa   ; lee el byte que toca
	and 00fh		;24fb   ; A: solo los bits de 0x0F
	exx			;24fd   ; vuelve a los de antes
	cpl			;24fe
	and (hl)			;24ff
	ld c,a			;2500
	exx			;2501   ; cambia al otro juego de registros
	ld a,(hl)			;2502   ; lee el byte que toca
	rlca			;2503   ; A: gira a la izquierda
	rlca			;2504   ; A: gira a la izquierda
	rlca			;2505   ; A: gira a la izquierda
	rlca			;2506   ; A: gira a la izquierda
	and 00fh		;2507   ; A: solo los bits de 0x0F
	exx			;2509   ; vuelve a los de antes
	or c			;250a
	ld (hl),a			;250b   ; lo guarda donde apunta HL
	dec de			;250c   ; DE, al byte de antes
	inc hl			;250d   ; HL al byte siguiente, para la proxima
	djnz pinta_b1		;250e   ; repite desde 0x24DC, B vueltas
	jp linea_siguiente_del_dibujo		;2510   ; baja una en el cuadro
pinta_d1:		; Con tapado, desde el principio
	ld a,(de)			;2513   ; lee el byte que toca
	rlca			;2514   ; A: gira a la izquierda
	rlca			;2515   ; A: gira a la izquierda
	rlca			;2516   ; A: gira a la izquierda
	rlca			;2517   ; A: gira a la izquierda
	and 0f0h		;2518   ; A: solo los bits de 0xF0
	cpl			;251a
	exx			;251b   ; cambia al otro juego de registros
	ld e,a			;251c
	exx			;251d   ; vuelve a los de antes
	and (hl)			;251e
	ld c,a			;251f
	ld a,(de)			;2520   ; lee el byte que toca
	and 0f0h		;2521   ; A: solo los bits de 0xF0
	exx			;2523   ; cambia al otro juego de registros
	and e			;2524
	exx			;2525   ; vuelve a los de antes: la otra mitad de la columna
	or c			;2526
	ld (hl),a			;2527   ; lo guarda donde apunta HL
	inc de			;2528   ; DE al byte siguiente, que es el que toca
	djnz pinta_e1		;2529   ; la otra mitad de la columna
	jp linea_siguiente_del_dibujo		;252b   ; baja una en el cuadro
pinta_e1:		; Del reves, desde el principio
	ld a,(de)			;252e   ; lee el byte que toca
	and 00fh		;252f   ; A: solo los bits de 0x0F
	cpl			;2531
	exx			;2532   ; cambia al otro juego de registros
	ld e,a			;2533
	exx			;2534   ; vuelve a los de antes
	and (hl)			;2535
	ld c,a			;2536
	ld a,(de)			;2537   ; lee el byte que toca
	rlca			;2538   ; A: gira a la izquierda
	rlca			;2539   ; A: gira a la izquierda
	rlca			;253a   ; A: gira a la izquierda
	rlca			;253b   ; A: gira a la izquierda
	and 00fh		;253c   ; A: solo los bits de 0x0F
	exx			;253e   ; cambia al otro juego de registros
	and e			;253f
	exx			;2540   ; vuelve a los de antes
	or c			;2541
	ld (hl),a			;2542   ; lo guarda donde apunta HL
	inc de			;2543   ; DE al byte siguiente, para la proxima
	inc hl			;2544   ; HL al byte siguiente, para la proxima
	djnz pinta_d1		;2545   ; repite desde 0x2513, B vueltas
	jp linea_siguiente_del_dibujo		;2547   ; baja una en el cuadro
pinta_f1:		; Del reves, desde la mitad
	ld a,(de)			;254a   ; lee el byte que toca
	exx			;254b   ; cambia al otro juego de registros
	ld l,a			;254c
	ld a,(hl)			;254d   ; lee el byte que toca
	rlca			;254e   ; A: gira a la izquierda
	rlca			;254f   ; A: gira a la izquierda
	rlca			;2550   ; A: gira a la izquierda
	rlca			;2551   ; A: gira a la izquierda
	and 0f0h		;2552   ; A: solo los bits de 0xF0
	cpl			;2554
	ld e,a			;2555
	exx			;2556   ; vuelve a los de antes
	and (hl)			;2557
	ld c,a			;2558
	exx			;2559   ; cambia al otro juego de registros
	ld a,(hl)			;255a   ; lee el byte que toca
	and 0f0h		;255b   ; A: solo los bits de 0xF0
	and e			;255d
	exx			;255e   ; vuelve a los de antes: la otra mitad de la columna
	or c			;255f
	ld (hl),a			;2560   ; lo guarda donde apunta HL
	dec de			;2561   ; DE, al byte de antes
	djnz pinta_g1		;2562   ; la otra mitad de la columna
	jp linea_siguiente_del_dibujo		;2564   ; baja una en el cuadro
pinta_g1:		; Del reves, el ultimo caso
	ld a,(de)			;2567   ; lee el byte que toca
	exx			;2568   ; cambia al otro juego de registros
	ld l,a			;2569
	ld a,(hl)			;256a   ; lee el byte que toca
	and 00fh		;256b   ; A: solo los bits de 0x0F
	cpl			;256d
	ld e,a			;256e
	exx			;256f   ; vuelve a los de antes
	and (hl)			;2570
	ld c,a			;2571
	exx			;2572   ; cambia al otro juego de registros
	ld a,(hl)			;2573   ; lee el byte que toca
	rlca			;2574   ; A: gira a la izquierda
	rlca			;2575   ; A: gira a la izquierda
	rlca			;2576   ; A: gira a la izquierda
	rlca			;2577   ; A: gira a la izquierda
	and 00fh		;2578   ; A: solo los bits de 0x0F
	and e			;257a
	exx			;257b   ; vuelve a los de antes
	or c			;257c
	ld (hl),a			;257d   ; lo guarda donde apunta HL
	dec de			;257e   ; DE, al byte de antes
	inc hl			;257f   ; HL al byte siguiente, para la proxima
	djnz pinta_f1		;2580   ; repite desde 0x254A, B vueltas
	jp linea_siguiente_del_dibujo		;2582   ; baja una en el cuadro

; ----------------------------------------------------------------------
; DATOS rutinas_de_las_lineas: Una por linea del caracter: dieciseis de dos
;   bytes y dieciseis de uno
;   0x2585..0x25c5  (64 bytes)
DATA_rutinas_de_las_lineas:
	defb 038h,027h,043h,027h,04eh,027h,059h,027h,064h,027h,06fh,027h,07ah,027h,085h,027h	; 2585  8'C'N'Y'd'o'z'.'
	defb 090h,027h,09bh,027h,0a6h,027h,0b1h,027h,0bch,027h,0c7h,027h,0d2h,027h,0ddh,027h	; 2595  .'.'.'.'.'.'.'.'
	defb 0ebh,027h,0f5h,027h,0ffh,027h,009h,028h,013h,028h,01dh,028h,027h,028h,031h,028h	; 25a5  .'.'.'.(.(.('(1(
	defb 03bh,028h,045h,028h,04fh,028h,059h,028h,063h,028h,06dh,028h,077h,028h,081h,028h	; 25b5  ;(E(O(Y(c(m(w(.(

; ======================================================================
; CODIGO 0x25c5..0x288d  (712 bytes)
; ======================================================================


pinta_las_losetas:		; A golpe de pila
	exx			;25c5   ; cambia al otro juego de registros: donde empieza cada fila del cuadro
	ld hl,0288fh		;25c6   ; donde empieza cada fila del cuadro
	ld c,00bh		;25c9
	exx			;25cb   ; vuelve a los de antes: los saltos y los desplazamientos de esta
	call prepara_la_pintura		;25cc   ; los saltos y los desplazamientos de esta imagen
	di			;25cf   ; sin interrupciones mientras: la pila, mientras se pinta
	ld (090d6h),sp		;25d0   ; guarda la pila, mientras se pinta
	ld ix,090e0h		;25d4   ; los caracteres que se ven
pinta_las_losetas_1:
	ld b,000h		;25d8   ; 0 vueltas
	ld a,000h		;25da   ; el numero se escribe aqui desde 0x26A3
	ld (02612h),a		;25dc   ; lo escribe dentro de la instruccion de 0x2611
	ld a,000h		;25df   ; el numero se escribe aqui desde 0x26A9
	ld (02606h),a		;25e1   ; lo escribe dentro de la instruccion de 0x2605
	exx			;25e4   ; cambia al otro juego de registros: 13 vueltas
	ld b,00dh		;25e5   ; 13 vueltas
pinta_una_linea:		; Una linea de losetas
	ld sp,hl			;25e7
	exx			;25e8   ; cambia al otro juego de registros: un caracter
	ld l,(ix+000h)		;25e9   ; un caracter
	ld h,(ix+001h)		;25ec   ; el caracter, byte alto
	ld de,00000h		;25ef   ; 0: para sumarlo
	add hl,de			;25f2   ; HL + 0: para sumarlo
	inc ix		;25f3   ; IX al byte siguiente
	inc ix		;25f5   ; IX al byte siguiente
	ld c,0ffh		;25f7
	jp (iy)		;25f9
linea_siguiente_de_losetas:		; La de debajo
	ld iy,00000h		;25fb   ; el numero se escribe aqui desde 0x263A y 0x2662 y 0x26DB: HL, lo que hay en HL
	ld a,000h		;25ff   ; el numero se escribe aqui desde 0x262E y 0x268E: Y de la esquina de la ventana
	add a,a			;2601   ; x 2: se escribe aqui desde
	ld (025f0h),a		;2602   ; lo escribe dentro de la instruccion de 0x25EF
	ld a,000h		;2605   ; el numero se escribe aqui desde 0x25E1 y 0x260B
	add a,b			;2607   ; el numero se escribe aqui desde 0x25E1 + B
	ld b,a			;2608
	ld a,002h		;2609   ; 2, para lo escribe dentro de la instruccion de 0x2605
	ld (02606h),a		;260b   ; lo escribe dentro de la instruccion de 0x2605
	exx			;260e   ; cambia al otro juego de registros
	djnz pinta_una_linea		;260f   ; repite desde 0x25E7, 13 vueltas: un caracter
	ld a,000h		;2611   ; el numero se escribe aqui desde 0x25DC y 0x261B: 0 vueltas
	or a			;2613   ; el numero se escribe aqui desde 0x25DC y 0x261B: es cero?
	jr z,linea_siguiente_de_losetas_1		;2614   ; si: adelante, a 0x2623
	ld iy,00000h		;2616   ; el numero se escribe aqui desde 0x2640 y 0x2668 y 0x272F: HL, lo que hay en HL
	xor a			;261a   ; A a cero, y sin acarreo
	ld (02612h),a		;261b   ; lo escribe dentro de la instruccion de 0x2611
	ld b,001h		;261e
	jp pinta_una_linea		;2620   ; una linea de losetas
linea_siguiente_de_losetas_1:
	ld a,(025dbh)		;2623
	or a			;2626   ; A es cero?
	jr nz,linea_siguiente_de_losetas_2		;2627   ; no: adelante, a 0x262D: el bucle de lineas, cambiado
	inc ix		;2629   ; IX al byte siguiente
	inc ix		;262b   ; IX al byte siguiente
linea_siguiente_de_losetas_2:
	xor a			;262d   ; A a cero, para el bucle de lineas, cambiado
	ld (02600h),a		;262e   ; guarda el bucle de lineas, cambiado
	ld a,(025dbh)		;2631
	ld (025f0h),a		;2634   ; lo escribe dentro de la instruccion de 0x25EF
	ld hl,00000h		;2637
	ld (linea_siguiente_de_losetas+2),hl		;263a   ; lo escribe dentro de la instruccion de 0x25FB
	ld hl,00000h		;263d
	ld (02618h),hl		;2640   ; lo escribe dentro de la instruccion de 0x2616
	ld hl,00000h		;2643
	add hl,sp			;2646
	ld iy,00000h		;2647   ; el numero se escribe aqui desde 0x26F3: HL, lo que hay en HL
	dec c			;264b
	exx			;264c   ; vuelve a los de antes
	jp nz,pinta_las_losetas_1		;264d   ; no: atras, a 0x25D8: 0 vueltas
	ld a,000h		;2650   ; el numero se escribe aqui desde 0x2658 y 0x2694: el bucle de lineas, cambiado
	cp 010h		;2652   ; el numero se escribe aqui desde 0x2658 y 0x2694: 0x10?
	jr z,linea_siguiente_de_losetas_3		;2654   ; si: adelante, a 0x2672: la pila, mientras se pinta
	ld a,010h		;2656   ; 0x10, para lo escribe dentro de la instruccion de 0x2650
	ld (02651h),a		;2658   ; lo escribe dentro de la instruccion de 0x2650
	ld iy,00000h		;265b   ; el numero se escribe aqui desde 0x2701: HL, lo que hay en HL
	ld hl,00000h		;265f
	ld (linea_siguiente_de_losetas+2),hl		;2662   ; lo escribe dentro de la instruccion de 0x25FB
	ld hl,00000h		;2665
	ld (02618h),hl		;2668   ; lo escribe dentro de la instruccion de 0x2616
	exx			;266b   ; cambia al otro juego de registros
	ld c,001h		;266c
	exx			;266e   ; vuelve a los de antes
	jp pinta_las_losetas_1		;266f   ; atras, a 0x25D8: 0 vueltas
linea_siguiente_de_losetas_3:
	ld sp,(090d6h)		;2672   ; la pila, mientras se pinta
	ei			;2676   ; vuelven las interrupciones, y con ellas la musica
	ld hl,02a5fh		;2677   ; los colores del cuadro
	ld de,02a60h		;267a   ; el segundo de los colores del cuadro
	ld a,(02a5eh)		;267d   ; el color del hoyo
	ld (hl),a			;2680   ; lo guarda en los colores del cuadro
	ld bc,0023ch		;2681   ; 572 bytes
	dec bc			;2684   ; BC, al byte de antes de 572 bytes
	ldir		;2685   ; copia los colores del cuadro en: el segundo de los colores del cuadro
	ret			;2687   ; fin de linea_siguiente_de_losetas
prepara_la_pintura:		; Los saltos y los desplazamientos de esta imagen
	ld a,(090dah)		;2688   ; Y de la esquina de la ventana
	and 00fh		;268b   ; Y de la esquina de la ventana: solo los bits de 0x0F
	ld c,a			;268d   ; Y de la esquina de la ventana, a C
	ld (02600h),a		;268e   ; guarda el bucle de lineas, cambiado
	ld a,010h		;2691   ; 0x10 menos Y de la esquina de la ventana
	sub c			;2693   ; 0x10 menos Y de la esquina de la ventana - Y de la esquina de la ventana
	ld (02651h),a		;2694   ; lo escribe dentro de la instruccion de 0x2650
	ld a,(090d8h)		;2697   ; X de la esquina de la ventana
	srl a		;269a   ; entre 8: X de la esquina de la ventana
	srl a		;269c   ; entre 8: X de la esquina de la ventana
	srl a		;269e   ; entre 8: X de la esquina de la ventana
	and 001h		;26a0   ; X de la esquina de la ventana: solo los bits de 1
	ld c,a			;26a2   ; X de la esquina de la ventana, a C
	ld (025dbh),a		;26a3   ; lo escribe dentro de la instruccion de 0x25DA
	ld a,002h		;26a6   ; 2 menos X de la esquina de la ventana
	sub c			;26a8   ; 2 menos X de la esquina de la ventana - X de la esquina de la ventana
	ld (025e0h),a		;26a9   ; lo escribe dentro de la instruccion de 0x25DF
	ld a,(02600h)		;26ac   ; el bucle de lineas, cambiado
	add a,a			;26af   ; x 2: el bucle de lineas, cambiado
	ld bc,(025dbh)		;26b0
	add a,c			;26b4   ; el bucle de lineas + C
	ld (025f0h),a		;26b5   ; lo escribe dentro de la instruccion de 0x25EF
	ld b,000h		;26b8
	ld hl,(02585h)		;26ba   ; las rutinas que copian una linea de loseta
	ld (02638h),hl		;26bd   ; lo escribe dentro de la instruccion de 0x2637
	ld de,02585h		;26c0   ; las rutinas que copian una linea de loseta
	ld a,(02651h)		;26c3
	add a,a			;26c6   ; dos bytes por direccion
	ld l,a			;26c7
	ld h,b			;26c8
	add hl,de			;26c9   ; HL + las rutinas que copian una linea de
	call lee_un_puntero		;26ca   ; HL, lo que hay en HL
	ld (02660h),hl		;26cd   ; lo escribe dentro de la instruccion de 0x265F
	ld a,(02600h)		;26d0   ; el bucle de lineas, cambiado
	add a,a			;26d3   ; x 2: el bucle de lineas, cambiado
	ld l,a			;26d4   ; el bucle de lineas, a L
	ld h,b			;26d5
	add hl,de			;26d6   ; HL + DE
	push hl			;26d7   ; guarda HL mientras llama a lee_un_puntero
	call lee_un_puntero		;26d8   ; HL, lo que hay en HL
	ld (linea_siguiente_de_losetas+2),hl		;26db   ; lo escribe dentro de la instruccion de 0x25FB
	pop hl			;26de   ; HL otra vez, como en 0x26D7
	ld a,(025dbh)		;26df
	rrca			;26e2   ; A: gira a la derecha
	rrca			;26e3   ; A: gira a la derecha
	rrca			;26e4   ; A: gira a la derecha
	ld c,a			;26e5
	add hl,bc			;26e6   ; HL + BC
	call lee_un_puntero		;26e7   ; HL, lo que hay en HL
	push hl			;26ea   ; HL pasa a IY
	pop iy		;26eb   ; y ya esta en IY
	ld l,c			;26ed
	ld h,b			;26ee
	add hl,de			;26ef   ; HL + DE
	call lee_un_puntero		;26f0   ; HL, lo que hay en HL
	ld (02649h),hl		;26f3   ; lo escribe dentro de la instruccion de 0x2647
	ld a,(02651h)		;26f6
	add a,a			;26f9   ; dos bytes por direccion
	ld l,a			;26fa
	ld h,b			;26fb
	add hl,bc			;26fc   ; HL + BC
	add hl,de			;26fd   ; HL + DE
	call lee_un_puntero		;26fe   ; HL, lo que hay en HL
	ld (0265dh),hl		;2701   ; lo escribe dentro de la instruccion de 0x265B
	ld a,(025e0h)		;2704
	and 001h		;2707   ; A: solo los bits de 1
	rrca			;2709   ; A: gira a la derecha
	rrca			;270a   ; A: gira a la derecha
	rrca			;270b   ; A: gira a la derecha
	ld c,a			;270c
	ld l,c			;270d
	ld h,b			;270e
	add hl,de			;270f   ; HL + DE
	call lee_un_puntero		;2710   ; HL, lo que hay en HL
	ld (0263eh),hl		;2713   ; lo escribe dentro de la instruccion de 0x263D
	ld a,(02651h)		;2716
	add a,a			;2719   ; dos bytes por direccion
	ld l,a			;271a
	ld h,b			;271b
	add hl,bc			;271c   ; HL + BC
	add hl,de			;271d   ; HL + DE
	call lee_un_puntero		;271e   ; HL, lo que hay en HL
	ld (02666h),hl		;2721   ; lo escribe dentro de la instruccion de 0x2665
	ld a,(02600h)		;2724   ; el bucle de lineas, cambiado
	add a,a			;2727   ; x 2: el bucle de lineas, cambiado
	ld l,a			;2728   ; el bucle de lineas, a L
	ld h,b			;2729
	add hl,bc			;272a   ; HL + BC
	add hl,de			;272b   ; HL + DE
	call lee_un_puntero		;272c   ; HL, lo que hay en HL
	ld (02618h),hl		;272f   ; lo escribe dentro de la instruccion de 0x2616
	ret			;2732   ; fin de prepara_la_pintura
lee_un_puntero:		; HL, lo que hay en HL
	ld a,(hl)			;2733   ; lee el byte que toca
	inc hl			;2734   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;2735
	ld l,a			;2736
	ret			;2737   ; fin de lee_un_puntero
lee_un_puntero_1:
	pop de			;2738   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2739
	add a,b			;273a
	ld e,a			;273b
	jr nc,lee_un_puntero_2		;273c   ; no: adelante, a 0x273F
	inc d			;273e
lee_un_puntero_2:
	ldi		;273f   ; copia un byte
	ldi		;2741   ; copia un byte
lee_un_puntero_3:
	pop de			;2743   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2744
	add a,b			;2745
	ld e,a			;2746
	jr nc,lee_un_puntero_4		;2747   ; no: adelante, a 0x274A
	inc d			;2749
lee_un_puntero_4:
	ldi		;274a   ; copia un byte
	ldi		;274c   ; copia un byte
lee_un_puntero_5:
	pop de			;274e   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;274f
	add a,b			;2750
	ld e,a			;2751
	jr nc,lee_un_puntero_6		;2752   ; no: adelante, a 0x2755
	inc d			;2754
lee_un_puntero_6:
	ldi		;2755   ; copia un byte
	ldi		;2757   ; copia un byte
lee_un_puntero_7:
	pop de			;2759   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;275a
	add a,b			;275b
	ld e,a			;275c
	jr nc,lee_un_puntero_8		;275d   ; no: adelante, a 0x2760
	inc d			;275f
lee_un_puntero_8:
	ldi		;2760   ; copia un byte
	ldi		;2762   ; copia un byte
lee_un_puntero_9:
	pop de			;2764   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2765
	add a,b			;2766
	ld e,a			;2767
	jr nc,lee_un_puntero_10		;2768   ; no: adelante, a 0x276B
	inc d			;276a
lee_un_puntero_10:
	ldi		;276b   ; copia un byte
	ldi		;276d   ; copia un byte
lee_un_puntero_11:
	pop de			;276f   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2770
	add a,b			;2771
	ld e,a			;2772
	jr nc,lee_un_puntero_12		;2773   ; no: adelante, a 0x2776
	inc d			;2775
lee_un_puntero_12:
	ldi		;2776   ; copia un byte
	ldi		;2778   ; copia un byte
lee_un_puntero_13:
	pop de			;277a   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;277b
	add a,b			;277c
	ld e,a			;277d
	jr nc,lee_un_puntero_14		;277e   ; no: adelante, a 0x2781
	inc d			;2780
lee_un_puntero_14:
	ldi		;2781   ; copia un byte
	ldi		;2783   ; copia un byte
lee_un_puntero_15:
	pop de			;2785   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2786
	add a,b			;2787
	ld e,a			;2788
	jr nc,lee_un_puntero_16		;2789   ; no: adelante, a 0x278C
	inc d			;278b
lee_un_puntero_16:
	ldi		;278c   ; copia un byte
	ldi		;278e   ; copia un byte
lee_un_puntero_17:
	pop de			;2790   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2791
	add a,b			;2792
	ld e,a			;2793
	jr nc,lee_un_puntero_18		;2794   ; no: adelante, a 0x2797
	inc d			;2796
lee_un_puntero_18:
	ldi		;2797   ; copia un byte
	ldi		;2799   ; copia un byte
lee_un_puntero_19:
	pop de			;279b   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;279c
	add a,b			;279d
	ld e,a			;279e
	jr nc,lee_un_puntero_20		;279f   ; no: adelante, a 0x27A2
	inc d			;27a1
lee_un_puntero_20:
	ldi		;27a2   ; copia un byte
	ldi		;27a4   ; copia un byte
lee_un_puntero_21:
	pop de			;27a6   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27a7
	add a,b			;27a8
	ld e,a			;27a9
	jr nc,lee_un_puntero_22		;27aa   ; no: adelante, a 0x27AD
	inc d			;27ac
lee_un_puntero_22:
	ldi		;27ad   ; copia un byte
	ldi		;27af   ; copia un byte
lee_un_puntero_23:
	pop de			;27b1   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27b2
	add a,b			;27b3
	ld e,a			;27b4
	jr nc,lee_un_puntero_24		;27b5   ; no: adelante, a 0x27B8
	inc d			;27b7
lee_un_puntero_24:
	ldi		;27b8   ; copia un byte
	ldi		;27ba   ; copia un byte
lee_un_puntero_25:
	pop de			;27bc   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27bd
	add a,b			;27be
	ld e,a			;27bf
	jr nc,lee_un_puntero_26		;27c0   ; no: adelante, a 0x27C3
	inc d			;27c2
lee_un_puntero_26:
	ldi		;27c3   ; copia un byte
	ldi		;27c5   ; copia un byte
lee_un_puntero_27:
	pop de			;27c7   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27c8
	add a,b			;27c9
	ld e,a			;27ca
	jr nc,lee_un_puntero_28		;27cb   ; no: adelante, a 0x27CE
	inc d			;27cd
lee_un_puntero_28:
	ldi		;27ce   ; copia un byte
	ldi		;27d0   ; copia un byte
lee_un_puntero_29:
	pop de			;27d2   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27d3
	add a,b			;27d4
	ld e,a			;27d5
	jr nc,lee_un_puntero_30		;27d6   ; no: adelante, a 0x27D9
	inc d			;27d8
lee_un_puntero_30:
	ldi		;27d9   ; copia un byte
	ldi		;27db   ; copia un byte
lee_un_puntero_31:
	pop de			;27dd   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27de
	add a,b			;27df
	ld e,a			;27e0
	jr nc,lee_un_puntero_32		;27e1   ; no: adelante, a 0x27E4
	inc d			;27e3
lee_un_puntero_32:
	ldi		;27e4   ; copia un byte
	ldi		;27e6   ; copia un byte
	jp linea_siguiente_de_losetas		;27e8   ; la de debajo
lee_un_puntero_33:
	pop de			;27eb   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27ec
	add a,b			;27ed
	ld e,a			;27ee
	jr nc,lee_un_puntero_34		;27ef   ; no: adelante, a 0x27F2
	inc d			;27f1
lee_un_puntero_34:
	ldi		;27f2   ; copia un byte
	inc hl			;27f4   ; HL al byte siguiente, para la proxima
lee_un_puntero_35:
	pop de			;27f5   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;27f6
	add a,b			;27f7
	ld e,a			;27f8
	jr nc,lee_un_puntero_36		;27f9   ; no: adelante, a 0x27FC
	inc d			;27fb
lee_un_puntero_36:
	ldi		;27fc   ; copia un byte
	inc hl			;27fe   ; HL al byte siguiente, para la proxima
lee_un_puntero_37:
	pop de			;27ff   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2800
	add a,b			;2801
	ld e,a			;2802
	jr nc,lee_un_puntero_38		;2803   ; no: adelante, a 0x2806
	inc d			;2805
lee_un_puntero_38:
	ldi		;2806   ; copia un byte
	inc hl			;2808   ; HL al byte siguiente, para la proxima
lee_un_puntero_39:
	pop de			;2809   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;280a
	add a,b			;280b
	ld e,a			;280c
	jr nc,lee_un_puntero_40		;280d   ; no: adelante, a 0x2810
	inc d			;280f
lee_un_puntero_40:
	ldi		;2810   ; copia un byte
	inc hl			;2812   ; HL al byte siguiente, para la proxima
lee_un_puntero_41:
	pop de			;2813   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2814
	add a,b			;2815
	ld e,a			;2816
	jr nc,lee_un_puntero_42		;2817   ; no: adelante, a 0x281A
	inc d			;2819
lee_un_puntero_42:
	ldi		;281a   ; copia un byte
	inc hl			;281c   ; HL al byte siguiente, para la proxima
lee_un_puntero_43:
	pop de			;281d   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;281e
	add a,b			;281f
	ld e,a			;2820
	jr nc,lee_un_puntero_44		;2821   ; no: adelante, a 0x2824
	inc d			;2823
lee_un_puntero_44:
	ldi		;2824   ; copia un byte
	inc hl			;2826   ; HL al byte siguiente, para la proxima
lee_un_puntero_45:
	pop de			;2827   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2828
	add a,b			;2829
	ld e,a			;282a
	jr nc,lee_un_puntero_46		;282b   ; no: adelante, a 0x282E
	inc d			;282d
lee_un_puntero_46:
	ldi		;282e   ; copia un byte
	inc hl			;2830   ; HL al byte siguiente, para la proxima
lee_un_puntero_47:
	pop de			;2831   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2832
	add a,b			;2833
	ld e,a			;2834
	jr nc,lee_un_puntero_48		;2835   ; no: adelante, a 0x2838
	inc d			;2837
lee_un_puntero_48:
	ldi		;2838   ; copia un byte
	inc hl			;283a   ; HL al byte siguiente, para la proxima
lee_un_puntero_49:
	pop de			;283b   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;283c
	add a,b			;283d
	ld e,a			;283e
	jr nc,lee_un_puntero_50		;283f   ; no: adelante, a 0x2842
	inc d			;2841
lee_un_puntero_50:
	ldi		;2842   ; copia un byte
	inc hl			;2844   ; HL al byte siguiente, para la proxima
lee_un_puntero_51:
	pop de			;2845   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2846
	add a,b			;2847
	ld e,a			;2848
	jr nc,lee_un_puntero_52		;2849   ; no: adelante, a 0x284C
	inc d			;284b
lee_un_puntero_52:
	ldi		;284c   ; copia un byte
	inc hl			;284e   ; HL al byte siguiente, para la proxima
lee_un_puntero_53:
	pop de			;284f   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2850
	add a,b			;2851
	ld e,a			;2852
	jr nc,lee_un_puntero_54		;2853   ; no: adelante, a 0x2856
	inc d			;2855
lee_un_puntero_54:
	ldi		;2856   ; copia un byte
	inc hl			;2858   ; HL al byte siguiente, para la proxima
lee_un_puntero_55:
	pop de			;2859   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;285a
	add a,b			;285b
	ld e,a			;285c
	jr nc,lee_un_puntero_56		;285d   ; no: adelante, a 0x2860
	inc d			;285f
lee_un_puntero_56:
	ldi		;2860   ; copia un byte
	inc hl			;2862   ; HL al byte siguiente, para la proxima
lee_un_puntero_57:
	pop de			;2863   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2864
	add a,b			;2865
	ld e,a			;2866
	jr nc,lee_un_puntero_58		;2867   ; no: adelante, a 0x286A
	inc d			;2869
lee_un_puntero_58:
	ldi		;286a   ; copia un byte
	inc hl			;286c   ; HL al byte siguiente, para la proxima
lee_un_puntero_59:
	pop de			;286d   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;286e
	add a,b			;286f
	ld e,a			;2870
	jr nc,lee_un_puntero_60		;2871   ; no: adelante, a 0x2874
	inc d			;2873
lee_un_puntero_60:
	ldi		;2874   ; copia un byte
	inc hl			;2876   ; HL al byte siguiente, para la proxima
lee_un_puntero_61:
	pop de			;2877   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2878
	add a,b			;2879
	ld e,a			;287a
	jr nc,lee_un_puntero_62		;287b   ; no: adelante, a 0x287E
	inc d			;287d
lee_un_puntero_62:
	ldi		;287e   ; copia un byte
	inc hl			;2880   ; HL al byte siguiente, para la proxima
lee_un_puntero_63:
	pop de			;2881   ; saca DE, que se guardo antes de llegar aqui
	ld a,e			;2882
	add a,b			;2883
	ld e,a			;2884
	jr nc,lee_un_puntero_64		;2885   ; no: adelante, a 0x2888
	inc d			;2887
lee_un_puntero_64:
	ldi		;2888   ; copia un byte
	jp linea_siguiente_de_losetas		;288a   ; la de debajo

; ----------------------------------------------------------------------
; DATOS suelto_288D: Lo que cambia la rutina a la que nadie llama
;   0x288d..0x288f  (2 bytes)
DATA_suelto_288D:
	defb 000h,080h	; 288d

; ----------------------------------------------------------------------
; DATOS filas_del_cuadro: Donde empieza cada una de las 176
;   0x288f..0x29ef  (352 bytes)
DATA_filas_del_cuadro:
	defb 000h,095h,01ah,095h,034h,095h,04eh,095h,068h,095h,082h,095h,09ch,095h,0b6h,095h	; 288f  ....4.N.h.......
	defb 0d0h,095h,0eah,095h,004h,096h,01eh,096h,038h,096h,052h,096h,06ch,096h,086h,096h	; 289f  ........8.R.l...
	defb 0a0h,096h,0bah,096h,0d4h,096h,0eeh,096h,008h,097h,022h,097h,03ch,097h,056h,097h	; 28af  ..........".<.V.
	defb 070h,097h,08ah,097h,0a4h,097h,0beh,097h,0d8h,097h,0f2h,097h,00ch,098h,026h,098h	; 28bf  p.............&.
	defb 040h,098h,05ah,098h,074h,098h,08eh,098h,0a8h,098h,0c2h,098h,0dch,098h,0f6h,098h	; 28cf  @.Z.t...........
	defb 010h,099h,02ah,099h,044h,099h,05eh,099h,078h,099h,092h,099h,0ach,099h,0c6h,099h	; 28df  ..*.D.^.x.......
	defb 0e0h,099h,0fah,099h,014h,09ah,02eh,09ah,048h,09ah,062h,09ah,07ch,09ah,096h,09ah	; 28ef  ........H.b.|...
	defb 0b0h,09ah,0cah,09ah,0e4h,09ah,0feh,09ah,018h,09bh,032h,09bh,04ch,09bh,066h,09bh	; 28ff  ..........2.L.f.
	defb 080h,09bh,09ah,09bh,0b4h,09bh,0ceh,09bh,0e8h,09bh,002h,09ch,01ch,09ch,036h,09ch	; 290f  ..............6.
	defb 050h,09ch,06ah,09ch,084h,09ch,09eh,09ch,0b8h,09ch,0d2h,09ch,0ech,09ch,006h,09dh	; 291f  P.j.............
	defb 020h,09dh,03ah,09dh,054h,09dh,06eh,09dh,088h,09dh,0a2h,09dh,0bch,09dh,0d6h,09dh	; 292f   .:.T.n.........
	defb 0f0h,09dh,00ah,09eh,024h,09eh,03eh,09eh,058h,09eh,072h,09eh,08ch,09eh,0a6h,09eh	; 293f  ....$.>.X.r.....
	defb 0c0h,09eh,0dah,09eh,0f4h,09eh,00eh,09fh,028h,09fh,042h,09fh,05ch,09fh,076h,09fh	; 294f  ........(.B.\.v.
	defb 090h,09fh,0aah,09fh,0c4h,09fh,0deh,09fh,0f8h,09fh,012h,0a0h,02ch,0a0h,046h,0a0h	; 295f  ............,.F.
	defb 060h,0a0h,07ah,0a0h,094h,0a0h,0aeh,0a0h,0c8h,0a0h,0e2h,0a0h,0fch,0a0h,016h,0a1h	; 296f  `.z.............
	defb 030h,0a1h,04ah,0a1h,064h,0a1h,07eh,0a1h,098h,0a1h,0b2h,0a1h,0cch,0a1h,0e6h,0a1h	; 297f  0.J.d.~.........
	defb 000h,0a2h,01ah,0a2h,034h,0a2h,04eh,0a2h,068h,0a2h,082h,0a2h,09ch,0a2h,0b6h,0a2h	; 298f  ....4.N.h.......
	defb 0d0h,0a2h,0eah,0a2h,004h,0a3h,01eh,0a3h,038h,0a3h,052h,0a3h,06ch,0a3h,086h,0a3h	; 299f  ........8.R.l...
	defb 0a0h,0a3h,0bah,0a3h,0d4h,0a3h,0eeh,0a3h,008h,0a4h,022h,0a4h,03ch,0a4h,056h,0a4h	; 29af  ..........".<.V.
	defb 070h,0a4h,08ah,0a4h,0a4h,0a4h,0beh,0a4h,0d8h,0a4h,0f2h,0a4h,00ch,0a5h,026h,0a5h	; 29bf  p.............&.
	defb 040h,0a5h,05ah,0a5h,074h,0a5h,08eh,0a5h,0a8h,0a5h,0c2h,0a5h,0dch,0a5h,0f6h,0a5h	; 29cf  @.Z.t...........
	defb 010h,0a6h,02ah,0a6h,044h,0a6h,05eh,0a6h,078h,0a6h,092h,0a6h,0ach,0a6h,0c6h,0a6h	; 29df  ..*.D.^.x.......

; ======================================================================
; CODIGO 0x29ef..0x2a57  (104 bytes)
; ======================================================================


cuadro_a_la_pantalla:		; Lo que cabe en la ventana, a la VRAM
	di			;29ef   ; sin interrupciones mientras: X de la ventana en la pantalla
	ld bc,(02054h)		;29f0   ; X de la ventana en la pantalla
	ld a,(02056h)		;29f4   ; Y de la ventana en la pantalla
	ld b,a			;29f7   ; Y de la ventana en la pantalla, a B
	call dir_vram		;29f8   ; DE, la direccion de los puntos en B y C
	ld hl,09500h		;29fb   ; el cuadro que se prepara
	ld bc,(0205ah)		;29fe   ; el alto de la ventana
	srl b		;2a02   ; el alto de la ventana, byte alto: entre 2
	rr c		;2a04   ; el alto de la ventana, byte bajo: a la derecha, con el acarreo
	srl b		;2a06   ; el alto de la ventana, byte alto: entre 2
	rr c		;2a08   ; el alto de la ventana, byte bajo: a la derecha, con el acarreo
	srl b		;2a0a   ; el alto de la ventana, byte alto: entre 2
	rr c		;2a0c   ; el alto de la ventana, byte bajo: a la derecha, con el acarreo
	ld b,c			;2a0e   ; el alto de la ventana, byte bajo, a B
cuadro_a_la_pantalla_1:
	push bc			;2a0f   ; guarda BC: hace falta para otra cosa (al VDP)
	push hl			;2a10   ; guarda HL, que saldra en BC
	ld a,e			;2a11   ; la direccion de la VRAM, byte bajo
	out (099h),a		;2a12   ; al VDP
	ld a,d			;2a14   ; la direccion de la VRAM, byte alto
	and 03fh		;2a15   ; solo 14 bits de direccion
	or 040h		;2a17   ; bit 6: es para escribir
	out (099h),a		;2a19   ; al VDP
	ld bc,(02a5bh)		;2a1b   ; los caracteres de una fila del cuadro
	ld b,000h		;2a1f   ; B a cero: solo cuenta C
	ld a,c			;2a21
cuadro_a_la_pantalla_2:
	ex af,af'			;2a22   ; guarda A en el otro juego: a la VRAM
	push hl			;2a23   ; guarda HL: hace falta para otra cosa (a la VRAM)
	ld a,(hl)			;2a24   ; lee el cuadro que se prepara
	out (098h),a		;2a25   ; a la VRAM
	add hl,bc			;2a27   ; el cuadro que se prepara + BC
	ld a,(hl)			;2a28   ; lee el cuadro que se prepara
	out (098h),a		;2a29   ; a la VRAM
	add hl,bc			;2a2b   ; el cuadro que se prepara + BC
	ld a,(hl)			;2a2c   ; lee el cuadro que se prepara
	out (098h),a		;2a2d   ; a la VRAM
	add hl,bc			;2a2f   ; el cuadro que se prepara + BC
	ld a,(hl)			;2a30   ; lee el cuadro que se prepara
	out (098h),a		;2a31   ; a la VRAM
	add hl,bc			;2a33   ; el cuadro que se prepara + BC
	ld a,(hl)			;2a34   ; lee el cuadro que se prepara
	out (098h),a		;2a35   ; a la VRAM
	add hl,bc			;2a37   ; el cuadro que se prepara + BC
	ld a,(hl)			;2a38   ; lee el cuadro que se prepara
	out (098h),a		;2a39   ; a la VRAM
	add hl,bc			;2a3b   ; el cuadro que se prepara + BC
	ld a,(hl)			;2a3c   ; lee el cuadro que se prepara
	out (098h),a		;2a3d   ; a la VRAM
	add hl,bc			;2a3f   ; el cuadro que se prepara + BC
	ld a,(hl)			;2a40   ; lee el byte que toca: a la VRAM
	out (098h),a		;2a41   ; a la VRAM
	pop hl			;2a43   ; HL otra vez, como en 0x2A23
	inc hl			;2a44   ; HL al byte siguiente, para la proxima
	ex af,af'			;2a45   ; recupera el A guardado
	dec a			;2a46
	jr nz,cuadro_a_la_pantalla_2		;2a47   ; no: atras, a 0x2A22: a la VRAM
	pop bc			;2a49   ; BC, con lo que habia en HL
	ld hl,(02a5bh)		;2a4a   ; los caracteres de una fila del cuadro
	add hl,hl			;2a4d   ; x 8: los caracteres de una fila del cuadro
	add hl,hl			;2a4e   ; x 8: los caracteres de una fila del cuadro
	add hl,hl			;2a4f   ; x 8: los caracteres de una fila del cuadro
	add hl,bc			;2a50   ; los caracteres de una fila del cuadro + BC
	inc d			;2a51
	pop bc			;2a52   ; BC otra vez, como en 0x2A0F
	djnz cuadro_a_la_pantalla_1		;2a53   ; repite desde 0x2A0F, B vueltas: al VDP
	ei			;2a55   ; vuelven las interrupciones, y con ellas la musica
	ret			;2a56   ; fin de cuadro_a_la_pantalla

; ----------------------------------------------------------------------
; DATOS suelto_2A57: Un ret al que no se llega, y tres bytes sin usar
;   0x2a57..0x2a5b  (4 bytes)
DATA_suelto_2A57:
	defb 0c9h,001h,080h,000h	; 2a57

; ----------------------------------------------------------------------
; DATOS medidas_del_cuadro: Caracteres por fila, media columna y color
;   0x2a5b..0x2a5f  (4 bytes)
DATA_medidas_del_cuadro:
	defb 0ffh,0ffh,0ffh,0a0h	; 2a5b

; ----------------------------------------------------------------------
; DATOS colores_del_cuadro: Uno por caracter: 26 por 22
;   0x2a5f..0x2c9b  (572 bytes)
DATA_colores_del_cuadro:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a5f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a6f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a7f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a8f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2a9f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2aaf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2abf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2acf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2adf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2aef  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2aff  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b0f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b1f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b2f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b3f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b4f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b5f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b6f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b7f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b8f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2b9f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2baf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bbf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bcf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bdf  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bef  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2bff  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c0f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c1f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c2f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c3f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c4f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c5f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c6f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c7f  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 2c8f  ............

; ======================================================================
; CODIGO 0x2c9b..0x2d43  (168 bytes)
; ======================================================================


losetas_a_la_vista:		; Los dibujos de los caracteres que se ven
	call donde_empieza_el_mapa		;2c9b   ; la casilla de la esquina
	exx			;2c9e   ; cambia al otro juego de registros: donde estan las losetas
	ld de,(0204ah)		;2c9f   ; donde estan las losetas
	ld bc,(0204ch)		;2ca3   ; donde estan los dibujos de los caracteres
	exx			;2ca7   ; vuelve a los de antes: los caracteres que se ven
	ld iy,090e0h		;2ca8   ; los caracteres que se ven
	ld c,00ch		;2cac
losetas_a_la_vista_1:
	push ix		;2cae   ; guarda IX: el bucle lo gasta
	ld a,(090dch)		;2cb0   ; X de la ventana, para contar caracteres
	ld (090ddh),a		;2cb3   ; guarda si toca el caracter de la derecha
	ld b,00eh		;2cb6   ; 14 vueltas
losetas_a_la_vista_2:
	exx			;2cb8   ; cambia al otro juego de registros: la loseta
	ld l,(ix+000h)		;2cb9   ; la loseta
	ld h,000h		;2cbc   ; H a cero, para multiplicar solo L
	add hl,hl			;2cbe   ; x 4: la loseta
	add hl,hl			;2cbf   ; x 4: la loseta
	add hl,de			;2cc0   ; HL + donde estan las losetas
	ld a,(090deh)		;2cc1   ; si toca el caracter de abajo
	and 010h		;2cc4   ; si toca el caracter de abajo: solo los bits de 0x10
	jr z,losetas_a_la_vista_3		;2cc6   ; si: adelante, a 0x2CCA: si toca el caracter de la derecha
	inc hl			;2cc8   ; HL al byte siguiente, para la proxima
	inc hl			;2cc9   ; HL al byte siguiente, para la proxima
losetas_a_la_vista_3:
	ld a,(090ddh)		;2cca   ; si toca el caracter de la derecha
	and 010h		;2ccd   ; si toca el caracter de la derecha: solo los bits de 0x10
	jr z,losetas_a_la_vista_4		;2ccf   ; si: adelante, a 0x2CD4
	inc hl			;2cd1   ; HL al byte siguiente, que es el que toca
	inc ix		;2cd2   ; IX al byte siguiente
losetas_a_la_vista_4:
	ld h,(hl)			;2cd4   ; H, de donde estan las losetas
	ld l,000h		;2cd5
	srl h		;2cd7   ; donde estan las losetas: entre 2
	rr l		;2cd9   ; L: a la derecha, con el acarreo
	srl h		;2cdb   ; donde estan las losetas: entre 2
	rr l		;2cdd   ; L: a la derecha, con el acarreo
	srl h		;2cdf   ; donde estan las losetas: entre 2
	rr l		;2ce1   ; L: a la derecha, con el acarreo
	add hl,bc			;2ce3   ; HL + BC
	ld (iy+000h),l		;2ce4   ; guarda un caracter
	ld (iy+001h),h		;2ce7   ; guarda el caracter, byte alto
	inc iy		;2cea   ; IY al byte siguiente
	inc iy		;2cec   ; IY al byte siguiente
	exx			;2cee   ; vuelve a los de antes: si toca el caracter de la derecha
	ld a,(090ddh)		;2cef   ; si toca el caracter de la derecha
	xor 010h		;2cf2   ; si toca el caracter de la derecha, con los bits de 0x10 del reves
	ld (090ddh),a		;2cf4   ; guarda si toca el caracter de la derecha
	djnz losetas_a_la_vista_2		;2cf7   ; repite desde 0x2CB8, 14 vueltas: la loseta
	pop ix		;2cf9   ; IX otra vez: si toca el caracter de abajo
	ld a,(090deh)		;2cfb   ; si toca el caracter de abajo
	xor 010h		;2cfe   ; si toca el caracter de abajo, con los bits de 0x10 del reves
	ld (090deh),a		;2d00   ; guarda si toca el caracter de abajo
	jr nz,losetas_a_la_vista_5		;2d03   ; no: adelante, a 0x2D0B
	ld de,(02038h)		;2d05   ; lo que ocupa una fila del mapa
	add ix,de		;2d09   ; IX + DE
losetas_a_la_vista_5:
	dec c			;2d0b
	jr nz,losetas_a_la_vista_1		;2d0c   ; no: atras, a 0x2CAE: X de la ventana, para contar caracteres
	ret			;2d0e   ; fin de losetas_a_la_vista
donde_empieza_el_mapa:		; La casilla de la esquina
	ld hl,(090dah)		;2d0f   ; Y de la esquina de la ventana
	ld a,l			;2d12   ; Y de la esquina de la ventana, byte bajo, a A
	and 010h		;2d13   ; Y de la esquina de la ventana, byte bajo: solo los bits de 0x10
	ld (090deh),a		;2d15   ; guarda si toca el caracter de abajo
	call entre_32		;2d18   ; HL, en E
	ld a,(02038h)		;2d1b   ; lo que ocupa una fila del mapa
	call multiplica		;2d1e   ; HL = A x DE
	push hl			;2d21   ; guarda HL, que saldra en IX
	ld hl,(090d8h)		;2d22   ; X de la esquina de la ventana
	ld (090dch),hl		;2d25   ; guarda X de la ventana, para contar caracteres
	call entre_32		;2d28   ; HL, en E
	pop ix		;2d2b   ; IX, con lo que habia en HL
	add ix,de		;2d2d   ; IX + DE
	ld de,(02048h)		;2d2f   ; donde esta el mapa del hoyo
	add ix,de		;2d33   ; IX + DE
	ret			;2d35   ; fin de donde_empieza_el_mapa
entre_32:		; HL, en E
	ld d,000h		;2d36
	add hl,hl			;2d38   ; HL x 2, y ya esta
	rl d		;2d39   ; D: a la izquierda, con el acarreo
	add hl,hl			;2d3b   ; HL x 2, y ya esta
	rl d		;2d3c   ; D: a la izquierda, con el acarreo
	add hl,hl			;2d3e   ; HL x 2, y ya esta
	rl d		;2d3f   ; D: a la izquierda, con el acarreo
	ld e,h			;2d41
	ret			;2d42   ; fin de entre_32

; ----------------------------------------------------------------------
; DATOS caracteres: 167 dibujos de 16 por 16 puntos
;   0x2d43..0x4223  (5344 bytes)
DATA_caracteres:
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 2d43  ..UU..UU..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 2d53  ..UU..UU..UU..UU
	defb 000h,000h,000h,000h,002h,080h,015h,050h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 2d63  .......P..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0eah,055h,055h,0eah,0aah,055h,055h,0aah,0aah,055h,055h	; 2d73  ..UU..UU..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,08ah,0aah,001h,055h,000h,02ah,000h,005h	; 2d83  ..UU..UU...U.*..
	defb 0fch,002h,0ffh,080h,0cfh,0e0h,0ffh,0f8h,0feh,03ch,0ffh,0deh,03bh,0ffh,0ffh,0ffh	; 2d93  .........<..;...
	defb 0aah,0aah,055h,055h,000h,0a8h,001h,004h,000h,000h,000h,000h,000h,000h,0ffh,000h	; 2da3  ..UU............
	defb 09ch,00dh,0f8h,03fh,0f1h,0ffh,0efh,0f7h,0ffh,0ffh,0f0h,0ffh,0ffh,07fh,0ffh,0fbh	; 2db3  ...?............
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,082h,055h,000h,0a2h,000h,041h,000h	; 2dc3  ..UU..UU..U...A.
	defb 000h,03dh,000h,07fh,00eh,03fh,03fh,08fh,07fh,0ffh,0ffh,0ffh,07fh,0c7h,0ffh,0bfh	; 2dd3  .=...??.........
	defb 0aah,0a8h,055h,054h,088h,0a8h,004h,000h,000h,000h,000h,000h,000h,000h,00fh,087h	; 2de3  ..UT............
	defb 0feh,0cdh,0cfh,0ffh,0ffh,0ffh,0f0h,0ech,0ffh,01fh,03fh,0ffh,0ffh,0ffh,0c3h,0f3h	; 2df3  ..........?.....
	defb 000h,000h,000h,000h,000h,000h,001h,014h,00ah,0aah,005h,055h,02ah,0aah,015h,055h	; 2e03  ...........U*..U
	defb 02ah,0aah,055h,055h,0abh,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 2e13  *.UU..UU..UU..UU
	defb 000h,000h,000h,000h,000h,000h,040h,000h,080h,000h,050h,000h,0aah,080h,055h,040h	; 2e23  ......@...P...U@
	defb 0aah,080h,055h,050h,0aah,0a8h,055h,051h,08ah,0aah,005h,055h,08ah,0aah,055h,055h	; 2e33  ..UP..UQ...U..UU
	defb 000h,0aah,001h,055h,000h,0aah,005h,055h,022h,0aah,015h,055h,02ah,0aah,055h,055h	; 2e43  ...U...U"..U*.UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,051h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 2e53  ..UU..UQ..UU..UU
	defb 0aah,080h,055h,040h,0aah,080h,055h,040h,0a2h,0a8h,055h,054h,0aah,0a8h,055h,055h	; 2e63  ..U@..U@..UT..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 2e73  ..UU..UU..UU..UU
	defb 0aah,0a0h,055h,040h,0aah,0a0h,055h,050h,0aah,0a0h,055h,050h,0aah,0a0h,055h,050h	; 2e83  ..U@..UP..UP..UP
	defb 0aah,0a8h,055h,050h,0aah,0a0h,055h,050h,0aah,0a0h,055h,050h,0aah,0a0h,055h,040h	; 2e93  ..UP..UP..UP..U@
	defb 002h,0aah,001h,055h,002h,0aah,005h,055h,00ah,0aah,015h,055h,00ah,0aah,015h,055h	; 2ea3  ...U...U...U...U
	defb 00ah,0aah,005h,055h,002h,0aah,005h,055h,00ah,0aah,001h,055h,002h,0aah,001h,055h	; 2eb3  ...U...U...U...U
	defb 000h,0aah,001h,055h,00ah,0aah,015h,055h,02ah,0aah,015h,051h,02ah,0aah,055h,051h	; 2ec3  ...U...U*..Q*.UQ
	defb 02ah,0aah,055h,055h,0aah,0aah,055h,055h,0a2h,0aah,041h,055h,0a2h,0aah,055h,055h	; 2ed3  *.UU..UU..AU..UU
	defb 0a8h,000h,055h,000h,0aah,000h,055h,000h,0aah,0a0h,055h,040h,0aah,0a0h,051h,050h	; 2ee3  ..U...U...U@..QP
	defb 0a0h,0a8h,051h,050h,0aah,0a8h,055h,054h,0aah,0a8h,055h,054h,0aah,0aah,055h,054h	; 2ef3  ..QP..UT..UT..UT
	defb 0a2h,0aah,041h,055h,0a2h,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,051h	; 2f03  ..AU..UU..UU..UQ
	defb 0aah,0aah,005h,055h,000h,0aah,000h,055h,000h,0aah,000h,055h,000h,02ah,000h,055h	; 2f13  ...U...U...U.*.U
	defb 0aah,0aah,055h,055h,0aah,0aah,05dh,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 2f23  ..UU..]U..UU..UU
	defb 0aah,0aah,055h,051h,0aah,0a0h,055h,000h,0aah,080h,055h,000h,0aah,000h,055h,000h	; 2f33  ..UQ..U...U...U.
	defb 0aah,0a2h,0fdh,05dh,07fh,0beh,03fh,0feh,01fh,0feh,003h,0fch,080h,030h,040h,001h	; 2f43  ...]..?......0@.
	defb 083h,012h,007h,0e5h,00fh,0cah,004h,015h,08eh,02ah,044h,055h,0a0h,0aah,055h,055h	; 2f53  .........*DU..UU
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f63  ................
	defb 000h,000h,000h,000h,040h,000h,020h,040h,020h,080h,030h,0a0h,032h,094h,0fch,0fch	; 2f73  ....@. @ .0.2...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2f83  ................
	defb 000h,080h,001h,004h,001h,008h,022h,008h,042h,004h,042h,004h,0c3h,00ch,0efh,0beh	; 2f93  ......".B.B.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,005h,000h,02ah,000h,055h	; 2fa3  .............*.U
	defb 002h,0aah,005h,051h,00ah,0a4h,011h,042h,004h,012h,013h,013h,0c0h,08fh,0f0h,0ffh	; 2fb3  ...Q...B........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,028h,000h,05fh,000h,0bfh,0c0h,07fh,0e0h	; 2fc3  ........(._.....
	defb 0bfh,0f0h,07fh,0f8h,0b8h,08ch,062h,02ch,0cch,040h,018h,086h,030h,0ach,0fdh,0f9h	; 2fd3  ......b,.@..0...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2fe3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 2ff3  ................
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,082h,055h,000h,0a0h,000h,040h,000h	; 3003  ..UU..UU..U...@.
	defb 080h,03dh,001h,0ffh,007h,0f1h,01fh,0efh,03fh,07fh,07fh,0ffh,0efh,0f3h,0ffh,03fh	; 3013  .=......?......?
	defb 0aah,0aah,055h,055h,08ah,0aah,011h,055h,000h,00ah,000h,001h,000h,000h,000h,000h	; 3023  ..UU...U........
	defb 0bfh,000h,0fch,000h,0f0h,030h,0e1h,0fch,0cfh,0feh,0ffh,0cfh,0f7h,0ffh,0ffh,0f3h	; 3033  .....0..........
	defb 0aah,0a2h,055h,045h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3043  ..UE..UU..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3053  ..UU..UU..UU..UU
	defb 0a8h,0aah,051h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3063  ..QU..UU..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3073  ..UU..UU..UU..UU
	defb 0aah,08ah,07dh,051h,0ffh,0fch,07fh,0feh,03fh,0feh,003h,0fch,02ch,0f0h,01fh,00dh	; 3083  ..}Q....?...,...
	defb 08dh,0e8h,014h,0e8h,08dh,0e0h,044h,0f1h,0a1h,062h,050h,0c5h,0a8h,00ah,055h,015h	; 3093  ......D..bP...U.
	defb 0aah,0aah,050h,055h,0a0h,02ah,040h,055h,080h,02ah,040h,011h,0a0h,020h,050h,010h	; 30a3  ..PU.*@U.*@.. P.
	defb 0a0h,020h,050h,000h,0a0h,020h,040h,000h,080h,020h,040h,000h,080h,000h,040h,000h	; 30b3  . P.. @.. @...@.
	defb 0a8h,0aah,050h,055h,0a8h,02ah,054h,015h,0aah,00ah,054h,015h,0a8h,00ah,055h,015h	; 30c3  ..PU.*T...T...U.
	defb 0aah,02ah,055h,015h,02ah,08ah,055h,015h,02ah,08ah,011h,045h,020h,0aah,010h,055h	; 30d3  .*U.*.U.*..E ..U
	defb 080h,000h,040h,000h,0a0h,000h,040h,000h,0a0h,000h,041h,000h,080h,000h,041h,000h	; 30e3  ..@...@...A...A.
	defb 0a0h,000h,051h,001h,0aah,080h,055h,001h,0aah,082h,055h,045h,0aah,0aah,055h,055h	; 30f3  ..Q...U...UE..UU
	defb 020h,0aah,010h,015h,020h,00ah,000h,005h,000h,002h,000h,001h,000h,002h,000h,001h	; 3103   ... ...........
	defb 000h,080h,000h,041h,000h,080h,001h,041h,082h,0aah,045h,055h,0aah,0aah,055h,055h	; 3113  ...A...A..EU..UU
	defb 0aah,0aah,051h,055h,0aah,0aah,055h,055h,02ah,0eah,055h,055h,00ah,0aah,015h,055h	; 3123  ..QU..UU*.UU...U
	defb 00ah,0a2h,005h,041h,002h,0a2h,005h,055h,002h,0aah,000h,055h,000h,02ah,000h,055h	; 3133  ...A...U...U.*.U
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0a2h,0aah,055h,054h	; 3143  ..UU..UU..UU..UT
	defb 0aah,0aah,055h,054h,0aah,0a8h,055h,054h,0aah,0a8h,055h,050h,0aah,080h,055h,000h	; 3153  ..UT..UT..UP..U.
	defb 00ah,0aah,015h,055h,02ah,0aah,015h,055h,000h,0aah,000h,010h,000h,000h,0cfh,000h	; 3163  ...U*..U........
	defb 0ffh,0e7h,0ffh,0ffh,0f3h,0ffh,0fdh,0f3h,03fh,0ffh,0ffh,07fh,0f0h,0ffh,0ffh,0ffh	; 3173  ........?.......
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,002h,0aah,000h,054h,000h,000h,010h,000h	; 3183  ..UU..UU...T....
	defb 0a8h,0a2h,055h,045h,0aah,0aah,05dh,055h,0bah,0aah,0ddh,057h,0fah,0edh,0bfh,0ffh	; 3193  ..UE..]U...W....
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,00ah,08ah,004h,000h,000h,000h,040h,004h	; 31a3  ..UU..UU......@.
	defb 0a0h,0aah,055h,055h,0aah,0aah,055h,05fh,0eah,0fch,07dh,0efh,0ceh,03dh,0ffh,0dfh	; 31b3  ..UU..U_..}..=..
	defb 0aah,0aah,055h,055h,0aah,0aah,015h,055h,0aah,00ah,054h,005h,0a0h,002h,050h,001h	; 31c3  ..UU...U..T...P.
	defb 0a0h,002h,040h,000h,0a0h,002h,040h,000h,080h,000h,040h,000h,080h,000h,000h,000h	; 31d3  ..@...@...@.....
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,082h,0aah,001h,055h,000h,0aah,000h,045h	; 31e3  ..UU..UU...U...E
	defb 000h,082h,000h,005h,000h,082h,000h,001h,000h,082h,000h,001h,000h,000h,000h,001h	; 31f3  ................
	defb 080h,000h,000h,000h,080h,000h,040h,040h,080h,000h,040h,040h,0a0h,080h,040h,040h	; 3203  ......@@..@@..@@
	defb 0a0h,0a0h,050h,040h,0a8h,0a0h,055h,050h,0aah,0a8h,055h,055h,0aah,02ah,055h,055h	; 3213  ..P@..UP..UU.*UU
	defb 000h,000h,000h,001h,008h,000h,000h,001h,008h,002h,004h,001h,008h,002h,004h,005h	; 3223  ................
	defb 00ah,002h,015h,005h,00ah,0aah,015h,055h,0aah,0aah,055h,075h,0aah,0aah,055h,055h	; 3233  .......U..Uu..UU
	defb 004h,020h,040h,040h,0a8h,088h,055h,044h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3243  . @@..UD..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3253  ..UU..UU..UU..UU
	defb 000h,000h,000h,002h,004h,000h,040h,004h,022h,008h,001h,004h,0a2h,0aah,055h,055h	; 3263  ......@.".....UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3273  ..UU..UU..UU..UU
	defb 000h,000h,021h,001h,008h,082h,044h,055h,088h,0aah,055h,055h,0aah,0aah,055h,055h	; 3283  ..!...DU..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3293  ..UU..UU..UU..UU
	defb 0aah,08ah,055h,005h,0aah,08ah,055h,015h,08ah,0aah,001h,054h,000h,0a0h,001h,040h	; 32a3  ..U...U....T...@
	defb 000h,0a0h,000h,040h,000h,080h,000h,000h,000h,080h,000h,000h,000h,080h,000h,000h	; 32b3  ...@............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,000h,000h,000h,002h,000h,001h,000h	; 32c3  ................
	defb 002h,000h,005h,000h,002h,000h,005h,000h,00ah,080h,015h,050h,0aah,0aah,055h,055h	; 32d3  ...........P..UU
	defb 0aah,0aah,055h,045h,0a8h,082h,050h,000h,0a0h,080h,040h,000h,080h,000h,040h,000h	; 32e3  ..UE..P...@...@.
	defb 080h,00ch,040h,03fh,0a0h,07bh,040h,0edh,0a1h,0b2h,050h,0c1h,0aah,008h,055h,054h	; 32f3  ..@?.{@...P...UT
	defb 0aah,0aah,045h,055h,00ah,08ah,015h,015h,02ah,00ah,054h,005h,00ah,000h,005h,001h	; 3303  ..EU....*.T.....
	defb 00ah,08ah,055h,005h,0aah,08ah,095h,055h,0cah,08ah,0d5h,055h,0cah,0aah,0d5h,055h	; 3313  ..U....U...U...U
	defb 02ah,08ah,06dh,031h,026h,04ah,063h,011h,030h,0e2h,034h,005h,092h,082h,035h,039h	; 3323  *.m1&Jc.0.4...59
	defb 092h,044h,030h,0aah,09ah,092h,018h,06ah,08ch,004h,046h,019h,0a1h,0e2h,054h,015h	; 3333  .D0....j..F...T.
	defb 0aah,02ah,014h,015h,002h,02ah,011h,055h,002h,0aah,001h,055h,000h,0aah,001h,055h	; 3343  .*...*.U...U...U
	defb 000h,08ah,001h,005h,000h,002h,001h,001h,000h,002h,000h,001h,000h,000h,000h,001h	; 3353  ................
	defb 000h,000h,000h,001h,000h,002h,000h,001h,000h,002h,010h,005h,000h,002h,010h,005h	; 3363  ................
	defb 008h,00ah,010h,005h,008h,00ah,010h,055h,028h,0aah,015h,055h,02ah,0aah,055h,055h	; 3373  .......U(..U*.UU
	defb 000h,000h,000h,001h,000h,002h,000h,001h,000h,002h,000h,005h,000h,0aah,005h,055h	; 3383  ...............U
	defb 000h,02ah,000h,015h,000h,002h,000h,001h,000h,000h,000h,001h,000h,000h,000h,001h	; 3393  .*..............
	defb 080h,000h,040h,000h,080h,000h,050h,000h,0aah,000h,055h,050h,0aah,080h,054h,000h	; 33a3  ..@...P...UP..T.
	defb 0a0h,000h,040h,000h,0a0h,000h,054h,000h,0aah,080h,040h,000h,080h,000h,000h,000h	; 33b3  ..@...T...@.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33c3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 33d3  ................
	defb 0aah,0aah,045h,054h,0aah,0a8h,055h,050h,0aah,028h,054h,010h,0a0h,020h,050h,010h	; 33e3  ..ET..UP.(T.. P.
	defb 0a0h,000h,040h,010h,0a0h,000h,040h,000h,0a0h,000h,040h,000h,080h,000h,040h,000h	; 33f3  ..@...@...@...@.
	defb 080h,000h,040h,000h,080h,000h,000h,000h,080h,000h,040h,000h,080h,008h,040h,000h	; 3403  ..@.......@...@.
	defb 0a0h,008h,040h,010h,0a0h,008h,054h,014h,08ah,028h,045h,054h,0aah,0aah,055h,055h	; 3413  ..@...T..(ET..UU
	defb 02ah,0a8h,005h,050h,002h,0a0h,005h,040h,002h,080h,001h,000h,002h,080h,001h,000h	; 3423  *..P...@........
	defb 000h,000h,001h,000h,000h,000h,001h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3433  ................
	defb 000h,000h,000h,000h,000h,000h,004h,000h,000h,000h,004h,000h,000h,000h,004h,010h	; 3443  ................
	defb 008h,000h,004h,010h,00ah,000h,004h,010h,00ah,020h,015h,010h,02ah,0a8h,055h,054h	; 3453  ......... ..*.UT
	defb 0bch,0ffh,05bh,0eeh,0ffh,0fch,0f7h,039h,0ceh,0c3h,0bdh,0ffh,0edh,07fh,0feh,0dbh	; 3463  ..[....9........
	defb 0bfh,02ch,0ffh,000h,0e6h,000h,0f0h,001h,0f0h,00ah,0e0h,015h,0c0h,02ah,080h,055h	; 3473  .,...........*.U
	defb 0beh,07fh,07dh,0feh,0f7h,0fch,06dh,0f8h,0efh,0e0h,0dfh,080h,0ffh,000h,07eh,000h	; 3483  ..}...m.......~.
	defb 0fch,000h,0e0h,001h,0f0h,00ah,0f0h,015h,0e0h,02ah,0c0h,055h,080h,0aah,080h,055h	; 3493  .........*.U...U
	defb 0f1h,0eah,03eh,0fdh,01fh,0deh,00fh,0ddh,00fh,0eeh,004h,0ffh,000h,07dh,001h,0feh	; 34a3  ..>..........}..
	defb 080h,0ffh,040h,03fh,080h,00fh,050h,00fh,0a2h,007h,054h,003h,0aah,001h,055h,001h	; 34b3  ..@?..P...T...U.
	defb 0feh,0fah,07fh,03fh,03fh,0d7h,00fh,0fbh,007h,0fbh,002h,07dh,081h,0bfh,00fh,0deh	; 34c3  ...??......}....
	defb 03dh,09fh,0fah,03fh,0b0h,01fh,0c0h,00fh,000h,007h,040h,003h,0a0h,001h,054h,001h	; 34d3  =..?......@...T.
	defb 082h,0aah,0c0h,055h,0e0h,00ah,0e0h,005h,0e4h,002h,0feh,005h,0ffh,002h,0fch,001h	; 34e3  ...U............
	defb 0feh,080h,0ffh,0c0h,07fh,080h,0bfh,080h,0bfh,0d0h,0dfh,0f8h,0ffh,0feh,077h,0ffh	; 34f3  ..............w.
	defb 080h,02ah,080h,055h,0c0h,02ah,0c0h,015h,0e0h,002h,0f0h,000h,078h,000h,07ch,000h	; 3503  .*.U.*......x.|.
	defb 0beh,0fbh,0dfh,03fh,0dfh,0cfh,07fh,0f3h,0f7h,0fdh,0f7h,0feh,0efh,0feh,0ffh,0f9h	; 3513  ...?............
	defb 080h,0aah,080h,055h,0c0h,02ah,0c0h,055h,0e0h,028h,0f0h,000h,0f8h,000h,0f0h,004h	; 3523  ...U.*.U.(......
	defb 0f0h,00ah,0fah,015h,0ffh,08ah,07fh,0d5h,0bfh,0cfh,0bfh,0e7h,0dfh,0f1h,077h,0fch	; 3533  ..............w.
	defb 0aah,081h,054h,003h,0a0h,007h,040h,00fh,0a0h,03fh,000h,07fh,080h,0ffh,000h,03fh	; 3543  ..T...@..?.....?
	defb 001h,07fh,003h,0feh,001h,0fdh,001h,0fdh,00bh,0fbh,01fh,0ffh,07fh,0eeh,0ffh,0ddh	; 3553  ................
	defb 0a8h,001h,054h,001h,0a8h,003h,050h,003h,000h,007h,000h,00fh,000h,01eh,000h,03eh	; 3563  ..T...P........>
	defb 09fh,07dh,0fch,0ffh,0f3h,0ffh,0cfh,0edh,0bfh,0deh,07eh,0ffh,07fh,0f7h,09fh,0ffh	; 3573  .}........~.....
	defb 0aah,001h,054h,001h,0a8h,003h,054h,003h,028h,007h,000h,00fh,000h,01fh,010h,00fh	; 3583  ..T...T.(.......
	defb 0a8h,00fh,054h,067h,0a9h,0feh,053h,0feh,0a3h,0fdh,0c7h,0ffh,08fh,0dbh,03fh,0f7h	; 3593  ..Tg..S.......?.
	defb 0afh,03fh,05eh,0feh,0b7h,0ffh,077h,0feh,0efh,0fch,07fh,0f0h,0bbh,0fch,07bh,0f8h	; 35a3  .?^...w.......{.
	defb 0b7h,0f0h,06fh,0f0h,0efh,0e0h,0dfh,041h,0feh,002h,0bfh,081h,0bfh,0c2h,07fh,0c5h	; 35b3  ..o....A........
	defb 000h,02ah,03fh,085h,0ffh,0f2h,0feh,0fdh,0f5h,0beh,0a8h,05eh,043h,03ch,015h,02dh	; 35c3  .*?........^C<.-
	defb 00ah,058h,010h,0f1h,023h,0e2h,047h,085h,08eh,02ah,01ch,055h,0b8h,0aah,031h,055h	; 35d3  .X..#.G..*.U..1U
	defb 0ffh,0f4h,0fbh,0cch,0e7h,038h,09eh,0f1h,0fdh,0f0h,0f3h,0f1h,027h,0e0h,00dh,0e1h	; 35e3  .....8......'...
	defb 0dbh,0c2h,0fbh,081h,0f7h,002h,07fh,005h,0f7h,002h,076h,005h,0aeh,00ah,07fh,005h	; 35f3  ..........v.....
	defb 0feh,0fah,07fh,03dh,0ffh,0deh,07fh,0fdh,03fh,076h,03fh,0f5h,03fh,0deh,01fh,0dfh	; 3603  ...=....?v?.?...
	defb 00fh,0eeh,00fh,0ffh,007h,0feh,083h,0fbh,040h,0fdh,080h,0fdh,041h,0feh,0a1h,0ffh	; 3613  ........@...A...
	defb 02fh,0ffh,033h,0dfh,01ch,0e7h,00fh,079h,08fh,0bfh,00fh,0ceh,087h,0e4h,047h,0b1h	; 3623  /.3....y......G.
	defb 083h,0dbh,041h,0dfh,0a0h,0efh,040h,0ffh,0a0h,0eeh,050h,06dh,0a0h,076h,050h,0ffh	; 3633  ..A...@...Pm.vP.
	defb 0bfh,080h,0fch,001h,0feh,002h,0fch,001h,0fch,002h,0f8h,005h,0f0h,00ah,0f0h,005h	; 3643  ................
	defb 0e0h,00ah,0e0h,005h,0e0h,00ah,0e0h,015h,0c0h,02ah,0c0h,055h,080h,02ah,081h,055h	; 3653  .........*.U.*.U
	defb 080h,07dh,050h,0feh,0a0h,07eh,050h,03fh,0a8h,00eh,054h,01fh,0aah,00fh,055h,00fh	; 3663  .}P..~P?..T...U.
	defb 0aah,007h,055h,007h,0aah,083h,055h,003h,0aah,081h,055h,041h,0aah,0a1h,055h,050h	; 3673  ..U...U...UA..UP
	defb 080h,0aah,081h,055h,0c0h,0aah,0c0h,055h,0c0h,02ah,0e0h,055h,0e0h,02ah,0c0h,015h	; 3683  ...U...U.*.U.*..
	defb 0f0h,00ah,0f0h,015h,0f8h,02ah,0f8h,005h,0e0h,002h,0ech,005h,0feh,002h,07fh,001h	; 3693  .....*..........
	defb 0b2h,0aah,035h,041h,032h,08ah,064h,015h,068h,02ah,061h,055h,06ah,0aah,065h,055h	; 36a3  ..5A2.d.h*aUj.eU
	defb 06ah,0aah,060h,055h,063h,022h,024h,081h,030h,0a2h,091h,015h,04eh,02ah,0a0h,055h	; 36b3  j.`Uc"$.0...N*.U
	defb 0aah,081h,055h,001h,0aah,003h,054h,003h,0aah,003h,054h,007h,0a8h,007h,050h,003h	; 36c3  ..U...T...T...P.
	defb 0a8h,00fh,050h,00fh,0a8h,01fh,050h,01fh,0a0h,00fh,040h,03fh,080h,07eh,000h,0fdh	; 36d3  ..P...P...@?.~..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36e3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 36f3  ................
	defb 0efh,0c2h,07fh,0c5h,0ffh,082h,07fh,0c1h,0bfh,0c0h,07fh,0e1h,0ffh,0e0h,0dfh,0c0h	; 3703  ................
	defb 0efh,0f0h,06fh,0f8h,0f7h,0f8h,06fh,0f0h,0fbh,0f8h,07dh,0fch,0adh,0feh,07eh,0ffh	; 3713  ..o...o...}...~.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3723  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 3733  ................
	defb 0a0h,0feh,041h,0ffh,081h,0feh,003h,0f7h,083h,0eeh,007h,0f7h,007h,0f7h,007h,0fbh	; 3743  ..A.............
	defb 00fh,0efh,01fh,0edh,01fh,0deh,00fh,0ffh,01fh,0deh,03fh,0ddh,07fh,03ah,0feh,0fdh	; 3753  ..........?..:..
	defb 0aah,0aeh,057h,05fh,0afh,0bch,07dh,0fbh,0f3h,03fh,0eeh,0cfh,0ffh,0ffh,0bfh,0ffh	; 3763  ..W_..}..?......
	defb 0bfh,0ffh,07fh,0bch,0ffh,080h,0ffh,000h,0fch,000h,0f8h,005h,0f0h,00ah,0c0h,055h	; 3773  ...............U
	defb 0ffh,03fh,0beh,0feh,0fdh,0fch,0e7h,0f8h,0dfh,0f0h,0ffh,0e0h,0ffh,080h,0fch,001h	; 3783  .?..............
	defb 0e0h,000h,090h,001h,00ch,002h,003h,00ch,000h,0f0h,000h,031h,000h,0ach,015h,023h	; 3793  ...........1...#
	defb 0e3h,0ffh,0dfh,0fch,07fh,0f0h,0ffh,080h,0ffh,000h,0fah,000h,0f0h,002h,0c0h,015h	; 37a3  ................
	defb 000h,02ah,000h,055h,002h,0aah,005h,055h,02ah,0aah,055h,055h,0aah,0aah,055h,055h	; 37b3  .*.U...U*.UU..UU
	defb 0ffh,0deh,03fh,0e7h,00fh,0ffh,001h,0ffh,000h,0ffh,000h,07fh,080h,00fh,040h,003h	; 37c3  ..?...........@.
	defb 0a8h,000h,054h,000h,0aah,080h,055h,050h,0aah,0a8h,055h,055h,0aah,0aah,055h,055h	; 37d3  ..T...UP..UU..UU
	defb 0bah,0aah,0fdh,0d5h,0bfh,0feh,0c7h,03fh,0fbh,0dfh,0ffh,0ffh,0ffh,0f3h,0ffh,0fdh	; 37e3  .......?........
	defb 0ffh,0ffh,03fh,0feh,003h,0ffh,000h,0ffh,000h,03fh,040h,01fh,0a8h,00fh,054h,003h	; 37f3  ..?......?@...T.
	defb 0fch,0fch,0cfh,0ffh,0ffh,0c3h,0ffh,0ffh,030h,071h,0c7h,08eh,038h,071h,081h,000h	; 3803  ........0q..8q..
	defb 07ah,08ah,00fh,055h,003h,0eah,000h,0fdh,080h,03eh,050h,00fh,0aah,003h,055h,041h	; 3813  z..U.....>P...UA
	defb 001h,000h,0d2h,002h,0feh,00ch,03fh,0f0h,0c7h,0c4h,0fbh,0f8h,0ffh,07eh,0ffh,0ffh	; 3823  ......?......~..
	defb 0e7h,0cfh,0f9h,0f7h,03eh,0ffh,083h,0fdh,057h,0e7h,0a0h,0ffh,054h,03ch,0aah,091h	; 3833  ....>...W...T<..
	defb 000h,000h,000h,000h,010h,000h,020h,000h,062h,000h,041h,000h,0c3h,000h,0f6h,000h	; 3843  ...... .b.A.....
	defb 0fch,008h,0cfh,030h,0f3h,0e0h,0bdh,0c2h,0ffh,0e4h,0fbh,0f4h,01ch,0dch,08fh,07fh	; 3853  ...0............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,004h,008h,002h,004h,013h,004h,027h	; 3863  ...............'
	defb 012h,02fh,023h,07bh,023h,0e7h,017h,0ffh,01dh,0fch,05bh,0dbh,03fh,03fh,0fch,0f8h	; 3873  ./#{#.....[.??..
	defb 018h,080h,004h,04bh,002h,07fh,003h,0ffh,027h,0f3h,01fh,0fdh,07fh,0dfh,0f7h,03fh	; 3883  ...K....'......?
	defb 0cfh,0f3h,03fh,0ffh,0feh,0fch,0f9h,0c1h,0e7h,0eah,0ffh,005h,03ch,02ah,089h,055h	; 3893  ..?.........<*.U
	defb 0b6h,0ffh,07dh,0ffh,0bdh,0feh,07dh,0feh,0abh,0fch,05fh,0feh,0bfh,0feh,077h,0ffh	; 38a3  ..}...}..._...w.
	defb 0bbh,0ffh,05bh,0ffh,0bdh,0feh,07fh,0feh,0bfh,0ffh,077h,0ffh,0bbh,0ffh,05bh,0ffh	; 38b3  ..[.......w...[.
	defb 0fbh,0eah,0fch,0d5h,0ffh,06ah,07fh,0d5h,03fh,0eah,03fh,0b5h,01fh,0dah,01fh,0ddh	; 38c3  .....j..?.?.....
	defb 01fh,0deh,01fh,0edh,01fh,0fah,03fh,0bdh,03fh,0aah,07fh,075h,0ffh,0eah,0feh,0d5h	; 38d3  ......?.?..u....
	defb 0ffh,0f3h,0cfh,0ffh,0fch,03fh,03fh,007h,0ffh,080h,01ch,000h,0e3h,0c3h,01ch,000h	; 38e3  .....??.........
	defb 0a2h,082h,055h,045h,0aah,08ah,055h,015h,0aah,08ah,055h,015h,0aah,0aah,055h,055h	; 38f3  ..UE..U...U...UU
	defb 0fch,0fch,0cfh,0bfh,0ffh,0c3h,0ffh,0ffh,070h,071h,08fh,08eh,070h,071h,000h,000h	; 3903  ........pq..pq..
	defb 022h,082h,054h,051h,0aah,0aah,0d5h,055h,0feh,0aah,0cfh,055h,0f7h,0eah,0feh,0f5h	; 3913  ".TQ...U...U....
	defb 08ah,0aah,025h,055h,092h,0afh,011h,05fh,078h,0bfh,015h,05eh,0a4h,0beh,052h,07dh	; 3923  ..%U..._x..^..R}
	defb 0a8h,0bfh,055h,07fh,0aah,0cfh,057h,0bfh,0bfh,07fh,07bh,0ffh,0bbh,0ffh,0f7h,0ffh	; 3933  ..U...W...{.....
	defb 000h,00ah,007h,0f1h,03fh,0f8h,0fch,01dh,0f8h,0cch,0e1h,026h,082h,026h,012h,04eh	; 3943  ....?......&.&.N
	defb 0a1h,01ch,047h,0f1h,09ch,002h,031h,091h,0b2h,048h,018h,055h,08fh,08ah,040h,015h	; 3953  ..G...1..H.U..@.
	defb 0aah,0a2h,0d4h,005h,0eah,088h,0d4h,069h,06ah,012h,075h,069h,0beh,008h,0ddh,044h	; 3963  .......ij.ui...D
	defb 0deh,0a0h,0efh,055h,0ffh,0aah,0ffh,075h,0fch,0fah,0ffh,075h,0ffh,07ah,0ffh,0bdh	; 3973  ...U...u...u.z..
	defb 0cfh,0feh,0f3h,0ffh,03ch,07eh,0ffh,08dh,0f3h,0cah,0cch,035h,033h,0cah,0cch,015h	; 3983  ....<~.....53...
	defb 002h,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3993  ..UU..UU..UU..UU
	defb 0f7h,0f3h,07fh,0cfh,0beh,03fh,070h,0ffh,0abh,0ffh,050h,033h,0a3h,0cch,054h,033h	; 39a3  .....?p...P3..T3
	defb 0aah,088h,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 39b3  ..UU..UU..UU..UU
	defb 0aah,0aah,055h,0f5h,0abh,0fbh,0ffh,0ffh,0ffh,0ffh,0ffh,0bdh,03eh,07fh,0cdh,0f7h	; 39c3  ..U.........>...
	defb 0f7h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,09ch,003h	; 39d3  ................
	defb 0aah,0aah,057h,055h,0bfh,0aah,0ffh,0f5h,0ffh,0fah,0f1h,0f5h,0feh,0fah,09fh,0bfh	; 39e3  ..WU............
	defb 07fh,0ffh,0ffh,09fh,0ffh,0e7h,0ffh,0fbh,0ffh,0ffh,0ffh,0fbh,0fch,0fdh,0c0h,03dh	; 39f3  ...............=
	defb 0aah,0aah,055h,0d5h,0afh,0eeh,05fh,0ffh,0bfh,0ffh,05fh,0fdh,0ffh,0dfh,0f9h,0e7h	; 3a03  ..U..._..._.....
	defb 0f7h,0f9h,0efh,0ffh,0efh,0ffh,0dfh,0ffh,0ffh,0ffh,0bfh,0ffh,0bfh,03fh,0fch,003h	; 3a13  .............?..
	defb 0c4h,0deh,0c2h,0dfh,0c4h,09eh,062h,0dfh,060h,06eh,0c2h,06dh,085h,02eh,0c0h,06fh	; 3a23  ......b.`n.m...o
	defb 0c1h,037h,062h,0b7h,064h,06fh,031h,0efh,01fh,0deh,02fh,035h,070h,0eeh,0ffh,0fdh	; 3a33  .7b.do1.../5p...
	defb 04fh,0fah,033h,0f5h,06dh,0fah,0c6h,0fdh,0c3h,06eh,063h,07dh,069h,0b6h,065h,0b7h	; 3a43  O.3.m....nc}i.e.
	defb 0c1h,09eh,0c5h,0bfh,089h,0beh,0c1h,0bdh,0c9h,0bah,060h,0ddh,061h,0beh,031h,0adh	; 3a53  ..........`.a.1.
	defb 0f9h,0fbh,09fh,0dfh,0efh,03eh,0fch,0ffh,03fh,0ffh,013h,0f2h,082h,048h,054h,015h	; 3a63  .....>..?....HT.
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3a73  ..UU..UU..UU..UU
	defb 0ffh,0fbh,09bh,0dch,0efh,03fh,0fch,0ffh,01fh,0e3h,003h,0c0h,088h,08ah,054h,095h	; 3a83  .....?........T.
	defb 0a9h,02ah,054h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3a93  .*TU..UU..UU..UU
	defb 0ffh,0f3h,0cfh,0efh,0ffh,0ffh,03fh,0fdh,0d8h,0f2h,027h,00dh,0d8h,0f0h,000h,001h	; 3aa3  ......?...'.....
	defb 0aah,02ah,055h,055h,0aah,0aah,055h,057h,0aah,0afh,055h,0fbh,0abh,0e7h,05fh,0dfh	; 3ab3  .*UU..UW..U..._.
	defb 0ffh,0efh,09fh,07dh,0ech,0f3h,0ffh,0dfh,03fh,0fch,021h,0f1h,081h,002h,042h,015h	; 3ac3  ...}....?.!...B.
	defb 0a8h,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0afh,057h,0ffh,0bfh,0efh,0f7h,0ffh	; 3ad3  ..UU..UU..W.....
	defb 0ffh,03fh,0f7h,0cdh,0cfh,0f7h,0feh,0ffh,03fh,0fch,00fh,084h,0a0h,088h,054h,041h	; 3ae3  .?......?.....TA
	defb 0aah,00ah,055h,055h,0aah,0aah,0f5h,055h,0fbh,0aah,0dfh,0d5h,0ffh,0fah,0ffh,0dfh	; 3af3  ..UU...U........
	defb 004h,010h,088h,019h,0ceh,03fh,0fbh,0efh,0ffh,0fdh,09fh,073h,07ch,0ffh,0ffh,0ffh	; 3b03  .....?.....s|...
	defb 03dh,0e3h,00fh,080h,083h,008h,052h,055h,0a2h,02ah,051h,015h,0a8h,02ah,055h,055h	; 3b13  =.....RU.*Q..*UU
	defb 0afh,0f3h,047h,0bdh,0a6h,07fh,053h,0ffh,0a9h,0f3h,054h,040h,0aah,04ah,054h,095h	; 3b23  ..G...S...T@.JT.
	defb 0aah,02ah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3b33  .*UU..UU..UU..UU
	defb 0bfh,0f2h,0e7h,0a5h,0deh,06ah,07fh,0c5h,0cfh,08ah,002h,015h,0aah,02ah,051h,055h	; 3b43  .....j.......*QU
	defb 0a8h,02ah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3b53  .*UU..UU..UU..UU
	defb 0fch,0ffh,03fh,0f9h,043h,0ffh,030h,00fh,00dh,0f0h,01eh,00fh,03ch,010h,038h,005h	; 3b63  ..?.C.0.....<.8.
	defb 01ch,002h,00eh,000h,097h,000h,03bh,000h,067h,000h,07eh,089h,038h,070h,001h,005h	; 3b73  ......;.g.~.8p..
	defb 03eh,03fh,0ffh,0f3h,0e3h,0fdh,0ffh,0ffh,0c7h,00ch,038h,0f3h,0c7h,00ch,010h,053h	; 3b83  >?........8....S
	defb 0aah,0ffh,05fh,0f0h,0b9h,000h,070h,000h,0fch,081h,0f8h,060h,0e0h,03bh,080h,00fh	; 3b93  .._...p....`.;..
	defb 0ffh,03eh,0cfh,0f9h,0ffh,006h,0f0h,0f8h,00fh,080h,0f7h,000h,00fh,0c2h,057h,0e5h	; 3ba3  .>............W.
	defb 080h,0f2h,000h,039h,022h,07ah,010h,0f1h,01bh,0fah,0ffh,0c9h,0fch,004h,000h,051h	; 3bb3  ...9"z.........Q
	defb 0fch,0ffh,07fh,0f1h,00fh,0ffh,011h,0bfh,00eh,043h,003h,0bch,000h,043h,000h,004h	; 3bc3  .........C...C..
	defb 000h,03ah,000h,0fdh,083h,0fbh,01fh,0c7h,03ch,006h,04eh,003h,003h,001h,029h,021h	; 3bd3  .:......<.N...)!
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3be3  ..UU..UU..UU..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3bf3  ..UU..UU..UU..UU
	defb 0ffh,03eh,0cfh,0f9h,0fbh,006h,0c0h,0f8h,03fh,000h,0c0h,050h,02ah,080h,055h,000h	; 3c03  .>......?..P*.U.
	defb 082h,000h,05ch,001h,08fh,000h,043h,0f8h,0e0h,0c6h,0c0h,0c0h,080h,062h,080h,005h	; 3c13  ..\...C......b..
	defb 0aah,0aah,0f5h,0d5h,0ffh,0fah,0ffh,0ffh,0f7h,09fh,0ceh,06fh,03fh,0f9h,0fdh,0feh	; 3c23  ...........o?...
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f3h,0ffh,0e0h,0cfh,0c0h,007h,080h,003h	; 3c33  ................
	defb 0bbh,0ffh,077h,0feh,0f7h,0f8h,0efh,0f0h,0ffh,0f0h,0ffh,0e0h,0efh,0e0h,0efh,0e0h	; 3c43  ..w.............
	defb 0f7h,0f0h,07fh,0f8h,0ebh,0fch,07bh,0feh,0bdh,0ffh,05dh,0feh,0bbh,0feh,07fh,0ffh	; 3c53  ......{...].....
	defb 0ffh,0bah,0ffh,0fdh,07fh,0eah,07fh,0d5h,0ffh,07ah,0ffh,0bdh,0ffh,0beh,07fh,0ddh	; 3c63  .........z......
	defb 03fh,0fah,03fh,0fdh,07fh,0bah,0ffh,075h,0ffh,06ah,0ffh,0f5h,0ffh,0bah,0ffh,0fdh	; 3c73  ?.?....u.j......
	defb 0bch,0ffh,05fh,07fh,0abh,0bfh,055h,0bfh,0aah,0dfh,055h,0ffh,0aah,0e7h,055h,07bh	; 3c83  .._...U...U...U{
	defb 0aah,0bbh,055h,05dh,0aah,0bfh,055h,057h,0aah,0abh,055h,057h,0aah,0abh,055h,055h	; 3c93  ..U]..UW..UW..UU
	defb 0ffh,0deh,0ffh,035h,0feh,0eah,0ffh,0d5h,0ffh,0eah,0f7h,055h,0eeh,0bah,0edh,011h	; 3ca3  ...5.......U....
	defb 0feh,044h,0fdh,059h,0beh,032h,0f4h,059h,0eah,084h,0d4h,011h,0aah,0aah,0d5h,055h	; 3cb3  .D.Y.2.Y.......U
	defb 0f3h,0ffh,0ffh,0fch,0ffh,0e2h,0f8h,01ch,007h,0e0h,0f8h,004h,000h,028h,051h,050h	; 3cc3  .............(QP
	defb 0aah,0a0h,055h,050h,0aah,0f8h,055h,0cch,0aah,0bch,055h,0beh,0afh,07fh,05dh,0ffh	; 3cd3  ..UP..U...U...].
	defb 0bdh,0feh,05dh,0feh,0beh,0feh,05eh,0fdh,0afh,0f9h,056h,0fbh,0adh,0f9h,07fh,0f3h	; 3ce3  ..]...^...V.....
	defb 0bfh,0f7h,05fh,0e5h,0bbh,0cfh,05fh,09fh,0bfh,03fh,07ch,0f1h,0f3h,0efh,0ffh,07fh	; 3cf3  .._..._..?|.....
	defb 0ffh,0cfh,03fh,0ffh,043h,0cfh,03ch,033h,003h,0cch,014h,003h,00ah,0a0h,005h,054h	; 3d03  ..?.C.<3.......T
	defb 00ah,0aah,015h,055h,03eh,0aeh,06fh,0d5h,079h,0eah,0feh,0f5h,0ffh,06ah,0ffh,0f5h	; 3d13  ...U>.o.y....j..
	defb 0fch,0fch,0cfh,07fh,0ffh,0e3h,0ffh,0ffh,030h,0d3h,0c7h,02ch,038h,0d3h,045h,004h	; 3d23  ........0..,8.E.
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3d33  ..UU..UU..UU..UU
	defb 0bdh,0feh,05bh,0fch,0fbh,0f8h,07bh,0f8h,0b7h,0f8h,07fh,0f0h,0f7h,0f0h,077h,0f0h	; 3d43  ..[...{.......w.
	defb 0bbh,0f7h,07bh,0f7h,0fdh,0fbh,07fh,0fdh,0beh,0feh,05eh,0feh,0bdh,0feh,07fh,0fdh	; 3d53  ..{.......^.....
	defb 07fh,0beh,03fh,0bdh,01fh,0deh,00fh,0edh,007h,0eeh,007h,0ffh,00fh,0eeh,00fh,0ddh	; 3d63  ..?.............
	defb 0f7h,0dah,0efh,0ffh,0dfh,0eeh,0bfh,0bdh,07fh,07ah,07fh,07dh,07fh,0beh,0bfh,0ffh	; 3d73  .........z.}....
	defb 0ffh,0f3h,0ffh,0ffh,0cfh,0dfh,0ffh,03fh,0f1h,0f0h,00eh,04fh,0f1h,0b0h,004h,005h	; 3d83  .......?...O....
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3d93  ..UU..UU..UU..UU
	defb 07fh,0bah,07fh,075h,07fh,07ah,0bfh,07dh,09fh,0fah,0ddh,0f5h,09eh,07ah,0cfh,0bdh	; 3da3  ...u.z.}.....z..
	defb 0efh,0fah,0a7h,0f5h,0f3h,0deh,0f9h,0edh,0fch,0eeh,08fh,037h,0f7h,0cfh,0feh,07fh	; 3db3  ...........7....
	defb 0adh,0ffh,07bh,0f0h,0fbh,0c7h,077h,0bfh,0b7h,07fh,07fh,07fh,0b7h,0bfh,07bh,0ceh	; 3dc3  ..{...w.......{.
	defb 0bbh,0f0h,0f7h,0fch,0cdh,0f8h,0ffh,0f0h,0ffh,0e0h,0ffh,0c1h,0ffh,002h,070h,005h	; 3dd3  ..............p.
	defb 0cfh,0f3h,0ffh,0ffh,0fch,07dh,033h,0b3h,0ffh,0ffh,0cfh,0fch,0ffh,0ffh,0ffh,03fh	; 3de3  .....}3........?
	defb 03dh,0fbh,0c3h,0fch,0ffh,0ffh,0bfh,0ffh,0cfh,0c3h,0f3h,0bch,0ffh,0ffh,0ffh,0ffh	; 3df3  =...............
	defb 0c7h,0ffh,03bh,03fh,0ffh,0fch,0cfh,0ffh,0ffh,0d3h,0ffh,0ffh,0fch,07ch,0e3h,0bfh	; 3e03  ..;?.........|..
	defb 01fh,0ffh,0fbh,0ffh,0ffh,0fdh,08ch,0ffh,07fh,0c7h,0ffh,0fbh,0ffh,0ffh,0ffh,0ffh	; 3e13  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,000h,02fh,0c0h,05eh,060h	; 3e23  ............/.^`
	defb 02fh,030h,057h,0dch,02bh,0feh,015h,0ffh,02ah,0ffh,015h,07fh,0bah,0beh,0fdh,054h	; 3e33  /0W.+...*......T
	defb 000h,000h,005h,000h,00eh,080h,01bh,040h,013h,0a0h,037h,0c0h,027h,0a0h,06fh,0d0h	; 3e43  .......@..7.'.o.
	defb 06fh,0e0h,05fh,0d0h,0ffh,0e0h,0ffh,0a0h,0ffh,040h,0ffh,030h,0fah,08dh,05dh,03fh	; 3e53  o._......@.0..]?
	defb 0a8h,000h,051h,0e0h,0aah,010h,052h,048h,0a9h,08ah,050h,011h,087h,0e2h,01ch,004h	; 3e63  ..Q...RH..P.....
	defb 030h,0a8h,065h,051h,06ah,0a7h,065h,04bh,050h,014h,02fh,0f9h,095h,062h,040h,005h	; 3e73  0.eQj.eKP./..b@.
	defb 0aah,080h,054h,01fh,0a1h,076h,047h,03fh,00fh,0e9h,01ch,0fbh,00fh,0efh,040h,03fh	; 3e83  ..T..vG?......@?
	defb 0a8h,000h,054h,04bh,0aah,097h,055h,03bh,0abh,0afh,0f5h,095h,0ffh,0c3h,0bfh,038h	; 3e93  ..TK..U;.......8
	defb 002h,0aah,0f8h,055h,0b3h,00ah,0f9h,0e5h,0ffh,032h,05fh,0f8h,0f3h,0f0h,0ffh,004h	; 3ea3  ...U.....2_.....
	defb 000h,02ah,0d1h,055h,0e8h,0aah,0fdh,055h,0f4h,0afh,0f9h,057h,0c2h,0efh,01fh,0ffh	; 3eb3  .*.U...U...W....
	defb 0a8h,00ah,051h,0c5h,087h,032h,01fh,079h,033h,0f4h,07eh,09eh,01fh,0f8h,043h,0c1h	; 3ec3  ..Q..2.y3.~...C.
	defb 0a0h,00ah,045h,0e5h,0abh,0f2h,067h,0f5h,0ebh,0f6h,0e5h,0e7h,092h,0cch,0f8h,01fh	; 3ed3  ..E...g.........
	defb 0aah,0aah,055h,055h,0aah,0aah,045h,055h,0a2h,0aah,040h,050h,0b2h,0a3h,051h,00fh	; 3ee3  ..UU..EU..@P..Q.
	defb 0a8h,03ch,054h,0f1h,0a9h,0c2h,053h,085h,0abh,012h,051h,099h,0a8h,0f2h,054h,005h	; 3ef3  .<T...S...Q...T.
	defb 0aah,0aah,050h,055h,088h,022h,000h,041h,00fh,002h,03fh,081h,0feh,070h,0fdh,0f9h	; 3f03  ..PU.".A..?..p..
	defb 003h,0e8h,027h,0b1h,047h,042h,0aeh,085h,04dh,00ah,0aeh,015h,04dh,02ah,0aeh,015h	; 3f13  ..'.GB..M...M*..
	defb 0aah,0aah,050h,015h,0a3h,0cah,04eh,025h,098h,02ah,019h,045h,0b2h,00ah,035h,055h	; 3f23  ..P...N%.*.E..5U
	defb 0b2h,0a8h,028h,043h,09eh,00fh,04fh,0fch,0a2h,0b0h,050h,005h,0aah,0aah,055h,055h	; 3f33  ..(C..O...P...UU
	defb 0aah,082h,051h,015h,0a4h,0a2h,042h,025h,092h,012h,04dh,025h,0a3h,042h,047h,0f1h	; 3f43  ..Q...B%..M%.BG.
	defb 099h,08ch,022h,0e2h,082h,090h,044h,049h,098h,048h,040h,085h,0aah,020h,055h,055h	; 3f53  .."...DI.H@.. UU
	defb 082h,0a2h,051h,049h,088h,092h,046h,010h,081h,022h,020h,0a4h,09dh,0d8h,043h,061h	; 3f63  ..QI..F.." ...Ca
	defb 0a9h,0d8h,042h,085h,09ch,0a4h,020h,089h,08ah,042h,055h,025h,0aah,08ah,055h,055h	; 3f73  ..B... ..BU%..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,057h	; 3f83  ..UU..UU..UU..UW
	defb 0aah,0abh,055h,05fh,0aah,0fbh,055h,07fh,0aah,0ffh,055h,05fh,0aah,0afh,055h,05fh	; 3f93  ..U_..U...U_..U_
	defb 0aah,0afh,055h,05fh,0aah,0bfh,055h,07fh,0aah,0ffh,055h,057h,0aah,0abh,054h,055h	; 3fa3  ..U_..U...UW..TU
	defb 089h,02bh,022h,055h,09ah,0aah,044h,055h,09ah,0aah,022h,055h,089h,02ah,054h,055h	; 3fb3  .+"U..DU.."U.*TU
	defb 0fah,0aah,0fdh,055h,0feh,0aah,0f5h,055h,0fah,0aah,0ddh,055h,0aah,0aah,055h,055h	; 3fc3  ...U...U...U..UU
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 3fd3  ..UU..UU..UU..UU
	defb 0aah,0aah,055h,055h,0aah,08ah,055h,015h,0aah,02ah,054h,015h,080h,02ah,040h,055h	; 3fe3  ..UU..U..*T..*@U
	defb 0a8h,00ah,054h,005h,0a8h,022h,050h,055h,0a0h,0aah,045h,055h,0aah,0aah,055h,055h	; 3ff3  ..T.."PU..EU..UU
	defb 082h,0aah,051h,055h,08ch,02ah,047h,095h,09bh,02ah,024h,055h,084h,0aah,049h,055h	; 4003  ..QU.*G..*$U..IU
	defb 0a3h,0aah,0d7h,055h,0efh,0aah,0ffh,055h,0feh,0aah,0fdh,055h,0fah,0aah,0f5h,055h	; 4013  ...U...U...U...U
	defb 0adh,02ah,04eh,015h,0adh,02ah,04fh,015h,08eh,02ah,01ah,055h,034h,0aah,079h,055h	; 4023  .*N..*O..*.U4.yU
	defb 0f2h,0aah,0c5h,055h,00ah,0aah,015h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 4033  ...U...U..UU..UU
	defb 00ah,0aah,005h,055h,00ah,0aah,015h,055h,00ah,0aah,005h,055h,00ah,0aah,015h,055h	; 4043  ...U...U...U...U
	defb 0c2h,0a8h,031h,051h,00ch,0a2h,003h,00ch,008h,0f0h,004h,031h,00ah,0ach,005h,023h	; 4053  ..1Q.......1...#
	defb 002h,0a8h,085h,051h,08ah,086h,040h,038h,03fh,0c0h,060h,011h,052h,0a2h,049h,00ch	; 4063  ...Q..@8?.`.R.I.
	defb 084h,030h,007h,0c5h,0aah,00ah,049h,054h,089h,028h,010h,091h,022h,046h,0c5h,038h	; 4073  .0....IT.(.."F.8
	defb 08ah,0aah,0e1h,054h,09ch,029h,083h,081h,0a8h,07eh,095h,005h,0c2h,0a5h,0b1h,048h	; 4083  ...T.)...~.....H
	defb 08ch,012h,083h,0f1h,0a8h,02ah,095h,049h,08ah,044h,0e0h,092h,09dh,029h,082h,054h	; 4093  .....*.I.D...).T
	defb 02ah,0a0h,095h,050h,02ah,0a0h,055h,040h,0aah,0a0h,055h,050h,02ah,0a0h,095h,050h	; 40a3  *..P*.U@..UP*..P
	defb 08ah,0a0h,045h,043h,022h,08ch,018h,030h,087h,0c0h,043h,010h,00eh,020h,0f2h,050h	; 40b3  ..EC"..0..C.. .P
	defb 002h,0aah,005h,025h,00ah,04ah,004h,055h,008h,088h,001h,001h,0ffh,0ffh,002h,003h	; 40c3  ...%.J.U........
	defb 001h,029h,004h,094h,00ah,08ah,004h,055h,00ah,04ah,005h,025h,002h,0a8h,005h,023h	; 40d3  .).....U.J.%...#
	defb 0c2h,022h,071h,051h,0cch,048h,043h,084h,088h,0e4h,091h,01ah,002h,00fh,0ffh,0ffh	; 40e3  ."qQ.HC.........
	defb 002h,00dh,091h,031h,088h,0c2h,043h,092h,04ch,044h,071h,029h,0c2h,090h,0d5h,05dh	; 40f3  ...1..C.LDq)...]
	defb 0a3h,028h,094h,083h,0a4h,0cch,088h,071h,091h,0c2h,0a6h,025h,0d8h,010h,0ffh,0ffh	; 4103  .(.....q...%....
	defb 0cch,010h,0a3h,025h,090h,0c2h,088h,0b1h,0a9h,00ch,085h,043h,0a3h,028h,095h,055h	; 4113  ...%.......C.(.U
	defb 08ah,0a0h,052h,040h,049h,020h,045h,000h,028h,080h,024h,040h,010h,030h,0ffh,0ffh	; 4123  ..R@I E.(.$@.0..
	defb 010h,020h,024h,040h,02ah,080h,044h,090h,049h,020h,091h,040h,082h,000h,0f2h,040h	; 4133  . $@*.D.I .@...@
	defb 002h,0ach,004h,031h,000h,0c2h,003h,031h,00ch,00ch,031h,042h,0c0h,0a9h,001h,054h	; 4143  ...1...1..1B...T
	defb 002h,0aah,005h,055h,002h,0aah,001h,055h,000h,0aah,001h,055h,000h,0aah,000h,055h	; 4153  ...U...U...U...U
	defb 0a2h,0a3h,011h,020h,088h,04ah,044h,095h,0a4h,0aah,053h,005h,023h,0e2h,094h,019h	; 4163  ... .JD...S.#...
	defb 044h,086h,049h,051h,030h,0a8h,03eh,005h,021h,0f0h,044h,00ch,08ah,0a3h,015h,050h	; 4173  D.IQ0.>.!.D....P
	defb 0bah,0a9h,0c0h,092h,08ah,044h,095h,049h,0aah,02ah,094h,031h,0a1h,0d2h,08eh,008h	; 4183  .....D.I.*.1....
	defb 0b0h,0a5h,0c5h,055h,088h,003h,081h,0ffh,08eh,000h,0b0h,055h,0c2h,0aah,095h,055h	; 4193  ...U.......U...U
	defb 0aeh,020h,043h,010h,0a3h,0c0h,00ch,030h,030h,08ch,045h,043h,08ah,0a0h,095h,050h	; 41a3  . C....00.EC...P
	defb 02ah,0a0h,055h,040h,02ah,0a0h,015h,040h,08ah,0a0h,045h,050h,02ah,0a0h,005h,040h	; 41b3  *.U@*..@..EP*..@
	defb 0aah,0aah,055h,025h,0aah,04ah,054h,054h,0a8h,088h,051h,001h,0a7h,0ffh,052h,003h	; 41c3  ..U%.JTT..Q...R.
	defb 0a9h,029h,054h,094h,0aah,08ah,054h,055h,0aah,04ah,055h,025h,0aah,0a8h,055h,023h	; 41d3  .)T...TU.JU%..U#
	defb 0aah,0ach,054h,031h,0aah,0c2h,054h,031h,0aah,08ch,055h,042h,0aah,0a9h,055h,054h	; 41e3  ..T1..T1..UB..UT
	defb 0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h,0aah,0aah,055h,055h	; 41f3  ..UU..UU..UU..UU
	defb 0aeh,020h,043h,010h,0a3h,0c8h,00ch,014h,030h,0aah,045h,055h,08ah,0aah,095h,055h	; 4203  . C.....0.EU...U
	defb 02ah,0aah,055h,055h,02ah,0aah,015h,055h,08ah,0aah,055h,055h,00ah,0aah,055h,055h	; 4213  *.UU*..U..UU..UU

; ----------------------------------------------------------------------
; DATOS losetas: 148, de cuatro caracteres
;   0x4223..0x4473  (592 bytes)
DATA_losetas:
	defb 06eh,06eh,075h,075h,057h,058h,018h,06fh,059h,05ah,070h,019h,012h,011h,069h,06ah	; 4223  nnuuWX.oYZp...ij
	defb 013h,014h,069h,06ah,011h,012h,06ch,06dh,053h,054h,000h,010h,077h,061h,007h,046h	; 4233  ..ij..lmST..wa.F
	defb 064h,077h,001h,001h,05fh,077h,043h,006h,000h,049h,01ah,009h,048h,000h,008h,000h	; 4243  dw.._wC..I..H...
	defb 065h,066h,049h,048h,009h,008h,000h,010h,01bh,01ch,01dh,01eh,00fh,00eh,009h,008h	; 4253  efIH............
	defb 000h,000h,000h,000h,05bh,00bh,078h,00bh,043h,00ch,04eh,01fh,00ah,079h,00ah,05ch	; 4263  ....[.x.C.N..y.\
	defb 00dh,046h,020h,050h,043h,00ch,048h,000h,00dh,046h,010h,049h,04ah,010h,04eh,01fh	; 4273  .F PC.H..F.IJ.N.
	defb 000h,04ch,020h,050h,03bh,061h,00ah,05ch,061h,075h,03bh,061h,03ch,061h,009h,03bh	; 4283  .L P;a.\au;a<a.;
	defb 05bh,00bh,07ah,03dh,00ah,079h,040h,07bh,075h,078h,075h,05bh,079h,075h,05ch,075h	; 4293  [.z=.y@{uxu[yu\u
	defb 075h,05fh,051h,053h,00fh,004h,009h,071h,005h,003h,056h,072h,002h,00eh,073h,008h	; 42a3  u_QS...q..Vr..s.
	defb 054h,053h,000h,000h,002h,00eh,07ch,00bh,00fh,004h,00ah,07eh,005h,003h,07fh,05dh	; 42b3  TS....|....~...]
	defb 080h,021h,063h,082h,005h,081h,07fh,062h,075h,075h,075h,075h,07ah,03eh,075h,063h	; 42c3  .!c....buuuuz>uc
	defb 041h,07bh,062h,075h,003h,017h,06bh,076h,016h,005h,074h,05eh,03ah,008h,008h,000h	; 42d3  A{bu..kv..t^:...
	defb 000h,00fh,01ah,009h,00eh,01ah,008h,000h,00eh,000h,03dh,00eh,03fh,022h,07dh,085h	; 42e3  ..........=.?"}.
	defb 022h,023h,085h,086h,024h,025h,026h,027h,022h,042h,086h,083h,075h,07ah,075h,075h	; 42f3  "#..$%&'"B..uzuu
	defb 07bh,075h,075h,075h,07ah,03fh,075h,07dh,042h,07bh,083h,075h,078h,00bh,05bh,098h	; 4303  {uuuz?u}B{.ux.[.
	defb 05bh,09ch,05bh,0a0h,09dh,09eh,0a1h,0a2h,000h,000h,099h,09ah,00ah,05ch,09bh,068h	; 4313  [.[..........\.h
	defb 09fh,067h,0a3h,079h,011h,087h,06ah,045h,064h,048h,001h,008h,088h,012h,047h,069h	; 4323  .g.y..jEdH....Gi
	defb 049h,064h,009h,001h,015h,015h,028h,029h,015h,015h,029h,02ah,000h,01ah,00eh,000h	; 4333  Id....()..)*....
	defb 008h,000h,000h,000h,000h,009h,000h,000h,000h,000h,000h,00fh,00eh,000h,008h,01ah	; 4343  ................
	defb 01ah,00fh,000h,009h,054h,055h,000h,009h,051h,053h,008h,000h,024h,02bh,026h,02ch	; 4353  ....TU..QS..$+&,
	defb 02bh,025h,02ch,027h,024h,01ch,026h,01eh,060h,000h,000h,000h,075h,05fh,05fh,03ah	; 4363  +%,'$.&.`...u__:
	defb 05fh,039h,078h,00bh,009h,03bh,01ah,009h,03ch,061h,00ah,05ch,000h,089h,01ah,000h	; 4373  _9x..;..<a.\....
	defb 075h,075h,075h,05fh,075h,075h,061h,075h,075h,075h,061h,05fh,075h,043h,05fh,048h	; 4383  uuu_uuauuua_uC_H
	defb 046h,075h,049h,061h,07bh,07ah,075h,075h,05fh,03ah,05bh,00bh,05fh,03ah,03ah,008h	; 4393  FuIa{zuu_:[._::.
	defb 041h,07bh,062h,05fh,061h,075h,054h,055h,02dh,02eh,000h,02fh,024h,025h,033h,034h	; 43a3  A{b_auTU-../$%34
	defb 000h,000h,030h,000h,031h,000h,000h,010h,01dh,02ch,000h,000h,08dh,08eh,08fh,097h	; 43b3  ..0.1....,......
	defb 096h,075h,094h,095h,096h,075h,061h,075h,075h,092h,075h,093h,091h,075h,075h,090h	; 43c3  .u...uauu.u..uu.
	defb 075h,090h,091h,075h,075h,091h,095h,075h,090h,092h,075h,05fh,090h,075h,061h,05fh	; 43d3  u..uu..u..u_.ua_
	defb 07bh,07ah,094h,091h,030h,000h,034h,030h,000h,035h,035h,034h,036h,034h,000h,036h	; 43e3  {z..0.40.55464.6
	defb 033h,034h,033h,034h,034h,032h,034h,032h,02bh,02bh,034h,034h,034h,034h,02ch,02ch	; 43f3  34344242++4444,,
	defb 08ah,08bh,086h,085h,08ch,023h,086h,085h,051h,055h,008h,009h,064h,051h,001h,008h	; 4403  .....#..QU..dQ..
	defb 055h,064h,009h,001h,084h,044h,008h,04bh,034h,034h,034h,034h,000h,01ah,024h,025h	; 4413  Ud...D.K4444..$%
	defb 026h,027h,000h,000h,034h,027h,031h,000h,044h,010h,04bh,000h,035h,037h,026h,038h	; 4423  &'..4'1.D.K.57&8
	defb 037h,030h,038h,031h,07ah,03eh,061h,063h,061h,05fh,054h,053h,036h,032h,035h,032h	; 4433  7081z>aca_TS6252
	defb 037h,037h,034h,034h,015h,015h,028h,02ah,096h,092h,094h,093h,093h,078h,051h,052h	; 4443  7744..(*.....xQR
	defb 00bh,000h,099h,09ah,008h,0a4h,000h,0a5h,07ah,03dh,051h,052h,00eh,000h,099h,09ah	; 4453  ........z=QR....
	defb 009h,054h,000h,000h,053h,008h,000h,000h,09fh,067h,0a6h,03bh,000h,00fh,00eh,009h	; 4463  .T..S....g.;....

; ----------------------------------------------------------------------
; DATOS hoyo_de_ahora: Su cabecera
;   0x4473..0x4475  (2 bytes)
DATA_hoyo_de_ahora:
	defb 087h,044h	; 4473

; ----------------------------------------------------------------------
; DATOS hoyos: La cabecera de cada uno
;   0x4475..0x4487  (18 bytes)
DATA_hoyos:
	defb 087h,044h,01fh,045h,0a9h,044h,049h,045h,0d3h,044h,083h,045h,0c5h,045h,0f5h,044h	; 4475  .D.E.DIE.D.E.E.D
	defb 0ffh,045h	; 4485

; ----------------------------------------------------------------------
; DATOS hoyo_1: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x4487..0x44a9  (34 bytes)
DATA_hoyo_1:
	defb 031h,046h,0f0h,000h,032h,000h,038h,000h,058h,000h,0b0h,001h,040h,000h,048h,000h	; 4487  1F..2.8.X...@.H.
	defb 060h,001h,088h,001h,0a8h,001h,030h,001h,010h,001h,050h,000h,0c8h,001h,060h,000h	; 4497  `.....0...P...`.
	defb 0b8h,001h	; 44a7

; ----------------------------------------------------------------------
; DATOS hoyo_3: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x44a9..0x44d3  (42 bytes)
DATA_hoyo_3:
	defb 031h,047h,038h,001h,032h,000h,058h,000h,040h,000h,0a0h,001h,058h,000h,020h,000h	; 44a9  1G8.2.X.@...X. .
	defb 068h,001h,0a0h,001h,0e8h,001h,000h,002h,014h,002h,050h,000h,0c8h,001h,060h,000h	; 44b9  h.........P...`.
	defb 0b8h,001h,0b0h,000h,0e8h,001h,0c0h,000h,0d8h,001h	; 44c9  ..........

; ----------------------------------------------------------------------
; DATOS hoyo_5: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x44d3..0x44f5  (34 bytes)
DATA_hoyo_5:
	defb 071h,048h,068h,000h,032h,000h,028h,000h,048h,000h,0b8h,001h,050h,000h,050h,000h	; 44d3  qHh.2.(.H...P.P.
	defb 048h,002h,0b8h,001h,048h,002h,000h,002h,014h,001h,0b0h,001h,068h,001h,0c0h,001h	; 44e3  H...H.......h...
	defb 058h,001h	; 44f3

; ----------------------------------------------------------------------
; DATOS hoyo_8: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x44f5..0x451f  (42 bytes)
DATA_hoyo_8:
	defb 0b1h,049h,0e0h,000h,032h,000h,048h,000h,050h,000h,0b0h,001h,080h,000h,038h,000h	; 44f5  .I..2.H.P.....8.
	defb 0d8h,001h,0b8h,001h,000h,002h,030h,001h,012h,002h,050h,000h,048h,001h,060h,000h	; 4505  ......0...P.H.`.
	defb 038h,001h,050h,000h,048h,001h,070h,001h,008h,001h	; 4515  8.P.H.p...

; ----------------------------------------------------------------------
; DATOS hoyo_2: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x451f..0x4549  (42 bytes)
DATA_hoyo_2:
	defb 0d1h,04ah,038h,001h,032h,000h,050h,000h,048h,000h,0a8h,001h,05ah,000h,050h,000h	; 451f  .J8.2.P.H...Z.P.
	defb 0a0h,003h,078h,001h,0c2h,003h,000h,003h,020h,002h,0d0h,000h,0e8h,000h,0e0h,000h	; 452f  ..x..... .......
	defb 0d8h,000h,070h,000h,068h,002h,078h,000h,058h,002h	; 453f  ..p.h.x.X.

; ----------------------------------------------------------------------
; DATOS hoyo_4: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x4549..0x4583  (58 bytes)
DATA_hoyo_4:
	defb 0d1h,04ch,0d8h,000h,032h,000h,040h,000h,060h,000h,098h,001h,060h,000h,088h,000h	; 4549  .L..2.@.`...`...
	defb 090h,005h,098h,001h,090h,005h,000h,005h,030h,004h,030h,001h,0e8h,000h,040h,001h	; 4559  ........0.0...@.
	defb 0d8h,000h,050h,000h,011h,002h,060h,000h,0f8h,001h,050h,000h,068h,005h,060h,000h	; 4569  ..P...`...P.h.`.
	defb 058h,005h,0b0h,001h,068h,005h,0c0h,001h,058h,005h	; 4579  X...h...X.

; ----------------------------------------------------------------------
; DATOS hoyo_6: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x4583..0x45c5  (66 bytes)
DATA_hoyo_6:
	defb 0d1h,04fh,0f8h,000h,032h,000h,020h,000h,058h,000h,0a8h,001h,060h,000h,060h,000h	; 4583  .O..2. .X...`.`.
	defb 0b8h,007h,058h,001h,0a0h,007h,000h,006h,040h,005h,050h,000h,088h,002h,060h,000h	; 4593  ..X.....@.P...`.
	defb 078h,002h,0b0h,001h,048h,003h,0c0h,001h,038h,003h,070h,000h,008h,005h,080h,000h	; 45a3  x...H...8.p.....
	defb 0f8h,004h,070h,000h,028h,006h,080h,000h,018h,006h,0b0h,001h,0e8h,006h,0c0h,001h	; 45b3  ..p.(...........
	defb 0d8h,006h	; 45c3

; ----------------------------------------------------------------------
; DATOS hoyo_7: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x45c5..0x45ff  (58 bytes)
DATA_hoyo_7:
	defb 0d1h,053h,098h,000h,032h,000h,030h,000h,040h,000h,0a0h,001h,040h,000h,038h,000h	; 45c5  .S..2.0.@...@.8.
	defb 0a8h,003h,0a0h,001h,038h,003h,000h,003h,020h,004h,050h,000h,0a8h,000h,060h,000h	; 45d5  ....8... .P...`.
	defb 098h,000h,0b0h,001h,088h,002h,0c0h,001h,078h,002h,010h,001h,0a8h,002h,020h,001h	; 45e5  ........x..... .
	defb 098h,002h,0b0h,001h,0c8h,003h,0c0h,001h,0b8h,003h	; 45f5  ..........

; ----------------------------------------------------------------------
; DATOS hoyo_9: Mapa, entrada, cuatro esquinas, tiempo, alto y telaranias
;   0x45ff..0x4631  (50 bytes)
DATA_hoyo_9:
	defb 0d1h,055h,058h,001h,032h,000h,050h,000h,050h,000h,090h,001h,050h,000h,038h,000h	; 45ff  .UX.2.P.P...P.8.
	defb 0a8h,003h,0a8h,001h,0b0h,003h,000h,003h,020h,003h,0b0h,001h,0c8h,000h,0c0h,001h	; 460f  ........ .......
	defb 0b8h,000h,090h,000h,068h,002h,0a0h,000h,058h,002h,0d0h,001h,088h,002h,0e0h,001h	; 461f  ....h...X.......
	defb 078h,002h	; 462f

; ----------------------------------------------------------------------
; DATOS mapa_1: 16 losetas por fila, 16 filas
;   0x4631..0x4731  (256 bytes)
DATA_mapa_1:
	defb 003h,003h,004h,002h,000h,001h,041h,045h,046h,043h,003h,004h,003h,005h,002h,000h	; 4631  ......AEFC......
	defb 053h,008h,007h,009h,07ah,00ch,042h,010h,010h,044h,007h,009h,07bh,006h,07ch,01ah	; 4641  S...z.B..D..{.|.
	defb 01ch,047h,00ah,00bh,00eh,00dh,00fh,035h,026h,025h,00ah,00bh,010h,010h,00fh,014h	; 4651  .G.....5&%......
	defb 054h,082h,010h,04ch,02eh,025h,010h,00fh,014h,028h,02dh,04bh,072h,084h,026h,029h	; 4661  T..L.%...(-Kr.&)
	defb 012h,062h,00fh,010h,014h,028h,02dh,04bh,016h,05ah,015h,083h,081h,035h,014h,068h	; 4671  .b...(-K.Z...5.h
	defb 02bh,025h,051h,010h,016h,06fh,015h,010h,049h,024h,048h,010h,04ch,02eh,02ch,067h	; 4681  +%Q..o..I$H.L.,g
	defb 06eh,015h,00fh,00eh,018h,070h,017h,010h,010h,062h,010h,035h,010h,014h,068h,058h	; 4691  n....p...b.5..hX
	defb 054h,052h,04ch,02eh,029h,06eh,015h,010h,04ch,02eh,025h,010h,010h,016h,069h,037h	; 46a1  TRL.)n..L.%...i7
	defb 012h,010h,035h,016h,069h,054h,052h,07fh,010h,055h,07dh,072h,071h,049h,019h,06ch	; 46b1  ..5.iTR..U}rqI.l
	defb 028h,02dh,04bh,049h,019h,012h,072h,07eh,071h,07fh,010h,066h,073h,050h,016h,069h	; 46c1  (-KI..r~q..fsP.i
	defb 06ah,012h,00fh,010h,016h,015h,073h,077h,081h,080h,035h,00eh,010h,010h,049h,019h	; 46d1  j.....sw..5...I.
	defb 059h,01ch,047h,00fh,049h,048h,063h,064h,021h,022h,023h,010h,030h,02eh,027h,02ch	; 46e1  Y.G.IHcd!"#.0.',
	defb 038h,05bh,048h,026h,025h,010h,066h,065h,010h,00dh,00fh,010h,010h,016h,069h,058h	; 46f1  8[H&%.fe......iX
	defb 067h,03bh,03eh,03fh,02bh,027h,025h,010h,062h,010h,010h,00eh,010h,057h,056h,037h	; 4701  g;>?+'%.b....WV7
	defb 06ch,03ch,03dh,040h,053h,07ah,02fh,010h,010h,00fh,030h,02eh,025h,010h,013h,067h	; 4711  l<=@Sz/...0.%..g
	defb 059h,039h,034h,03ah,039h,034h,034h,034h,078h,034h,034h,03ah,039h,034h,03ah,058h	; 4721  Y94:9444x44:94:X

; ----------------------------------------------------------------------
; DATOS mapa_3: 16 losetas por fila, 20 filas
;   0x4731..0x4871  (320 bytes)
DATA_mapa_3:
	defb 002h,000h,001h,003h,005h,002h,000h,001h,041h,045h,046h,043h,003h,004h,003h,003h	; 4731  ........AEFC....
	defb 02ah,058h,020h,07bh,006h,07ch,01ah,053h,042h,010h,010h,044h,007h,009h,01ah,02ah	; 4741  *X {.|.SB..D...*
	defb 058h,05fh,048h,072h,071h,07fh,016h,085h,02dh,031h,010h,010h,00ah,00bh,014h,068h	; 4751  X_Hrq...-1.....h
	defb 05eh,048h,083h,077h,081h,087h,049h,04dh,02fh,07fh,07fh,035h,010h,062h,016h,069h	; 4761  ^H.w..IM/..5.b.i
	defb 012h,035h,030h,02eh,025h,080h,010h,00eh,083h,07eh,075h,021h,022h,023h,049h,019h	; 4771  .50.%....~u!"#I.
	defb 012h,010h,00eh,055h,02fh,062h,026h,02dh,031h,074h,07eh,071h,00dh,010h,026h,02ch	; 4781  ...U/b&-1t~q..&,
	defb 02bh,025h,072h,084h,00eh,010h,014h,012h,072h,07eh,07eh,07eh,084h,026h,02ch,06ch	; 4791  +%r.....r~~~.&,l
	defb 053h,02fh,073h,071h,030h,02eh,029h,011h,073h,077h,07eh,081h,035h,016h,069h,067h	; 47a1  S/sq0.).sw~.5.ig
	defb 02bh,02dh,031h,073h,084h,014h,08ah,028h,025h,00eh,074h,071h,010h,057h,01bh,059h	; 47b1  +-1s...(%.tq.W.Y
	defb 058h,015h,063h,064h,026h,02ch,02ah,06bh,02bh,025h,073h,081h,063h,064h,049h,019h	; 47c1  X.cd&,*k+%s.cdI.
	defb 054h,082h,066h,065h,055h,007h,067h,058h,020h,02fh,07fh,010h,066h,065h,026h,02ch	; 47d1  T.feU.gX /..fe&,
	defb 012h,062h,083h,084h,010h,00ah,086h,04eh,048h,072h,075h,026h,027h,025h,016h,069h	; 47e1  .b.....NHru&'%.i
	defb 028h,025h,010h,026h,02dh,031h,062h,010h,083h,077h,081h,016h,06fh,015h,049h,05ch	; 47f1  (%.&-1b..w..o.I\
	defb 06dh,03bh,03eh,03fh,012h,030h,02eh,02dh,031h,072h,071h,049h,024h,048h,00eh,014h	; 4801  m;>?.0.-1rqI$H..
	defb 067h,03ch,03dh,040h,03bh,03eh,03fh,02bh,025h,073h,07eh,088h,071h,030h,02eh,029h	; 4811  g<=@;>?+%s~.q0.)
	defb 053h,02fh,07fh,014h,03ch,03dh,040h,06ah,012h,072h,081h,073h,077h,084h,016h,059h	; 4821  S/..<=@j.r.sw..Y
	defb 02bh,025h,087h,016h,015h,010h,016h,06fh,015h,087h,030h,02eh,025h,010h,057h,056h	; 4831  +%.....o..0.%.WV
	defb 06eh,015h,080h,049h,048h,051h,049h,024h,048h,080h,00fh,055h,07dh,062h,026h,02ch	; 4841  n..IHQI$H..U}b&,
	defb 037h,017h,010h,062h,010h,04fh,050h,010h,00fh,010h,035h,062h,010h,010h,013h,06dh	; 4851  7..b.OP...5b...m
	defb 02ah,039h,034h,034h,078h,079h,034h,034h,034h,034h,034h,034h,078h,034h,03ah,02ah	; 4861  *944xy444444x4:*

; ----------------------------------------------------------------------
; DATOS mapa_5: 16 losetas por fila, 20 filas
;   0x4871..0x49b1  (320 bytes)
DATA_mapa_5:
	defb 003h,003h,041h,089h,043h,004h,002h,000h,000h,001h,041h,045h,046h,043h,004h,003h	; 4871  ..A.C.....AEFC..
	defb 058h,020h,042h,010h,044h,00ch,008h,01ah,053h,008h,042h,07fh,010h,044h,061h,059h	; 4881  X B.D...S.B..DaY
	defb 05eh,048h,072h,088h,071h,00dh,00eh,014h,011h,010h,072h,07eh,084h,010h,049h,019h	; 4891  ^Hr.q.....r~..I.
	defb 02bh,025h,073h,07eh,07eh,088h,084h,013h,012h,083h,077h,07eh,071h,07fh,04ah,01dh	; 48a1  +%s~~.....w~q.J.
	defb 02ah,02bh,025h,074h,07eh,081h,026h,029h,028h,02dh,04bh,073h,07eh,081h,057h,056h	; 48b1  *+%t~.&)(-Ks~.WV
	defb 06bh,058h,015h,066h,080h,035h,016h,069h,067h,02bh,02dh,04bh,073h,088h,084h,014h	; 48c1  kX.f.5.ig+-Ks...
	defb 053h,04eh,048h,04ch,02eh,025h,049h,04dh,086h,086h,02fh,072h,088h,075h,026h,029h	; 48d1  SNHL.%IM../r.u&)
	defb 012h,083h,084h,010h,055h,07dh,07fh,062h,010h,083h,084h,073h,077h,081h,014h,068h	; 48e1  ....U}.b...sw..h
	defb 028h,02dh,04bh,010h,063h,064h,087h,072h,071h,07fh,04ch,02eh,025h,035h,016h,069h	; 48f1  (-K.cd.rq.L.%5.i
	defb 06eh,015h,072h,071h,066h,065h,080h,073h,07eh,081h,04ah,01dh,01ch,047h,018h,038h	; 4901  n.rqfe.s~.J..G.8
	defb 054h,052h,074h,081h,062h,04ch,02eh,025h,073h,071h,057h,01bh,08bh,08ch,03fh,06ch	; 4911  TRt.bL.%sqW...?l
	defb 01ch,047h,080h,07fh,026h,027h,060h,015h,010h,074h,084h,049h,08dh,03dh,040h,02ah	; 4921  .G..&'`..t.I.=@*
	defb 054h,082h,072h,081h,016h,06fh,05fh,048h,07fh,073h,071h,010h,062h,010h,016h,069h	; 4931  T.r..o_H.sq.b..i
	defb 011h,083h,07eh,071h,049h,024h,048h,072h,081h,035h,087h,04ch,02eh,025h,049h,019h	; 4941  ..~qI$Hr.5.L.%I.
	defb 028h,025h,073h,077h,084h,072h,088h,07eh,084h,00eh,073h,084h,090h,091h,00eh,014h	; 4951  (%sw.r.~..s.....
	defb 02ah,02bh,02dh,04bh,072h,07eh,07eh,081h,04ch,02eh,027h,025h,062h,07fh,026h,029h	; 4961  *+-Kr~~.L.'%b.&)
	defb 06bh,06eh,015h,083h,07eh,07eh,07eh,084h,010h,014h,08ah,012h,010h,087h,016h,059h	; 4971  kn..~~~........Y
	defb 02ah,054h,082h,00eh,073h,081h,080h,010h,026h,02ch,053h,02fh,083h,075h,057h,056h	; 4981  *T..s...&,S/.uWV
	defb 06bh,01ch,047h,010h,010h,062h,035h,010h,014h,068h,02bh,027h,025h,073h,084h,014h	; 4991  k.G..b5..h+'%s..
	defb 02ah,037h,033h,034h,078h,034h,079h,034h,03ah,06ch,067h,06dh,039h,034h,034h,03ah	; 49a1  *734x4y4:lgm944:

; ----------------------------------------------------------------------
; DATOS mapa_8: 16 losetas por fila, 18 filas
;   0x49b1..0x4ad1  (288 bytes)
DATA_mapa_8:
	defb 003h,004h,002h,000h,001h,041h,045h,046h,043h,003h,004h,003h,002h,001h,003h,003h	; 49b1  .....AEFC.......
	defb 02ah,02ah,058h,020h,00ch,042h,010h,010h,044h,00ch,007h,009h,061h,059h,02ah,02ah	; 49c1  **X .B..D...aY**
	defb 06ch,053h,04eh,048h,00dh,083h,071h,072h,071h,00dh,00ah,00bh,049h,04dh,01ah,067h	; 49d1  lSNH..qrq...IM.g
	defb 053h,02fh,063h,064h,026h,025h,073h,07eh,07eh,071h,021h,022h,023h,07fh,055h,01ah	; 49e1  S/cd&%s~~q!"#.U.
	defb 01ch,047h,066h,065h,014h,011h,072h,07eh,077h,081h,035h,00dh,07fh,087h,04ah,01dh	; 49f1  .Gfe..r~w.5...J.
	defb 05eh,048h,07fh,026h,060h,015h,073h,075h,026h,02dh,04bh,072h,077h,081h,049h,019h	; 4a01  ^H.&`.su&-Krw.I.
	defb 028h,025h,087h,055h,04eh,048h,072h,081h,016h,085h,025h,080h,026h,02dh,04bh,014h	; 4a11  (%.UNHr...%.&-K.
	defb 06ah,012h,073h,084h,00fh,083h,07eh,071h,057h,01bh,08eh,08fh,03fh,012h,04ah,01dh	; 4a21  j.s...~qW...?.J.
	defb 06bh,01ch,093h,02eh,027h,025h,073h,081h,07fh,049h,08dh,03dh,092h,015h,057h,056h	; 4a31  k...'%s..I.=..WV
	defb 058h,08bh,08ch,03fh,06dh,02bh,025h,072h,07eh,088h,071h,035h,049h,048h,00eh,014h	; 4a41  X..?m+%r~.q5IH..
	defb 05eh,08dh,03dh,092h,06fh,020h,07dh,073h,081h,073h,077h,088h,071h,04ch,02eh,02ch	; 4a51  ^.=.o }s.sw.qL.,
	defb 012h,00fh,062h,049h,024h,048h,07fh,04ch,02eh,025h,07fh,073h,077h,084h,016h,069h	; 4a61  ..bI$H.L.%.sw..i
	defb 028h,02dh,04bh,072h,071h,072h,081h,07fh,014h,011h,080h,026h,02dh,04bh,049h,019h	; 4a71  (-Krqr.....&-KI.
	defb 06eh,015h,072h,07eh,081h,080h,072h,081h,016h,085h,027h,060h,015h,062h,026h,029h	; 4a81  n.r~..r...'`.b&)
	defb 054h,082h,074h,081h,026h,025h,074h,071h,057h,056h,053h,04eh,048h,07fh,014h,068h	; 4a91  T.t.&%tqWVSNH..h
	defb 01ch,047h,080h,026h,029h,012h,073h,077h,071h,016h,085h,027h,025h,087h,016h,069h	; 4aa1  .G.&).swq..'%..i
	defb 05eh,048h,00eh,014h,068h,02bh,027h,025h,073h,084h,019h,067h,011h,080h,049h,019h	; 4ab1  ^H..h+'%s..g..I.
	defb 02bh,027h,027h,029h,06dh,067h,06bh,02bh,027h,027h,02ch,02ah,02bh,027h,027h,029h	; 4ac1  +'')mgk+'',*+'')

; ----------------------------------------------------------------------
; DATOS mapa_2: 16 losetas por fila, 32 filas
;   0x4ad1..0x4cd1  (512 bytes)
DATA_mapa_2:
	defb 004h,002h,001h,003h,005h,002h,000h,001h,041h,045h,046h,043h,003h,004h,003h,002h	; 4ad1  ........AEFC....
	defb 02ah,058h,020h,07bh,006h,07ch,01ah,053h,042h,010h,010h,044h,00ch,061h,059h,02ah	; 4ae1  *X {.|.SB..D.aY*
	defb 058h,05fh,048h,072h,071h,07fh,016h,085h,02dh,031h,07fh,010h,00dh,049h,04dh,01ah	; 4af1  X_Hrq...-1...IM.
	defb 05eh,048h,083h,077h,081h,087h,049h,04dh,02fh,072h,07eh,071h,072h,071h,04ah,01dh	; 4b01  ^H.w..IM/r~qrqJ.
	defb 012h,035h,083h,088h,084h,080h,010h,00eh,083h,081h,073h,07eh,07eh,081h,049h,019h	; 4b11  .5........s~~.I.
	defb 028h,02dh,031h,087h,026h,025h,035h,026h,027h,025h,072h,077h,081h,04ch,02eh,029h	; 4b21  (-1.&%5&'%rw.L.)
	defb 06eh,015h,072h,081h,016h,08eh,08fh,03fh,06ah,012h,087h,026h,02dh,04bh,016h,069h	; 4b31  n.r....?j..&-K.i
	defb 05eh,048h,073h,071h,049h,08dh,03dh,092h,06fh,015h,080h,014h,012h,062h,049h,019h	; 4b41  ^HsqI.=.o....bI.
	defb 01ch,047h,072h,077h,084h,083h,071h,049h,024h,048h,07fh,016h,085h,027h,027h,02ch	; 4b51  .Grw..qI$H...'',
	defb 05eh,048h,080h,04ch,02eh,025h,074h,071h,072h,088h,081h,057h,01bh,059h,067h,06ah	; 4b61  ^H.L.%tqr..W.Ygj
	defb 028h,02dh,031h,07fh,014h,012h,073h,081h,073h,081h,072h,071h,049h,04dh,061h,059h	; 4b71  (-1...s.s.rqIMaY
	defb 06eh,015h,072h,075h,016h,085h,027h,02dh,031h,00eh,073h,07eh,088h,071h,057h,056h	; 4b81  n.ru..'-1.s~.qWV
	defb 054h,052h,073h,081h,049h,05ch,06ch,02bh,027h,025h,072h,07eh,077h,077h,084h,014h	; 4b91  TRs.I\l+'%r~ww..
	defb 01ch,047h,07fh,030h,02eh,02ch,067h,06bh,06eh,015h,073h,081h,026h,02dh,031h,013h	; 4ba1  .G.0.,gkn.s.&-1.
	defb 054h,082h,073h,071h,016h,06fh,06fh,020h,04eh,048h,072h,071h,055h,07dh,04ah,01dh	; 4bb1  T.sq.oo NHrqU}J.
	defb 02bh,02dh,031h,080h,049h,024h,024h,048h,072h,088h,07eh,081h,072h,071h,049h,019h	; 4bc1  +-1.I$$Hr.~.rqI.
	defb 06bh,02bh,025h,062h,010h,00fh,083h,071h,073h,07eh,081h,072h,07eh,081h,026h,02ch	; 4bd1  k+%b...qs~.r~.&,
	defb 067h,06ah,012h,010h,026h,027h,025h,073h,084h,080h,072h,07eh,07eh,084h,016h,059h	; 4be1  gj..&'%s..r~~..Y
	defb 06ch,058h,08eh,08fh,03fh,06bh,02bh,027h,02dh,031h,073h,07eh,075h,010h,057h,056h	; 4bf1  lX..?k+'-1s~u.WV
	defb 053h,04eh,08dh,03dh,092h,059h,06dh,06eh,015h,07fh,072h,077h,081h,00eh,026h,02ch	; 4c01  SN.=.Ymn..rw..&,
	defb 01ch,047h,07fh,00eh,049h,04dh,086h,04eh,048h,074h,075h,030h,02eh,027h,02ch,06bh	; 4c11  .G..IM.NHtu0.',k
	defb 054h,082h,074h,071h,083h,084h,062h,07fh,083h,081h,073h,071h,016h,069h,06ch,02ah	; 4c21  T.tq..b...sq.il*
	defb 012h,072h,07eh,075h,030h,02eh,025h,080h,026h,025h,072h,075h,049h,04dh,061h,059h	; 4c31  .r~u0.%.&%ruIMaY
	defb 012h,073h,077h,07eh,071h,016h,085h,027h,02ch,012h,073h,077h,084h,07fh,049h,019h	; 4c41  .sw~q..',.sw..I.
	defb 028h,02dh,031h,074h,081h,049h,019h,02ah,06eh,015h,021h,022h,023h,087h,04ah,01dh	; 4c51  (-1t.I.*n.!"#.J.
	defb 06ah,012h,072h,07eh,071h,026h,060h,020h,04eh,048h,07fh,00dh,072h,075h,018h,038h	; 4c61  j.r~q&` NH..ru.8
	defb 06eh,015h,074h,07eh,075h,055h,04eh,048h,072h,088h,07eh,084h,073h,081h,014h,068h	; 4c71  n.t~uUNHr.~.s..h
	defb 054h,052h,073h,07eh,07eh,084h,010h,083h,081h,073h,075h,030h,02eh,027h,02ch,06ch	; 4c81  TRs~~....su0.',l
	defb 01ch,047h,072h,07eh,081h,026h,027h,02dh,031h,072h,07eh,071h,016h,069h,067h,06dh	; 4c91  .Gr~.&'-1r~q.igm
	defb 037h,017h,073h,075h,04ah,01dh,06ah,011h,083h,081h,074h,075h,049h,04dh,061h,059h	; 4ca1  7.suJ.j...tuIMaY
	defb 067h,011h,062h,080h,049h,05ch,06bh,02bh,027h,025h,073h,077h,084h,062h,057h,056h	; 4cb1  g.b.I\k+'%sw.bWV
	defb 02ah,02bh,027h,027h,027h,02ch,06dh,06ch,067h,039h,034h,078h,034h,034h,034h,03ah	; 4cc1  *+''',mlg94x444:

; ----------------------------------------------------------------------
; DATOS mapa_4: 16 losetas por fila, 48 filas
;   0x4cd1..0x4fd1  (768 bytes)
DATA_mapa_4:
	defb 002h,000h,000h,001h,004h,041h,045h,046h,043h,003h,002h,000h,000h,001h,003h,004h	; 4cd1  .....AEFC.......
	defb 02ah,02ah,058h,020h,008h,042h,010h,010h,044h,01ah,053h,008h,061h,059h,02ah,02ah	; 4ce1  **X .B..D.S.aY**
	defb 06ch,053h,04eh,048h,062h,00eh,00fh,030h,02eh,060h,015h,07fh,049h,04dh,01ah,067h	; 4cf1  lSNHb..0.`..IM.g
	defb 053h,02fh,072h,071h,021h,022h,023h,07fh,055h,04eh,048h,074h,071h,035h,055h,01ah	; 4d01  S/rq!"#.UNHtq5U.
	defb 011h,083h,081h,073h,084h,00dh,072h,077h,084h,072h,084h,073h,077h,088h,084h,014h	; 4d11  ...s..rw.r.sw...
	defb 02bh,027h,02dh,031h,00eh,072h,081h,026h,025h,080h,026h,02dh,031h,087h,04ah,01dh	; 4d21  +'-1.r.&%.&-1.J.
	defb 06bh,06ah,011h,072h,088h,07eh,084h,016h,08eh,08fh,03fh,011h,072h,081h,049h,019h	; 4d31  kj.r.~....?.r.I.
	defb 02ah,06eh,015h,074h,077h,081h,035h,049h,08dh,03dh,092h,015h,087h,030h,02eh,02ch	; 4d41  *n.tw.5I.=...0.,
	defb 053h,04eh,048h,087h,026h,02dh,031h,072h,088h,071h,049h,048h,087h,04ah,01dh,02ah	; 4d51  SNH.&-1r.qIH.J.*
	defb 01ch,047h,072h,075h,016h,085h,025h,074h,081h,073h,084h,072h,081h,057h,056h,06bh	; 4d61  .Gru..%t.s.r.WVk
	defb 054h,082h,073h,081h,049h,019h,011h,087h,030h,02eh,025h,074h,071h,04ah,01dh,06ch	; 4d71  T.s.I...0.%tqJ.l
	defb 02bh,02dh,031h,030h,02eh,060h,015h,074h,071h,014h,011h,073h,081h,049h,04dh,01ah	; 4d81  +-10.`.tq..s.IM.
	defb 053h,02fh,072h,071h,016h,05fh,048h,073h,081h,013h,02bh,027h,025h,062h,04ah,01dh	; 4d91  S/rq._Hs..+'%bJ.
	defb 011h,083h,07eh,081h,049h,048h,07fh,030h,02eh,02ch,06ch,053h,02fh,035h,057h,056h	; 4da1  ..~.IH.0.,lS/5WV
	defb 02bh,025h,080h,026h,025h,083h,075h,04ah,01dh,058h,020h,02fh,07fh,030h,02eh,02ch	; 4db1  +%.&%.uJ.X /.0.,
	defb 058h,08eh,08fh,03fh,01ch,047h,087h,057h,056h,054h,052h,083h,07eh,084h,016h,069h	; 4dc1  X..?.G.WVTR.~..i
	defb 05eh,08dh,03dh,092h,05fh,048h,073h,084h,013h,028h,027h,025h,073h,071h,049h,019h	; 4dd1  ^.=._Hs..('%sqI.
	defb 01ch,047h,062h,049h,048h,010h,010h,026h,029h,067h,053h,02fh,072h,07eh,084h,014h	; 4de1  .GbIH..&)gS/r~..
	defb 054h,082h,072h,084h,07fh,063h,064h,016h,06fh,020h,02fh,072h,07eh,081h,062h,014h	; 4df1  T.r..cd.o /r~.b.
	defb 011h,083h,081h,072h,075h,066h,065h,049h,024h,048h,083h,07eh,081h,04ch,02eh,029h	; 4e01  ...rufeI$H.~.L.)
	defb 02bh,027h,025h,073h,081h,07fh,072h,071h,072h,088h,071h,080h,07fh,04ah,01dh,06bh	; 4e11  +'%s..rqr.q..J.k
	defb 02ah,06ch,011h,062h,083h,075h,073h,07eh,081h,073h,081h,072h,081h,018h,038h,02ah	; 4e21  *l.b.us~.s.r..8*
	defb 02ah,02ah,02bh,027h,025h,073h,071h,080h,026h,02dh,04bh,080h,062h,014h,068h,02ah	; 4e31  **+'%sq.&-K.b.h*
	defb 06ch,02ah,06bh,06ah,012h,083h,075h,026h,02ch,02bh,027h,027h,027h,02ch,067h,06ch	; 4e41  l*kj..u&,+''',gl
	defb 058h,059h,02ah,067h,02bh,025h,080h,055h,061h,020h,008h,061h,059h,06bh,02ah,06ah	; 4e51  XY*g+%.Ua .aYk*j
	defb 05eh,04dh,061h,06fh,020h,02fh,07fh,07fh,049h,048h,07fh,049h,04dh,061h,059h,06dh	; 4e61  ^Mao /..IH.IMaYm
	defb 012h,00fh,049h,024h,048h,072h,07eh,077h,084h,083h,081h,07fh,00fh,049h,04dh,01ah	; 4e71  ..I$Hr~w.....IM.
	defb 011h,062h,00eh,083h,088h,07eh,081h,026h,02dh,04bh,083h,077h,084h,07fh,04ah,01dh	; 4e81  .b...~.&-K.w..J.
	defb 028h,027h,02dh,04bh,073h,081h,07fh,016h,085h,027h,027h,025h,072h,075h,057h,056h	; 4e91  ('-Ks....''%ruWV
	defb 058h,020h,02fh,00eh,00fh,083h,081h,049h,04dh,061h,020h,02fh,074h,081h,04ah,01dh	; 4ea1  X /....IMa /t.J.
	defb 054h,052h,07fh,04ch,02eh,025h,072h,084h,010h,049h,048h,010h,080h,062h,049h,019h	; 4eb1  TR.L.%r..IH..bI.
	defb 011h,083h,077h,071h,055h,07dh,080h,072h,084h,07fh,063h,064h,00fh,04ch,02eh,02ch	; 4ec1  ..wqU}.r..cd.L.,
	defb 02bh,02dh,04bh,080h,062h,010h,083h,081h,035h,087h,066h,065h,04ch,02eh,02ch,06bh	; 4ed1  +-K.b...5.feL.,k
	defb 02ah,011h,04ch,02eh,027h,025h,07fh,010h,072h,075h,07fh,063h,064h,055h,061h,059h	; 4ee1  *.L.'%..ru.cdUaY
	defb 06bh,028h,027h,02ch,058h,015h,087h,010h,073h,081h,080h,066h,065h,07fh,049h,019h	; 4ef1  k(',X...s..fe.I.
	defb 02ah,067h,058h,020h,04eh,048h,074h,071h,026h,02dh,04bh,026h,025h,073h,071h,014h	; 4f01  *gX NHtq&-K&%sq.
	defb 058h,020h,04eh,048h,062h,083h,077h,075h,013h,02bh,027h,060h,015h,010h,080h,013h	; 4f11  X NHb.wu.+'`....
	defb 054h,052h,07fh,04ch,02eh,027h,025h,087h,016h,069h,06bh,054h,082h,07fh,026h,029h	; 4f21  TR.L.'%..ikT..&)
	defb 012h,083h,077h,071h,055h,086h,02fh,080h,057h,01bh,020h,02fh,072h,075h,016h,069h	; 4f31  ..wqU./.W. /ru.i
	defb 02bh,02dh,04bh,080h,00fh,07fh,00eh,010h,07fh,049h,048h,072h,07eh,081h,057h,056h	; 4f41  +-K......IHr~.WV
	defb 06ah,012h,07fh,010h,083h,081h,072h,084h,080h,07fh,083h,077h,081h,010h,04ah,01dh	; 4f51  j.....r....w..J.
	defb 06bh,011h,080h,026h,025h,083h,081h,072h,088h,081h,026h,027h,025h,062h,018h,038h	; 4f61  k..&%..r..&'%b.8
	defb 06dh,03bh,03eh,03fh,02bh,025h,072h,07eh,07eh,071h,016h,06fh,08eh,08fh,03fh,067h	; 4f71  m;>?+%r~~q.o..?g
	defb 06bh,03ch,03dh,092h,020h,02fh,074h,07eh,077h,081h,049h,024h,08dh,03dh,040h,02ah	; 4f81  k<=. /t~w.I$.=@*
	defb 06ah,012h,062h,049h,048h,072h,07eh,081h,07fh,00fh,083h,088h,071h,04ah,01dh,06ch	; 4f91  j.bIHr~.....qJ.l
	defb 06ch,02bh,027h,025h,083h,081h,080h,072h,081h,026h,025h,074h,075h,018h,038h,02ah	; 4fa1  l+'%...r.&%tu.8*
	defb 02ah,06bh,067h,02bh,027h,027h,025h,080h,062h,014h,011h,073h,081h,014h,068h,06bh	; 4fb1  *kg+''%.b..s..hk
	defb 02ah,02ah,06ch,02ah,06ch,06bh,028h,027h,027h,02ch,02bh,027h,027h,02ch,067h,02ah	; 4fc1  **l*lk('',+'',g*

; ----------------------------------------------------------------------
; DATOS mapa_6: 16 losetas por fila, 64 filas
;   0x4fd1..0x53d1  (1024 bytes)
DATA_mapa_6:
	defb 003h,003h,002h,001h,003h,004h,041h,045h,046h,043h,003h,002h,000h,000h,001h,003h	; 4fd1  ......AEFC......
	defb 053h,008h,007h,009h,01ah,053h,042h,010h,00fh,044h,01ah,053h,061h,059h,02ah,02ah	; 4fe1  S....SB..D.SaY**
	defb 012h,00eh,00ah,00bh,016h,085h,02dh,031h,010h,026h,060h,015h,049h,04dh,061h,059h	; 4ff1  ......-1.&`.IMaY
	defb 01ch,047h,083h,084h,049h,04dh,02fh,062h,07fh,055h,04eh,048h,07fh,00fh,057h,056h	; 5001  .G..IM/b.UNH..WV
	defb 05eh,048h,021h,022h,023h,072h,071h,083h,081h,010h,083h,071h,073h,084h,04ah,01dh	; 5011  ^H!"#rq....qs.J.
	defb 011h,083h,071h,00dh,072h,07eh,081h,07fh,026h,02dh,04bh,073h,084h,07fh,018h,038h	; 5021  ..q.r~..&-Ks...8
	defb 028h,025h,074h,084h,073h,081h,083h,081h,016h,085h,027h,025h,072h,081h,014h,068h	; 5031  (%t.s.....'%r..h
	defb 053h,02fh,087h,010h,04ch,02eh,025h,07fh,049h,05ch,06ah,012h,080h,062h,014h,068h	; 5041  S/..L.%.I\j..b.h
	defb 011h,072h,081h,026h,025h,014h,011h,073h,071h,014h,068h,028h,027h,027h,029h,06bh	; 5051  .r.&%..sq.h('')k
	defb 012h,074h,071h,014h,028h,029h,012h,00fh,087h,016h,069h,06bh,02ah,06ch,067h,06ch	; 5061  .tq.()....ik*lgl
	defb 012h,073h,081h,016h,069h,06bh,02bh,025h,087h,049h,04dh,07bh,07ch,061h,059h,02ah	; 5071  .s..ik+%.IM{|aY*
	defb 02bh,02dh,04bh,049h,04dh,061h,020h,02fh,074h,071h,072h,088h,084h,049h,04dh,01ah	; 5081  +-KIMa /tqr..IM.
	defb 053h,02fh,072h,088h,071h,049h,048h,072h,081h,073h,077h,081h,072h,084h,04ah,01dh	; 5091  S/r.qIHr.sw.r.J.
	defb 02bh,025h,074h,081h,073h,084h,083h,081h,04ch,02eh,02dh,04bh,087h,010h,018h,038h	; 50a1  +%t.s...L.-K...8
	defb 06ah,012h,080h,026h,027h,02dh,04bh,072h,084h,055h,02fh,072h,081h,04ah,01dh,02ah	; 50b1  j..&'-Kr.U/r.J.*
	defb 058h,015h,07fh,055h,086h,02fh,072h,081h,072h,084h,010h,080h,00fh,057h,056h,06bh	; 50c1  X..U./r.r....WVk
	defb 05eh,048h,074h,071h,072h,071h,080h,00eh,080h,010h,062h,010h,010h,026h,02ch,06ch	; 50d1  ^Htqrq....b..&,l
	defb 01ch,047h,073h,081h,073h,081h,00fh,010h,04ch,02eh,027h,025h,010h,013h,06bh,06dh	; 50e1  .Gs.s...L.'%..km
	defb 037h,017h,030h,02eh,02dh,031h,010h,010h,062h,014h,068h,011h,035h,055h,01ah,06ch	; 50f1  7.0.-1..b.h.5U.l
	defb 06bh,03bh,03eh,03fh,01ch,047h,00eh,00fh,026h,02ch,06ch,02bh,02dh,04bh,013h,06bh	; 5101  k;>?.G..&,l+-K.k
	defb 067h,03ch,03dh,040h,054h,052h,063h,064h,016h,06fh,06fh,020h,02fh,07fh,055h,01ah	; 5111  g<=@TRcd.oo /.U.
	defb 06ch,02bh,027h,060h,015h,035h,066h,065h,049h,024h,024h,048h,072h,081h,07fh,013h	; 5121  l+'`.5feI$$Hr...
	defb 058h,020h,008h,04eh,048h,026h,025h,010h,072h,084h,072h,088h,075h,00fh,080h,014h	; 5131  X .NH&%.r.r.u...
	defb 054h,052h,083h,071h,010h,055h,02fh,083h,081h,083h,077h,081h,073h,071h,026h,02ch	; 5141  TR.q.U/...w.sq&,
	defb 02bh,02dh,04bh,073h,084h,07fh,072h,084h,010h,04ch,02eh,027h,025h,080h,014h,068h	; 5151  +-Ks..r..L.'%..h
	defb 06ah,012h,083h,084h,072h,081h,087h,010h,026h,027h,02ch,058h,08eh,08fh,03fh,06dh	; 5161  j...r...&',X..?m
	defb 06bh,02bh,027h,025h,073h,084h,080h,062h,014h,068h,058h,05fh,08dh,03dh,040h,06bh	; 5171  k+'%s..b.hX_.=@k
	defb 02ah,06ch,067h,02bh,027h,025h,083h,084h,055h,086h,04eh,048h,07fh,04ah,01dh,06ch	; 5181  *lg+'%..U.NH.J.l
	defb 06dh,02ah,06ch,06bh,06dh,028h,02dh,031h,072h,084h,072h,088h,075h,057h,01bh,059h	; 5191  m*lkm(-1r.r.uW.Y
	defb 058h,020h,07bh,07ch,061h,020h,02fh,07fh,080h,072h,081h,073h,077h,071h,049h,019h	; 51a1  X {|a /..r.swqI.
	defb 054h,082h,083h,071h,049h,048h,072h,07eh,084h,080h,026h,027h,025h,074h,071h,013h	; 51b1  T..qIHr~..&'%tq.
	defb 01ch,047h,062h,074h,071h,083h,07eh,081h,030h,02eh,02ch,058h,015h,073h,081h,013h	; 51c1  .Gbtq.~.0.,X.s..
	defb 037h,017h,035h,073h,077h,084h,080h,083h,071h,055h,086h,04eh,048h,04ch,02eh,029h	; 51d1  7.5sw...qU.NHL.)
	defb 06bh,028h,027h,027h,02dh,031h,035h,07fh,073h,088h,084h,072h,071h,07fh,016h,069h	; 51e1  k(''-15.s..rq..i
	defb 02ah,053h,007h,009h,02fh,062h,072h,07eh,084h,080h,083h,07eh,081h,080h,049h,019h	; 51f1  *S../br~...~..I.
	defb 053h,02fh,00ah,00bh,072h,088h,07eh,075h,026h,02dh,04bh,080h,026h,02dh,031h,014h	; 5201  S/..r.~u&-K.&-1.
	defb 011h,010h,00eh,00fh,073h,081h,073h,081h,016h,085h,027h,027h,029h,012h,04ah,01dh	; 5211  ....s.s...'').J.
	defb 02bh,027h,02dh,031h,062h,083h,071h,00fh,049h,04dh,007h,009h,008h,02fh,049h,019h	; 5221  +'-1b.q.IM.../I.
	defb 02ah,06bh,01ch,047h,026h,025h,073h,084h,010h,07fh,00ah,00bh,07fh,083h,071h,014h	; 5231  *k.G&%s.......q.
	defb 06ch,058h,08bh,08ch,03fh,02bh,027h,025h,072h,081h,072h,071h,073h,084h,080h,013h	; 5241  lX..?+'%r.rqs...
	defb 053h,04eh,08dh,03dh,092h,059h,058h,015h,080h,072h,077h,07eh,071h,04ch,02eh,02ch	; 5251  SN.=.YX..rw~qL.,
	defb 012h,010h,00eh,00fh,049h,04dh,04eh,048h,083h,081h,072h,081h,087h,010h,014h,068h	; 5261  ....IMNH..r....h
	defb 011h,062h,010h,035h,021h,022h,023h,072h,084h,00fh,073h,084h,073h,071h,016h,059h	; 5271  .b.5!"#r..s.sq.Y
	defb 011h,021h,022h,023h,07fh,00dh,07fh,087h,04ch,02eh,027h,02dh,04bh,087h,057h,056h	; 5281  .!"#....L.'-K.WV
	defb 01ch,047h,00dh,072h,07eh,088h,077h,081h,07fh,013h,06ah,012h,07fh,080h,04ah,01dh	; 5291  .G.r~.w...j...J.
	defb 054h,082h,083h,07eh,07eh,081h,072h,088h,081h,014h,068h,011h,074h,071h,049h,019h	; 52a1  T..~~.r...h.tqI.
	defb 02bh,027h,025h,074h,081h,083h,07eh,075h,026h,02ch,06ah,012h,073h,075h,026h,029h	; 52b1  +'%t..~u&,j.su&)
	defb 06bh,06ah,012h,080h,026h,025h,073h,081h,014h,068h,06bh,02bh,025h,087h,016h,059h	; 52c1  kj..&%s..hk+%..Y
	defb 02ah,058h,08eh,08fh,03fh,01ch,047h,026h,029h,06ch,058h,020h,02fh,087h,049h,019h	; 52d1  *X..?.G&)lX /.I.
	defb 067h,05eh,08dh,03dh,040h,05eh,048h,014h,068h,053h,04eh,048h,072h,077h,084h,014h	; 52e1  g^.=@^H.hSNHrw..
	defb 06ch,02bh,027h,027h,029h,012h,062h,016h,06fh,015h,072h,088h,075h,04ch,02eh,029h	; 52f1  l+'').b.o.r.uL.)
	defb 02ah,02ah,06bh,06dh,058h,015h,07fh,049h,024h,048h,074h,07eh,081h,07fh,055h,01ah	; 5301  **kmX..I$Ht~..U.
	defb 06ch,02ah,06ch,053h,04eh,048h,074h,071h,00fh,010h,073h,081h,083h,081h,04ah,01dh	; 5311  l*lSNHtq..s...J.
	defb 02ah,06bh,053h,07dh,083h,071h,073h,07eh,088h,084h,04ch,02eh,025h,062h,018h,038h	; 5321  *kS}.qs~..L.%b.8
	defb 058h,020h,02fh,07fh,072h,07eh,084h,073h,081h,010h,00fh,014h,03bh,03eh,03fh,06bh	; 5331  X /.r~.s....;>?k
	defb 05eh,048h,072h,081h,073h,081h,010h,026h,027h,027h,027h,02ch,03ch,03dh,040h,06ch	; 5341  ^Hr.s..&''',<=@l
	defb 011h,083h,07eh,084h,00eh,010h,062h,014h,068h,06bh,067h,06eh,015h,026h,02ch,06bh	; 5351  ..~...b.hkgn.&,k
	defb 01ch,047h,080h,026h,02dh,04bh,00fh,055h,061h,059h,058h,05fh,048h,014h,068h,02ah	; 5361  .G.&-K.UaYX_H.h*
	defb 05eh,048h,062h,016h,085h,02dh,04bh,010h,049h,04dh,04eh,048h,035h,014h,068h,06ch	; 5371  ^Hb..-K.IMNH5.hl
	defb 028h,02dh,04bh,049h,04dh,02fh,072h,084h,07fh,063h,064h,026h,027h,02ch,06bh,02ah	; 5381  (-KIM/r..cd&',k*
	defb 06ah,012h,083h,071h,07fh,072h,081h,072h,075h,066h,065h,055h,061h,059h,067h,06dh	; 5391  j..q.r.rufeUaYgm
	defb 06bh,02bh,025h,074h,075h,080h,07fh,073h,081h,083h,084h,062h,049h,019h,06ch,02ah	; 53a1  k+%tu..s...bI.l*
	defb 06ch,06ah,012h,073h,077h,084h,073h,084h,04ch,02eh,027h,027h,027h,02ch,06bh,02ah	; 53b1  lj.sw.s.L.''',k*
	defb 06dh,067h,039h,034h,034h,078h,034h,079h,034h,03ah,06bh,067h,06ch,06dh,02ah,02ah	; 53c1  mg944x4y4:kglm**

; ----------------------------------------------------------------------
; DATOS mapa_7: 16 losetas por fila, 32 filas
;   0x53d1..0x55d1  (512 bytes)
DATA_mapa_7:
	defb 000h,001h,004h,041h,045h,046h,043h,002h,001h,041h,089h,043h,004h,004h,003h,003h	; 53d1  ...AEFC..A.C....
	defb 053h,07bh,07ch,042h,010h,00fh,044h,007h,009h,042h,010h,044h,07bh,07ch,061h,059h	; 53e1  S{|B..D..B.D{|aY
	defb 012h,035h,072h,084h,00fh,010h,010h,00ah,00bh,010h,083h,071h,072h,071h,057h,056h	; 53f1  .5r........qrqWV
	defb 028h,025h,080h,026h,025h,072h,084h,07fh,063h,064h,062h,073h,081h,074h,084h,01dh	; 5401  (%.&%r..cdbs.t..
	defb 06ch,03bh,03eh,03fh,012h,080h,072h,075h,066h,065h,04ch,02eh,025h,080h,057h,056h	; 5411  l;>?..rufeL.%.WV
	defb 06bh,03ch,03dh,092h,015h,072h,07eh,081h,00eh,083h,071h,014h,01ch,047h,04ah,01dh	; 5421  k<=..r~...q..GJ.
	defb 053h,02fh,07fh,049h,048h,073h,081h,04ch,02eh,025h,080h,013h,05eh,048h,049h,019h	; 5431  S/.IHs.L.%..^HI.
	defb 011h,072h,077h,084h,062h,04ch,02eh,027h,02ch,02bh,027h,060h,015h,07fh,026h,029h	; 5441  .rw.bL.',+'`..&)
	defb 012h,080h,021h,022h,023h,07fh,055h,061h,06fh,06fh,020h,04eh,048h,087h,014h,068h	; 5451  ..!"#.Uaoo NH..h
	defb 01ch,047h,07fh,00dh,010h,074h,071h,049h,024h,024h,048h,010h,072h,075h,016h,059h	; 5461  .G...tqI$$H.ru.Y
	defb 054h,082h,080h,00fh,083h,07eh,077h,084h,026h,02dh,04bh,083h,077h,081h,057h,056h	; 5471  T....~w.&-K.w.WV
	defb 02bh,027h,027h,02dh,04bh,087h,026h,027h,029h,02bh,027h,02dh,04bh,026h,027h,02ch	; 5481  +''-K.&')+'-K&',
	defb 06bh,067h,053h,02fh,072h,075h,055h,061h,059h,058h,020h,02fh,07fh,055h,01ah,06ch	; 5491  kgS/ruUaYX /.U.l
	defb 058h,020h,02fh,072h,07eh,077h,084h,049h,04dh,04eh,048h,00eh,087h,07fh,016h,069h	; 54a1  X /r~w.IMNH....i
	defb 054h,052h,062h,074h,081h,04ch,02eh,025h,07fh,063h,064h,072h,081h,087h,049h,019h	; 54b1  TRbt.L.%.cdr..I.
	defb 011h,083h,071h,087h,07fh,026h,02ch,011h,080h,066h,065h,080h,072h,081h,026h,02ch	; 54c1  ..q..&,..fe.r.&,
	defb 02bh,025h,073h,07eh,081h,014h,068h,02bh,025h,04ch,02eh,025h,087h,026h,02ch,067h	; 54d1  +%s~..h+%L.%.&,g
	defb 06ch,01ch,047h,080h,07fh,016h,06fh,020h,02fh,062h,055h,02fh,080h,055h,01ah,06bh	; 54e1  l.G...o /bU/.U.k
	defb 058h,05fh,048h,072h,081h,049h,024h,048h,07fh,026h,027h,027h,02dh,04bh,014h,068h	; 54f1  X_Hr.I$H.&''-K.h
	defb 037h,017h,083h,07eh,071h,07fh,026h,025h,080h,014h,068h,058h,08eh,08fh,03fh,06bh	; 5501  7..~q.&%..hX..?k
	defb 06bh,011h,062h,080h,073h,075h,016h,08eh,08fh,03fh,058h,05fh,08dh,03dh,040h,06ch	; 5511  k.b.su...?X_.=@l
	defb 06dh,02bh,027h,027h,025h,087h,049h,08dh,03dh,092h,05fh,048h,072h,071h,016h,069h	; 5521  m+''%.I.=._Hrq.i
	defb 02ah,02ah,06ch,053h,02fh,073h,071h,072h,084h,049h,048h,072h,07eh,081h,049h,019h	; 5531  **lS/sqr.IHr~.I.
	defb 06bh,06bh,06eh,015h,072h,084h,080h,080h,00eh,062h,083h,077h,075h,04ch,02eh,029h	; 5541  kkn.r....b.wuL.)
	defb 053h,008h,04eh,048h,087h,04ch,02eh,02dh,04bh,021h,022h,023h,074h,071h,016h,069h	; 5551  S.NH.L.-K!"#tq.i
	defb 01ch,047h,026h,025h,074h,071h,055h,02fh,072h,084h,00dh,062h,073h,075h,057h,056h	; 5561  .G&%tqU/r..bsuWV
	defb 054h,082h,055h,02fh,073h,07eh,088h,071h,073h,084h,026h,027h,025h,087h,04ah,01dh	; 5571  T.U/s~.qs.&'%.J.
	defb 011h,062h,00fh,07fh,083h,081h,073h,081h,04ch,02eh,02ch,06ah,012h,087h,018h,038h	; 5581  .b....s.L.,j...8
	defb 02bh,025h,083h,07eh,071h,026h,027h,025h,062h,014h,068h,06ah,012h,080h,014h,068h	; 5591  +%.~q&'%b.hj...h
	defb 053h,02fh,010h,073h,081h,055h,01ah,02bh,027h,029h,06bh,06ch,03bh,03eh,03fh,067h	; 55a1  S/.s.U.+')kl;>?g
	defb 012h,00eh,026h,02dh,04bh,062h,055h,07bh,07ch,01ah,067h,06bh,03ch,03dh,040h,06ch	; 55b1  ..&-KbU{|.gk<=@l
	defb 02bh,027h,02ch,039h,078h,079h,034h,034h,034h,03ah,06bh,06ch,039h,078h,03ah,02ah	; 55c1  +',9xy444:kl9x:*

; ----------------------------------------------------------------------
; DATOS mapa_9: 16 losetas por fila, 32 filas
;   0x55d1..0x57d1  (512 bytes)
DATA_mapa_9:
	defb 003h,004h,002h,000h,001h,005h,002h,000h,001h,041h,045h,046h,043h,002h,000h,001h	; 55d1  .........AEFC...
	defb 02ah,06ch,058h,020h,07bh,006h,07ch,007h,009h,042h,010h,010h,044h,00ch,061h,059h	; 55e1  *lX {.|..B..D.aY
	defb 06ch,053h,04eh,048h,072h,088h,071h,00ah,00bh,010h,010h,00fh,00eh,00dh,057h,056h	; 55f1  lSNHr.q.......WV
	defb 053h,02fh,072h,088h,07eh,077h,077h,084h,010h,063h,064h,026h,025h,04ch,02eh,02ch	; 5601  S/r.~ww..cd&%L.,
	defb 012h,072h,07eh,07eh,081h,026h,027h,02dh,04bh,066h,065h,013h,01ch,047h,014h,068h	; 5611  .r~~.&'-Kfe..G.h
	defb 011h,074h,07eh,081h,07fh,016h,020h,07dh,062h,07fh,07fh,016h,08bh,08ch,03fh,06bh	; 5621  .t~... }b.....?k
	defb 011h,073h,081h,072h,081h,049h,048h,035h,083h,081h,087h,049h,08dh,03dh,092h,069h	; 5631  .s.r.IH5...I.=.i
	defb 02bh,02dh,04bh,087h,063h,064h,07fh,021h,022h,023h,074h,071h,083h,071h,057h,056h	; 5641  +-K.cd.!"#tq.qWV
	defb 06bh,01ch,047h,080h,066h,065h,073h,084h,00dh,035h,073h,07eh,084h,074h,084h,014h	; 5651  k.G.fes..5s~.t..
	defb 06ch,054h,052h,07fh,04ch,02eh,027h,02dh,04bh,07fh,072h,07eh,071h,087h,026h,029h	; 5661  lTR.L.'-K.r~q.&)
	defb 06ch,01ch,047h,074h,084h,014h,068h,02bh,025h,073h,07eh,077h,081h,080h,014h,068h	; 5671  l.Gt..h+%s~w...h
	defb 06ch,05eh,048h,080h,026h,029h,06ch,06eh,015h,072h,081h,062h,026h,027h,02ch,06bh	; 5681  l^H.&)ln.r.b&',k
	defb 02ah,02bh,027h,027h,02ch,058h,020h,04eh,048h,087h,07fh,026h,029h,06bh,06dh,02ah	; 5691  *+'',X NH..&)km*
	defb 06ch,02ah,067h,058h,020h,04eh,048h,07fh,072h,081h,087h,016h,069h,067h,02ah,06ch	; 56a1  l*gX NH.r...ig*l
	defb 02ah,06ch,053h,04eh,048h,07fh,072h,07eh,077h,084h,080h,049h,04dh,01ah,06ch,06bh	; 56b1  *lSNH.r~w..IM.lk
	defb 06ch,06bh,011h,00eh,072h,07eh,077h,081h,026h,02dh,04bh,07fh,07fh,090h,07ch,01ah	; 56c1  lk..r~w.&-K...|.
	defb 02ah,06ch,01ch,047h,074h,081h,026h,027h,02ch,011h,072h,07eh,081h,07fh,04ah,01dh	; 56d1  *l.Gt.&',.r~..J.
	defb 06ch,06bh,037h,017h,080h,026h,02ch,06ch,058h,015h,074h,077h,084h,080h,057h,056h	; 56e1  lk7..&,lX.tw..WV
	defb 02ah,06ch,06bh,03bh,03eh,03fh,058h,020h,04eh,048h,080h,04ch,02eh,025h,062h,014h	; 56f1  *lk;>?X NH.L.%b.
	defb 06ch,02ah,067h,03ch,03dh,040h,054h,052h,072h,071h,072h,071h,016h,08eh,08fh,03fh	; 5701  l*g<=@TRrqrq...?
	defb 06dh,06bh,06ch,02bh,027h,02ch,011h,083h,077h,081h,073h,075h,049h,08dh,03dh,040h	; 5711  mkl+',..w.suI.=@
	defb 06bh,06dh,058h,059h,058h,020h,02fh,04ch,02eh,02dh,04bh,080h,00eh,083h,084h,014h	; 5721  kmXYX /L.-K.....
	defb 058h,020h,04eh,04dh,04eh,048h,07fh,035h,013h,011h,062h,04ch,02eh,027h,027h,02ch	; 5731  X NMNH.5..bL.'',
	defb 054h,082h,072h,071h,072h,088h,07eh,084h,013h,02bh,025h,07fh,055h,01ah,06bh,06bh	; 5741  T.rqr.~..+%.U.kk
	defb 01ch,047h,074h,077h,077h,081h,080h,07fh,055h,07ah,02fh,073h,071h,090h,07ch,01ah	; 5751  .Gtww...Uz/sq.|.
	defb 054h,052h,087h,026h,027h,027h,025h,073h,084h,062h,07fh,072h,07eh,084h,04ah,01dh	; 5761  TR.&''%s.b.r~.J.
	defb 012h,083h,075h,013h,06ch,06ch,02bh,02dh,04bh,072h,07eh,077h,081h,00eh,049h,019h	; 5771  ..u.ll+-Kr~w..I.
	defb 02bh,025h,087h,016h,069h,067h,06eh,015h,083h,07eh,081h,026h,027h,027h,025h,013h	; 5781  +%..ign..~.&''%.
	defb 06eh,015h,080h,049h,04dh,086h,04eh,048h,07fh,073h,071h,055h,061h,020h,02fh,014h	; 5791  n..IM.NH.sqUa /.
	defb 054h,052h,083h,084h,062h,083h,071h,072h,077h,084h,073h,084h,049h,048h,04ah,01dh	; 57a1  TR..b.qrw.s.IHJ.
	defb 012h,062h,026h,027h,02dh,04bh,073h,081h,04ch,02eh,027h,027h,025h,062h,057h,056h	; 57b1  .b&'-Ks.L.''%bWV
	defb 02bh,027h,02ch,067h,02bh,027h,027h,027h,027h,02ch,06ch,06dh,02bh,027h,027h,02ch	; 57c1  +',g+'''',lm+'',

; ----------------------------------------------------------------------
; DATOS teclas_de_jugar: Cuantas, y de cada una su numero y su bit
;   0x57d1..0x57e2  (17 bytes)
DATA_teclas_de_jugar:
	defb 008h,024h,004h,025h,008h,026h,001h,016h,002h,040h,010h,03fh,020h,031h,040h,03dh	; 57d1  .$.%.&...@.? 1@=
	defb 080h	; 57e1

; ----------------------------------------------------------------------
; DATOS nombres_de_las_teclas: Siete textos
;   0x57e2..0x57f0  (14 bytes)
DATA_nombres_de_las_teclas:
	defb 030h,05bh,03ah,05bh,042h,05bh,049h,05bh,04fh,05bh,055h,05bh,05dh,05bh	; 57e2  0[:[B[I[O[U[][

; ----------------------------------------------------------------------
; DATOS teclas_de_los_menus_datos: Cuantas, y de cada una su numero y su bit
;   0x57f0..0x57ff  (15 bytes)
DATA_teclas_de_los_menus_datos:
	defb 007h,044h,004h,047h,008h,045h,001h,046h,002h,040h,010h,034h,040h,002h,080h	; 57f0  .D.G.E.F.@.4@..

; ----------------------------------------------------------------------
; DATOS control_fuerza: La barra del salto
;   0x57ff..0x580f  (16 bytes)
DATA_control_fuerza:
	defb 000h,000h,0f3h,01ah,008h,0b4h,008h,008h,008h,001h,01dh,062h,000h,000h,000h,000h	; 57ff  ...........b....

; ----------------------------------------------------------------------
; DATOS control_escudo: El de la P, arriba
;   0x580f..0x5817  (8 bytes)
DATA_control_escudo:
	defb 000h,000h,07dh,01bh,0d4h,000h,09dh,06eh	; 580f  ..}....n

; ----------------------------------------------------------------------
; DATOS control_pulgas: Las que quedan
;   0x5817..0x5827  (16 bytes)
DATA_control_pulgas:
	defb 000h,000h,0f3h,01ah,0d6h,024h,010h,012h,001h,006h,0ach,05ch,000h,000h,000h,000h	; 5817  .....$.....\....

; ----------------------------------------------------------------------
; DATOS control_moscas: Las cogidas
;   0x5827..0x5837  (16 bytes)
DATA_control_moscas:
	defb 000h,000h,0f3h,01ah,0e8h,024h,00ch,008h,002h,00eh,0a4h,061h,000h,000h,000h,000h	; 5827  .....$.....a....

; ----------------------------------------------------------------------
; DATOS control_hoyo: El numero del hoyo
;   0x5837..0x5842  (11 bytes)
DATA_control_hoyo:
	defb 000h,000h,08ch,01bh,081h,059h,075h,058h,000h,000h,050h	; 5837  .....YuX..P

; ----------------------------------------------------------------------
; DATOS control_puntos: Los puntos
;   0x5842..0x584d  (11 bytes)
DATA_control_puntos:
	defb 000h,000h,08ch,01bh,078h,059h,07eh,058h,000h,000h,060h	; 5842  ....xY~X..`

; ----------------------------------------------------------------------
; DATOS control_tiempo: El tiempo
;   0x584d..0x5858  (11 bytes)
DATA_control_tiempo:
	defb 000h,000h,08ch,01bh,078h,059h,085h,058h,038h,000h,020h	; 584d  ....xY.X8. 

; ----------------------------------------------------------------------
; DATOS control_jugador: Quien juega
;   0x5858..0x5863  (11 bytes)
DATA_control_jugador:
	defb 000h,000h,08ch,01bh,078h,059h,067h,05bh,068h,000h,0a0h	; 5858  ....xYg[h..

; ----------------------------------------------------------------------
; DATOS textos: Los nueve carteles
;   0x5863..0x5875  (18 bytes)
DATA_textos:
	defb 0bfh,058h,095h,059h,0eeh,059h,092h,05ah,0bch,05ah,0f9h,05ah,019h,05bh,071h,05bh	; 5863  .X.Y.Y.Z.Z.Z.[q[
	defb 0b6h,05bh	; 5873

; ----------------------------------------------------------------------
; DATOS texto_del_hoyo: HOYO y su numero
;   0x5875..0x587e  (9 bytes)
DATA_texto_del_hoyo:
	defb 039h,062h,05bh,03ah,03ah,05fh,000h,000h,03bh	; 5875  9b[::_..;

; ----------------------------------------------------------------------
; DATOS texto_de_los_puntos: Seis cifras
;   0x587e..0x5885  (7 bytes)
DATA_texto_de_los_puntos:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03bh	; 587e

; ----------------------------------------------------------------------
; DATOS texto_del_tiempo: Minutos, dos puntos y segundos
;   0x5885..0x588b  (6 bytes)
DATA_texto_del_tiempo:
	defb 000h,000h,029h,000h,000h,03bh	; 5885

; ----------------------------------------------------------------------
; DATOS marcador: Los ocho controles que cuelgan de el
;   0x588b..0x589d  (18 bytes)
DATA_marcador:
	defb 005h,008h,0ffh,057h,017h,058h,027h,058h,042h,058h,04dh,058h,058h,058h,037h,058h	; 588b  ...W.X'XBXMXXX7X
	defb 00fh,058h	; 589b

; ----------------------------------------------------------------------
; DATOS control_del_menu: Seis opciones: sitio y texto
;   0x589d..0x58bf  (34 bytes)
DATA_control_del_menu:
	defb 000h,000h,0b0h,01bh,06dh,059h,020h,000h,006h,000h,030h,020h,0a7h,059h,030h,028h	; 589d  ....mY ...0 .Y0(
	defb 0adh,059h,030h,030h,0b7h,059h,030h,038h,0c3h,059h,030h,040h,0cfh,059h,030h,048h	; 58ad  .Y00.Y08.Y0@.Y0H
	defb 0ddh,059h	; 58bd

; ----------------------------------------------------------------------
; DATOS texto_ranking: RANKING, la primera linea de la clasificacion
;   0x58bf..0x58d2  (19 bytes)
DATA_texto_ranking:
	defb 03fh,050h,038h,03ah,03ch,03eh,008h,052h,041h,04eh,04bh,049h,04eh,047h,03ah,03ah	; 58bf  ?P8:<>.RANKING::
	defb 03fh,050h,03bh	; 58cf

; ----------------------------------------------------------------------
; DATOS puesto_1: Siete letras, cinco puntos y seis cifras
;   0x58d2..0x58e4  (18 bytes)
DATA_puesto_1:
	defb 04dh,041h,04eh,04fh,04ch,04fh,05fh,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 58d2  MANOLO_<$.......
	defb 03ah,03bh	; 58e2

; ----------------------------------------------------------------------
; DATOS puesto_2: Siete letras, cinco puntos y seis cifras
;   0x58e4..0x58f6  (18 bytes)
DATA_puesto_2:
	defb 04dh,041h,04eh,04fh,04ch,049h,04eh,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 58e4  MANOLIN<$.......
	defb 03ah,03bh	; 58f4

; ----------------------------------------------------------------------
; DATOS puesto_3: Siete letras, cinco puntos y seis cifras
;   0x58f6..0x5908  (18 bytes)
DATA_puesto_3:
	defb 04ah,041h,043h,04bh,05fh,05fh,05fh,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 58f6  JACK___<$.......
	defb 03ah,03bh	; 5906

; ----------------------------------------------------------------------
; DATOS puesto_4: Siete letras, cinco puntos y seis cifras
;   0x5908..0x591a  (18 bytes)
DATA_puesto_4:
	defb 044h,04fh,04dh,049h,04eh,047h,04fh,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 5908  DOMINGO<$.......
	defb 03ah,03bh	; 5918

; ----------------------------------------------------------------------
; DATOS puesto_5: Siete letras, cinco puntos y seis cifras
;   0x591a..0x592c  (18 bytes)
DATA_puesto_5:
	defb 046h,041h,043h,055h,04eh,044h,04fh,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 591a  FACUNDO<$.......
	defb 03ah,03bh	; 592a

; ----------------------------------------------------------------------
; DATOS puesto_6: Siete letras, cinco puntos y seis cifras
;   0x592c..0x593e  (18 bytes)
DATA_puesto_6:
	defb 041h,041h,041h,041h,041h,041h,041h,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 592c  AAAAAAA<$.......
	defb 03ah,03bh	; 593c

; ----------------------------------------------------------------------
; DATOS puesto_7: Siete letras, cinco puntos y seis cifras
;   0x593e..0x5950  (18 bytes)
DATA_puesto_7:
	defb 042h,042h,042h,042h,042h,042h,042h,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 593e  BBBBBBB<$.......
	defb 03ah,03bh	; 594e

; ----------------------------------------------------------------------
; DATOS puesto_8: Siete letras, cinco puntos y seis cifras
;   0x5950..0x5962  (18 bytes)
DATA_puesto_8:
	defb 043h,043h,043h,043h,043h,043h,043h,03ch,024h,005h,000h,000h,000h,000h,000h,000h	; 5950  CCCCCCC<$.......
	defb 03ah,03bh	; 5960

; ----------------------------------------------------------------------
; DATOS ventana_clasificacion: La de la clasificacion y la de la clave
;   0x5962..0x596d  (11 bytes)
DATA_ventana_clasificacion:
	defb 020h,020h,0c0h,060h,000h,000h,020h,003h,003h,01bh,06eh	; 5962    .`.. ...n

; ----------------------------------------------------------------------
; DATOS ventana_portada: La de los nombres y la del menu
;   0x596d..0x5978  (11 bytes)
DATA_ventana_portada:
	defb 010h,060h,0e0h,060h,000h,000h,060h,010h,003h,01bh,06eh	; 596d  .`.`..`...n

; ----------------------------------------------------------------------
; DATOS ventana_marcador: La linea de abajo
;   0x5978..0x5981  (9 bytes)
DATA_ventana_marcador:
	defb 050h,0b4h,0b8h,008h,000h,000h,0a0h,010h,000h	; 5978  P........

; ----------------------------------------------------------------------
; DATOS ventana_numero_del_hoyo: La de la derecha
;   0x5981..0x598a  (9 bytes)
DATA_ventana_numero_del_hoyo:
	defb 0d8h,094h,028h,018h,000h,000h,050h,010h,000h	; 5981  ..(...P..

; ----------------------------------------------------------------------
; DATOS ventana_carteles: La de los carteles cortos
;   0x598a..0x5995  (11 bytes)
DATA_ventana_carteles:
	defb 030h,040h,0a0h,040h,000h,000h,020h,003h,003h,01bh,06eh	; 598a  0@.@.. ...n

; ----------------------------------------------------------------------
; DATOS texto_opciones: OPCIONES
;   0x5995..0x59a7  (18 bytes)
DATA_texto_opciones:
	defb 038h,03ah,03ch,03eh,00ah,03fh,050h,04fh,050h,043h,049h,04fh,04eh,045h,053h,03fh	; 5995  8:<>.?POPCIONES?
	defb 050h,03bh	; 59a5

; ----------------------------------------------------------------------
; DATOS opcion_jugar: JUGAR
;   0x59a7..0x59ad  (6 bytes)
DATA_opcion_jugar:
	defb 04ah,075h,067h,061h,072h,03bh	; 59a7

; ----------------------------------------------------------------------
; DATOS opcion_teclado: Su marca, y TECLADO
;   0x59ad..0x59b7  (10 bytes)
DATA_opcion_teclado:
	defb 025h,05fh,054h,065h,063h,06ch,061h,064h,06fh,03bh	; 59ad  %_Teclado;

; ----------------------------------------------------------------------
; DATOS opcion_palanca: Su marca, y JOY STICK
;   0x59b7..0x59c3  (12 bytes)
DATA_opcion_palanca:
	defb 028h,05fh,04ah,06fh,079h,05fh,053h,074h,069h,063h,06bh,03bh	; 59b7  (_Joy_Stick;

; ----------------------------------------------------------------------
; DATOS opcion_un_jugador: Su marca, y 1 JUGADOR
;   0x59c3..0x59cf  (12 bytes)
DATA_opcion_un_jugador:
	defb 025h,05fh,001h,05fh,04ah,075h,067h,061h,064h,06fh,072h,03bh	; 59c3  %_._Jugador;

; ----------------------------------------------------------------------
; DATOS opcion_dos_jugadores: Su marca, y 2 JUGADORES
;   0x59cf..0x59dd  (14 bytes)
DATA_opcion_dos_jugadores:
	defb 028h,05fh,002h,05fh,04ah,075h,067h,061h,064h,06fh,072h,065h,073h,03bh	; 59cf  (_._Jugadores;

; ----------------------------------------------------------------------
; DATOS opcion_teclas: REDEFINIR TECLAS
;   0x59dd..0x59ee  (17 bytes)
DATA_opcion_teclas:
	defb 052h,065h,064h,065h,066h,069h,06eh,069h,072h,05fh,074h,065h,063h,06ch,061h,073h	; 59dd  Redefinir_teclas
	defb 03bh	; 59ed

; ----------------------------------------------------------------------
; DATOS texto_nombres: Los autores
;   0x59ee..0x5a92  (164 bytes)
DATA_texto_nombres:
	defb 03fh,050h,038h,03ah,03ah,03fh,050h,03ch,03eh,002h,067h,072h,061h,066h,069h,063h	; 59ee  ?P8::?P<>.grafic
	defb 06fh,073h,05fh,064h,065h,03ah,03fh,050h,03ch,03eh,00fh,043h,061h,072h,06ch,06fh	; 59fe  os_de:?P<>.Carlo
	defb 073h,05fh,044h,069h,061h,07ah,03ah,03fh,050h,03ch,03eh,002h,06dh,075h,073h,069h	; 5a0e  s_Diaz:?P<>.musi
	defb 063h,061h,05fh,064h,065h,03ah,03fh,050h,03ch,03eh,00ch,041h,06eh,067h,065h,06ch	; 5a1e  ca_de:?P<>.Angel
	defb 05fh,05ah,061h,072h,061h,07ah,061h,067h,061h,03ah,03fh,050h,03ch,03eh,002h,072h	; 5a2e  _Zarazaga:?P<>.r
	defb 065h,061h,06ch,069h,07ah,061h,064h,06fh,05fh,070h,06fh,072h,03ah,03fh,050h,03ch	; 5a3e  ealizado_por:?P<
	defb 03eh,00fh,050h,061h,063h,06fh,05fh,053h,075h,061h,072h,065h,07ah,03ah,03fh,050h	; 5a4e  >.Paco_Suarez:?P
	defb 03ch,03eh,002h,065h,073h,05fh,075h,06eh,061h,05fh,070h,072h,06fh,064h,075h,063h	; 5a5e  <>.es_una_produc
	defb 063h,069h,06fh,06eh,05fh,064h,065h,03ah,03fh,050h,03ch,03eh,006h,04fh,070h,065h	; 5a6e  cion_de:?P<>.Ope
	defb 072h,061h,05fh,053h,06fh,066h,074h,05fh,053h,024h,041h,024h,028h,001h,009h,009h	; 5a7e  ra_Soft_S$A$(...
	defb 001h,03fh,050h,03bh	; 5a8e

; ----------------------------------------------------------------------
; DATOS texto_bonificacion: BONIFICACION, MOSCAS X TIEMPO
;   0x5a92..0x5abc  (42 bytes)
DATA_texto_bonificacion:
	defb 03fh,050h,038h,03ah,03ah,03ch,03eh,004h,042h,06fh,06eh,069h,066h,069h,063h,061h	; 5a92  ?P8::<>.Bonifica
	defb 063h,069h,06fh,06eh,029h,03ah,03ah,03ch,03eh,003h,04dh,06fh,073h,063h,061h,073h	; 5aa2  cion)::<>.Moscas
	defb 05fh,058h,05fh,074h,069h,065h,06dh,070h,06fh,03bh	; 5ab2  _X_tiempo;

; ----------------------------------------------------------------------
; DATOS texto_preparado: PREPARADO, el jugador, el hoyo y el tiempo
;   0x5abc..0x5af9  (61 bytes)
DATA_texto_preparado:
	defb 03fh,050h,038h,03ah,03ah,03ch,03eh,006h,050h,072h,065h,070h,061h,072h,061h,064h	; 5abc  ?P8::<>.Preparad
	defb 06fh,03ah,03ch,03eh,006h,03fh,050h,039h,067h,05bh,03ah,03ch,03eh,007h,03fh,050h	; 5acc  o:<>.?P9g[:<>.?P
	defb 039h,062h,05bh,05fh,039h,07bh,058h,03ah,03ch,03eh,004h,03fh,050h,039h,0f1h,05ah	; 5adc  9b[_9{X:<>.?P9.Z
	defb 05fh,039h,085h,058h,03bh,054h,049h,045h,04dh,050h,04fh,05fh,03bh	; 5aec  _9.X;TIEMPO_;

; ----------------------------------------------------------------------
; DATOS texto_fin: FIN DEL JUEGO
;   0x5af9..0x5b19  (32 bytes)
DATA_texto_fin:
	defb 038h,03ah,03ah,03ch,03eh,004h,03fh,050h,046h,069h,06eh,05fh,064h,065h,06ch,05fh	; 5af9  8::<>.?PFin_del_
	defb 06ah,075h,065h,067h,06fh,03ah,03ah,03ch,03eh,006h,03fh,050h,039h,067h,05bh,03bh	; 5b09  juego::<>.?P9g[;

; ----------------------------------------------------------------------
; DATOS texto_pulse: PULSE TECLA, y su nombre
;   0x5b19..0x5b30  (23 bytes)
DATA_texto_pulse:
	defb 038h,03ah,03ah,03eh,03eh,050h,075h,06ch,073h,065h,05fh,074h,065h,063h,06ch,061h	; 5b19  8::>>Pulse_tecla
	defb 029h,03ah,03ah,03ch,03eh,005h,03bh	; 5b29

; ----------------------------------------------------------------------
; DATOS nombre_izquierda: IZQUIERDA
;   0x5b30..0x5b3a  (10 bytes)
DATA_nombre_izquierda:
	defb 069h,07ah,071h,075h,069h,065h,072h,064h,061h,03bh	; 5b30  izquierda;

; ----------------------------------------------------------------------
; DATOS nombre_derecha: DERECHA
;   0x5b3a..0x5b42  (8 bytes)
DATA_nombre_derecha:
	defb 064h,065h,072h,065h,063h,068h,061h,03bh	; 5b3a  derecha;

; ----------------------------------------------------------------------
; DATOS nombre_arriba: ARRIBA
;   0x5b42..0x5b49  (7 bytes)
DATA_nombre_arriba:
	defb 061h,072h,072h,069h,062h,061h,03bh	; 5b42

; ----------------------------------------------------------------------
; DATOS nombre_abajo: ABAJO
;   0x5b49..0x5b4f  (6 bytes)
DATA_nombre_abajo:
	defb 061h,062h,061h,06ah,06fh,03bh	; 5b49

; ----------------------------------------------------------------------
; DATOS nombre_fuego: FUEGO
;   0x5b4f..0x5b55  (6 bytes)
DATA_nombre_fuego:
	defb 066h,075h,065h,067h,06fh,03bh	; 5b4f

; ----------------------------------------------------------------------
; DATOS nombre_control: CONTROL: mirar alrededor
;   0x5b55..0x5b5d  (8 bytes)
DATA_nombre_control:
	defb 063h,06fh,06eh,074h,072h,06fh,06ch,03bh	; 5b55  control;

; ----------------------------------------------------------------------
; DATOS nombre_stop: STOP: la pausa
;   0x5b5d..0x5b62  (5 bytes)
DATA_nombre_stop:
	defb 073h,074h,06fh,070h,03bh	; 5b5d

; ----------------------------------------------------------------------
; DATOS palabra_hoyo: HOYO
;   0x5b62..0x5b67  (5 bytes)
DATA_palabra_hoyo:
	defb 048h,04fh,059h,04fh,03bh	; 5b62

; ----------------------------------------------------------------------
; DATOS palabra_jugador: JUGADOR y su numero
;   0x5b67..0x5b71  (10 bytes)
DATA_palabra_jugador:
	defb 04ah,075h,067h,061h,064h,06fh,072h,05fh,001h,03bh	; 5b67  Jugador_.;

; ----------------------------------------------------------------------
; DATOS texto_clave: CONTRASENIA, PROTEC, LINEA y COLUMNA
;   0x5b71..0x5bb6  (69 bytes)
DATA_texto_clave:
	defb 03fh,050h,038h,03ah,03fh,050h,03ah,03ch,03eh,007h,039h,0cch,05bh,03ah,03ah,03ch	; 5b71  ?P8:?P:<>.9.[::<
	defb 03eh,007h,03fh,050h,050h,072h,06fh,074h,065h,063h,05fh,05fh,05fh,03fh,050h,000h	; 5b81  >.?PProtec___?P.
	defb 03ah,03ch,03eh,007h,03fh,050h,04ch,069h,06eh,065h,061h,05fh,05fh,05fh,05fh,03fh	; 5b91  :<>.?PLinea____?
	defb 050h,000h,03ah,03ch,03eh,007h,03fh,050h,043h,06fh,06ch,075h,06dh,06eh,061h,05fh	; 5ba1  P.:<>.?PColumna_
	defb 05fh,03fh,050h,000h,03bh	; 5bb1

; ----------------------------------------------------------------------
; DATOS texto_incorrecta: CONTRASENIA INCORRECTA
;   0x5bb6..0x5bcc  (22 bytes)
DATA_texto_incorrecta:
	defb 038h,03ch,03ah,004h,03ah,03eh,03eh,039h,0cch,05bh,05fh,069h,06eh,063h,06fh,072h	; 5bb6  8<:.:>>9.[_incor
	defb 072h,065h,063h,074h,061h,03bh	; 5bc6

; ----------------------------------------------------------------------
; DATOS palabra_contrasenia: CONTRASENIA
;   0x5bcc..0x5bd7  (11 bytes)
DATA_palabra_contrasenia:
	defb 043h,06fh,06eh,074h,072h,061h,073h,065h,027h,061h,03bh	; 5bcc  Contrase'a;

; ----------------------------------------------------------------------
; DATOS tipos: Pulga, mosca, pterodactilo, disparo, arania y letra: su rutina
;   y sus posturas
;   0x5bd7..0x5c07  (48 bytes)
DATA_tipos:
	defb 096h,010h,000h,000h,000h,000h,007h,05ch,00eh,00eh,000h,000h,000h,000h,088h,05ch	; 5bd7  .......\.......\
	defb 07dh,00fh,000h,000h,000h,000h,052h,05ch,022h,00fh,000h,000h,000h,000h,08ch,05ch	; 5be7  }.....R\"......\
	defb 0d9h,00eh,000h,000h,000h,000h,0a4h,05ch,048h,00dh,000h,000h,000h,000h,092h,05ch	; 5bf7  .......\H......\

; ----------------------------------------------------------------------
; DATOS posturas_pulga: 25
;   0x5c07..0x5c39  (50 bytes)
DATA_posturas_pulga:
	defb 0ach,05ch,040h,05eh,0c6h,060h,0c6h,0e0h,034h,061h,034h,0e1h,0b0h,05eh,00ch,05fh	; 5c07  .\@^.`..4a4..^._
	defb 0b0h,0deh,0ach,05ch,056h,060h,040h,05eh,0e4h,05dh,040h,05eh,068h,0dfh,064h,0ddh	; 5c17  ...\V`@^.]@^h.d.
	defb 008h,0ddh,0e8h,0dfh,068h,05fh,064h,05dh,008h,05dh,0e8h,05fh,0e4h,05dh,008h,0ddh	; 5c27  ....h_d].]._.]..
	defb 008h,05dh	; 5c37

; ----------------------------------------------------------------------
; DATOS anima_resbala_1: Hacia la derecha
;   0x5c39..0x5c3e  (5 bytes)
DATA_anima_resbala_1:
	defb 006h,007h,008h,009h,0feh	; 5c39

; ----------------------------------------------------------------------
; DATOS anima_resbala_2: Hacia la izquierda
;   0x5c3e..0x5c43  (5 bytes)
DATA_anima_resbala_2:
	defb 008h,007h,006h,009h,0feh	; 5c3e

; ----------------------------------------------------------------------
; DATOS anima_salto_izquierda: Salta a la izquierda
;   0x5c43..0x5c48  (5 bytes)
DATA_anima_salto_izquierda:
	defb 00eh,00eh,00eh,010h,0ffh	; 5c43

; ----------------------------------------------------------------------
; DATOS anima_salto_derecha: Salta a la derecha
;   0x5c48..0x5c4d  (5 bytes)
DATA_anima_salto_derecha:
	defb 012h,012h,012h,014h,0ffh	; 5c48

; ----------------------------------------------------------------------
; DATOS anima_salto_arriba: Salta recta
;   0x5c4d..0x5c52  (5 bytes)
DATA_anima_salto_arriba:
	defb 00ah,00ah,00ah,00ch,0ffh	; 5c4d

; ----------------------------------------------------------------------
; DATOS posturas_pterodactilo: Diez: cinco, a los dos lados
;   0x5c52..0x5c66  (20 bytes)
DATA_posturas_pterodactilo:
	defb 055h,063h,055h,0e3h,00bh,064h,00bh,0e4h,0d3h,064h,0d3h,0e4h,0bfh,065h,0bfh,0e5h	; 5c52  UcU..d...d...e..
	defb 0abh,066h,0abh,0e6h	; 5c62

; ----------------------------------------------------------------------
; DATOS anima_vuela_1: Hacia un lado
;   0x5c66..0x5c6b  (5 bytes)
DATA_anima_vuela_1:
	defb 000h,002h,004h,002h,0feh	; 5c66

; ----------------------------------------------------------------------
; DATOS anima_vuela_2: Hacia el otro
;   0x5c6b..0x5c70  (5 bytes)
DATA_anima_vuela_2:
	defb 001h,003h,005h,003h,0feh	; 5c6b

; ----------------------------------------------------------------------
; DATOS anima_se_la_come: Y vuelve a volar
;   0x5c70..0x5c7c  (12 bytes)
DATA_anima_se_la_come:
	defb 006h,008h,006h,007h,008h,007h,006h,008h,006h,0fdh,066h,05ch	; 5c70  ..........f\

; ----------------------------------------------------------------------
; DATOS suelto_anima: Lo mismo, hacia el otro lado; nadie la usa
;   0x5c7c..0x5c88  (12 bytes)
DATA_suelto_anima:
	defb 007h,009h,007h,006h,008h,006h,007h,009h,007h,0fdh,06bh,05ch	; 5c7c  ..........k\

; ----------------------------------------------------------------------
; DATOS posturas_mosca: Dos
;   0x5c88..0x5c8c  (4 bytes)
DATA_posturas_mosca:
	defb 0a4h,061h,0b5h,061h	; 5c88

; ----------------------------------------------------------------------
; DATOS posturas_disparo: Tres
;   0x5c8c..0x5c92  (6 bytes)
DATA_posturas_disparo:
	defb 0c6h,061h,0e3h,061h,000h,062h	; 5c8c

; ----------------------------------------------------------------------
; DATOS posturas_letras: El escudo y las ocho letras de POOGABOO
;   0x5c92..0x5ca4  (18 bytes)
DATA_posturas_letras:
	defb 09dh,06eh,00ah,070h,08ch,071h,08ch,071h,066h,070h,0c2h,070h,030h,071h,08ch,071h	; 5c92  .n.p.q.qfp.p0q.q
	defb 08ch,071h	; 5ca2

; ----------------------------------------------------------------------
; DATOS posturas_arania: Dos, a los dos lados
;   0x5ca4..0x5cac  (8 bytes)
DATA_posturas_arania:
	defb 032h,062h,032h,0e2h,0c0h,062h,0c0h,0e2h	; 5ca4  2b2..b..

; ----------------------------------------------------------------------
; DATOS pulga_1: Quieta
;   0x5cac..0x5d08  (92 bytes)
DATA_pulga_1:
	defb 005h,012h,000h,003h,00fh,000h,000h,000h,01eh,069h,00ch,000h,001h,02dh,0d2h,00eh	; 5cac  .........i...-..
	defb 000h,003h,0d2h,0e1h,0c3h,000h,012h,069h,0d2h,0a5h,000h,003h,0d2h,0e1h,0c3h,000h	; 5cbc  .......i........
	defb 012h,03ch,0f0h,02dh,000h,007h,0d2h,0e1h,0c3h,008h,03ch,02dh,01eh,03ch,00ch,078h	; 5ccc  .<.-......<-.<.x
	defb 0d2h,0e1h,0f0h,084h,069h,069h,0d2h,096h,084h,069h,01eh,02dh,01eh,084h,03ch,00dh	; 5cdc  ....ii...i.-..<.
	defb 00eh,03ch,00ch,016h,086h,001h,069h,008h,007h,0c3h,003h,0c3h,008h,03ch,02dh,01eh	; 5cec  .<....i......<-.
	defb 03ch,00ch,078h,0f0h,03ch,0f0h,084h,00fh,00fh,00fh,00fh,00ch	; 5cfc  <.x.<.......

; ----------------------------------------------------------------------
; DATOS pulga_2: Coge fuerza de lado, y llega
;   0x5d08..0x5d64  (92 bytes)
DATA_pulga_2:
	defb 005h,012h,000h,003h,00fh,008h,000h,000h,01eh,096h,00eh,000h,001h,078h,069h,0c3h	; 5d08  .............xi.
	defb 000h,003h,0a5h,0c3h,0e1h,008h,016h,069h,0d2h,087h,000h,016h,096h,02dh,00fh,008h	; 5d18  .......i.....-..
	defb 02dh,0b4h,087h,069h,008h,01eh,0e1h,078h,087h,000h,03ch,096h,0f0h,0c3h,000h,016h	; 5d28  -..i...x..<.....
	defb 078h,087h,0e1h,008h,003h,0a5h,00fh,069h,008h,001h,00fh,01eh,0c3h,000h,000h,001h	; 5d38  x......i........
	defb 078h,086h,000h,000h,003h,0e1h,00ch,000h,000h,016h,087h,00ch,000h,000h,02dh,078h	; 5d48  x.............-x
	defb 086h,000h,001h,078h,0f0h,0c3h,000h,001h,00fh,00fh,00fh,000h	; 5d58  ...x........

; ----------------------------------------------------------------------
; DATOS pulga_3: Otra de lado, que ninguna animacion usa
;   0x5d64..0x5de4  (128 bytes)
DATA_pulga_3:
	defb 007h,012h,000h,000h,000h,000h,00fh,00ch,000h,000h,000h,000h,003h,069h,00fh,008h	; 5d64  .............i..
	defb 000h,000h,000h,016h,0d2h,0b4h,00ch,000h,000h,000h,02dh,0b4h,078h,084h,000h,000h	; 5d74  ..........-.x...
	defb 000h,05ah,0b4h,069h,00ch,000h,000h,001h,069h,04bh,087h,000h,000h,000h,001h,0a5h	; 5d84  .Z.i....iK......
	defb 0e1h,00ch,000h,000h,006h,001h,078h,087h,086h,000h,001h,00fh,001h,0f0h,0e1h,04bh	; 5d94  ......x........K
	defb 000h,003h,069h,001h,05ah,0f0h,087h,000h,016h,0c3h,000h,02dh,0f0h,0e1h,008h,03ch	; 5da4  ..i.Z......-...<
	defb 0a5h,009h,078h,078h,087h,000h,078h,0b4h,00fh,0e1h,00fh,00ch,000h,078h,01eh,096h	; 5db4  ..xx..x......x..
	defb 0c3h,000h,000h,000h,078h,00fh,0f0h,086h,000h,000h,000h,069h,009h,069h,00ch,000h	; 5dc4  ....x......i.i..
	defb 000h,000h,00fh,000h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dd4  ................

; ----------------------------------------------------------------------
; DATOS pulga_4: Coge fuerza hacia arriba
;   0x5de4..0x5e40  (92 bytes)
DATA_pulga_4:
	defb 005h,012h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,003h,00fh,000h	; 5de4  ................
	defb 000h,000h,01eh,069h,00ch,000h,001h,02dh,0d2h,00eh,000h,003h,0d2h,0e1h,0c3h,000h	; 5df4  ...i...-........
	defb 012h,069h,0d2h,0a5h,000h,003h,0d2h,0e1h,0c3h,000h,007h,03ch,0f0h,00fh,008h,03ch	; 5e04  .i.........<...<
	defb 096h,0e1h,078h,00ch,078h,0c3h,00fh,0f0h,084h,069h,069h,0d2h,096h,084h,03ch,02dh	; 5e14  ..x.x....ii...<-
	defb 0d2h,03ch,00ch,016h,096h,02dh,069h,008h,007h,0c3h,00fh,0c3h,008h,03ch,02dh,01eh	; 5e24  .<...-i......<-.
	defb 03ch,00ch,078h,0f0h,03ch,0f0h,084h,00fh,00fh,00fh,00fh,00ch	; 5e34  <.x.<.......

; ----------------------------------------------------------------------
; DATOS pulga_5: Cae
;   0x5e40..0x5eb0  (112 bytes)
DATA_pulga_5:
	defb 005h,016h,000h,007h,00fh,008h,000h,001h,02dh,0d2h,00eh,000h,003h,0d2h,0e1h,0c3h	; 5e40  ........-.......
	defb 000h,012h,069h,0d2h,0a5h,000h,003h,0d2h,0e1h,0c3h,000h,012h,02dh,01eh,02dh,000h	; 5e50  ..i.........-.-.
	defb 012h,0c3h,00fh,0e1h,000h,012h,087h,0c3h,069h,000h,012h,096h,0e1h,069h,000h,003h	; 5e60  ........i....i..
	defb 0c3h,00fh,0c3h,000h,001h,078h,0f0h,086h,000h,003h,087h,00fh,04bh,000h,016h,0c3h	; 5e70  .....x......K...
	defb 003h,0e1h,008h,034h,086h,001h,078h,008h,034h,00ch,000h,03ch,008h,016h,086h,001h	; 5e80  ...4..x.4..<....
	defb 069h,008h,003h,0c3h,003h,0c3h,000h,003h,0a5h,012h,04ah,000h,016h,069h,012h,0a5h	; 5e90  i.........J..i..
	defb 008h,03ch,0c3h,003h,0f0h,00ch,078h,00eh,001h,03ch,084h,00fh,008h,000h,007h,00ch	; 5ea0  .<....x..<......

; ----------------------------------------------------------------------
; DATOS pulga_6: Rueda, de lado
;   0x5eb0..0x5f0c  (92 bytes)
DATA_pulga_6:
	defb 005h,012h,00eh,007h,00ch,000h,000h,04bh,03ch,086h,000h,000h,069h,078h,0c3h,00eh	; 5eb0  .......K<...ix..
	defb 000h,069h,0c3h,0d2h,04bh,000h,05ah,087h,0a5h,0a5h,008h,05ah,01eh,0a5h,0e1h,008h	; 5ec0  .i..K.Z....Z....
	defb 069h,01ah,05ah,05ah,00ch,04bh,025h,0b4h,0a5h,084h,00eh,016h,0b4h,0f0h,00ch,00eh	; 5ed0  i.ZZ.K%.........
	defb 016h,0b4h,0f0h,084h,04bh,025h,0b4h,0a5h,084h,069h,01ah,05ah,05ah,00ch,05ah,01eh	; 5ee0  ....K%...i.ZZ.Z.
	defb 0a5h,0e1h,008h,05ah,087h,0a5h,0a5h,008h,069h,0c3h,0d2h,04bh,000h,069h,078h,0c3h	; 5ef0  ...Z....i..K.ix.
	defb 00eh,000h,04bh,03ch,086h,000h,000h,00eh,007h,00ch,000h,000h	; 5f00  ..K<........

; ----------------------------------------------------------------------
; DATOS pulga_7: Rueda, boca abajo
;   0x5f0c..0x5f68  (92 bytes)
DATA_pulga_7:
	defb 005h,012h,00fh,00fh,00fh,00fh,00ch,078h,0f0h,03ch,0f0h,084h,03ch,02dh,01eh,03ch	; 5f0c  .......x.<..<-.<
	defb 00ch,007h,0c3h,003h,0c3h,008h,016h,086h,001h,069h,008h,03ch,00dh,00eh,03ch,00ch	; 5f1c  .........i.<..<.
	defb 069h,01eh,02dh,01eh,084h,069h,069h,0d2h,096h,084h,078h,0d2h,0e1h,0f0h,084h,03ch	; 5f2c  i.-..ii...x....<
	defb 02dh,01eh,03ch,00ch,007h,0d2h,0e1h,0c3h,008h,012h,03ch,0f0h,02dh,000h,003h,0d2h	; 5f3c  -.<.......<.-...
	defb 0e1h,0c3h,000h,012h,069h,0d2h,0a5h,000h,003h,0d2h,0e1h,0c3h,000h,001h,02dh,0d2h	; 5f4c  ....i.........-.
	defb 00eh,000h,000h,01eh,0a5h,00ch,000h,000h,003h,00fh,000h,000h	; 5f5c  ............

; ----------------------------------------------------------------------
; DATOS pulga_8: Salta de lado
;   0x5f68..0x5fe8  (128 bytes)
DATA_pulga_8:
	defb 007h,012h,000h,000h,000h,000h,00fh,008h,000h,000h,000h,000h,003h,069h,00eh,000h	; 5f68  .............i..
	defb 000h,000h,000h,016h,0d2h,087h,000h,000h,000h,000h,02dh,0b4h,069h,008h,000h,000h	; 5f78  ..........-.i...
	defb 000h,05ah,0b4h,078h,00ch,000h,000h,001h,069h,04bh,0f0h,084h,000h,000h,001h,0a5h	; 5f88  .Z.x....iK......
	defb 0f0h,0c3h,00ch,000h,006h,001h,078h,0c3h,03ch,084h,001h,00fh,001h,0f0h,0b4h,0f0h	; 5f98  ......x.<.......
	defb 00ch,003h,069h,001h,05ah,0f0h,0e1h,008h,016h,0c3h,000h,02dh,0f0h,0c3h,000h,03ch	; 5fa8  ..i.Z......-...<
	defb 0a5h,009h,078h,069h,00eh,000h,078h,0b4h,00fh,0e1h,00eh,000h,000h,078h,01eh,096h	; 5fb8  ..xi..x......x..
	defb 0c3h,000h,000h,000h,078h,00fh,0f0h,086h,000h,000h,000h,069h,009h,069h,00ch,000h	; 5fc8  ....x......i.i..
	defb 000h,000h,00fh,000h,00fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5fd8  ................

; ----------------------------------------------------------------------
; DATOS pulga_9: Otra de lado, que ninguna animacion usa
;   0x5fe8..0x6056  (110 bytes)
DATA_pulga_9:
	defb 006h,012h,000h,000h,003h,00fh,000h,000h,000h,000h,01eh,087h,00eh,000h,000h,001h	; 5fe8  ................
	defb 078h,069h,0c3h,000h,000h,003h,0a5h,0d2h,0e1h,000h,000h,012h,069h,0d2h,087h,000h	; 5ff8  xi..........i...
	defb 000h,016h,096h,02dh,00ch,000h,000h,025h,0b4h,087h,000h,000h,000h,016h,0e1h,02dh	; 6008  ...-...%.......-
	defb 008h,000h,000h,03ch,0f0h,096h,00ch,000h,003h,01eh,01eh,0e1h,00ch,000h,016h,087h	; 6018  ...<............
	defb 0e1h,0f0h,086h,000h,03ch,04bh,078h,069h,00ch,000h,078h,078h,03ch,087h,000h,000h	; 6028  ....<Kxi..xx<...
	defb 078h,096h,0d2h,0c2h,000h,000h,078h,00fh,078h,0c2h,000h,000h,069h,008h,01eh,086h	; 6038  x.....x.x...i...
	defb 000h,000h,069h,000h,003h,00ch,000h,000h,00eh,000h,000h,000h,000h,000h	; 6048  ..i...........

; ----------------------------------------------------------------------
; DATOS pulga_10: Salta recta
;   0x6056..0x60c6  (112 bytes)
DATA_pulga_10:
	defb 005h,016h,000h,001h,00fh,000h,000h,000h,01eh,069h,00ch,000h,001h,02dh,0d2h,00eh	; 6056  .........i...-..
	defb 000h,003h,0d2h,0e1h,0c3h,000h,012h,069h,0d2h,0a5h,000h,003h,0d2h,0e1h,0c3h,000h	; 6066  .......i........
	defb 012h,03ch,0f0h,02dh,000h,012h,0d2h,0e1h,0e1h,000h,012h,0e1h,01eh,0e1h,000h,003h	; 6076  .<.-............
	defb 0f0h,0f0h,0c3h,000h,001h,078h,0f0h,086h,000h,003h,087h,00fh,04bh,000h,016h,0c3h	; 6086  .....x......K...
	defb 003h,0e1h,008h,034h,086h,001h,078h,008h,034h,00ch,000h,03ch,008h,016h,086h,001h	; 6096  ...4..x.4..<....
	defb 069h,008h,003h,0c3h,003h,0c3h,000h,003h,0a5h,012h,04bh,000h,016h,069h,012h,0a5h	; 60a6  i.........K..i..
	defb 008h,03ch,0c3h,003h,0f0h,00ch,078h,00eh,001h,03ch,084h,00fh,008h,000h,007h,00ch	; 60b6  .<....x..<......

; ----------------------------------------------------------------------
; DATOS pulga_11: Se posa
;   0x60c6..0x6134  (110 bytes)
DATA_pulga_11:
	defb 006h,012h,00fh,00ch,007h,087h,000h,000h,078h,087h,02dh,025h,003h,000h,078h,0e1h	; 60c6  ........x.-%..x.
	defb 087h,00eh,025h,000h,007h,0b4h,069h,0c3h,007h,000h,001h,04bh,0b4h,069h,02dh,008h	; 60d6  ..%...i....K.i-.
	defb 003h,0c3h,0e1h,0d2h,087h,084h,016h,096h,01eh,0b4h,04bh,00ch,034h,096h,0c3h,0d2h	; 60e6  ..........K.4...
	defb 0a5h,00ch,016h,0e1h,0b4h,02dh,069h,084h,003h,0f0h,078h,0d2h,0e1h,008h,001h,03ch	; 60f6  .....-i...x....<
	defb 078h,096h,0c3h,000h,000h,007h,01eh,0f0h,00eh,000h,000h,01eh,0c3h,00fh,084h,000h	; 6106  x...............
	defb 003h,078h,0b4h,01eh,084h,000h,012h,0f0h,01eh,0d2h,084h,000h,012h,0c3h,00bh,0f0h	; 6116  .x..............
	defb 084h,000h,003h,00eh,001h,03ch,00ch,000h,000h,000h,000h,007h,008h,000h	; 6126  .....<........

; ----------------------------------------------------------------------
; DATOS pulga_12: Patalea en la telarania
;   0x6134..0x61a4  (112 bytes)
DATA_pulga_12:
	defb 005h,016h,000h,000h,00fh,00ch,000h,000h,003h,05ah,087h,000h,000h,007h,0b4h,04bh	; 6134  .........Z.....K
	defb 008h,000h,03ch,078h,0b4h,00ch,000h,05ah,0b4h,069h,084h,000h,03ch,078h,0b4h,00ch	; 6144  ..<x...Z.i..<x..
	defb 000h,04bh,0f0h,0c3h,084h,000h,078h,04bh,0b4h,084h,001h,069h,0b4h,05ah,084h,003h	; 6154  .K....xK...i.Z..
	defb 03ch,0f0h,0f0h,00ch,016h,0c3h,0f0h,0c3h,008h,03ch,0f0h,00fh,02dh,008h,016h,087h	; 6164  <........<..-...
	defb 009h,078h,00ch,003h,0c3h,000h,03ch,084h,001h,069h,008h,016h,084h,001h,01eh,008h	; 6174  .x....<..i......
	defb 03ch,00ch,007h,0f0h,009h,069h,008h,03ch,0e1h,00fh,0c3h,000h,078h,087h,025h,087h	; 6184  <....i.<....x.%.
	defb 000h,00fh,00ch,034h,069h,00ch,000h,000h,016h,0f0h,084h,000h,000h,003h,00fh,00ch	; 6194  ...4i...........

; ----------------------------------------------------------------------
; DATOS mosca_1: Alas arriba
;   0x61a4..0x61b5  (17 bytes)
DATA_mosca_1:
	defb 003h,005h,003h,00eh,000h,01eh,0c3h,008h,069h,0b4h,008h,02dh,0a5h,008h,007h,00fh	; 61a4  ........i..-....
	defb 000h	; 61b4

; ----------------------------------------------------------------------
; DATOS mosca_2: Alas abajo
;   0x61b5..0x61c6  (17 bytes)
DATA_mosca_2:
	defb 003h,005h,00fh,00fh,008h,05ah,0d2h,008h,069h,0b4h,008h,00fh,087h,008h,001h,00ch	; 61b5  .....Z..i.......
	defb 000h	; 61c5

; ----------------------------------------------------------------------
; DATOS disparo_1: La bola
;   0x61c6..0x61e3  (29 bytes)
DATA_disparo_1:
	defb 003h,009h,003h,00fh,000h,016h,0e1h,008h,02dh,01eh,00ch,04bh,02dh,084h,04bh,00fh	; 61c6  ........-..K-.K.
	defb 084h,04bh,00fh,084h,02dh,01eh,00ch,016h,0e1h,008h,003h,00fh,000h	; 61d6  .K..-........

; ----------------------------------------------------------------------
; DATOS disparo_2: Se deshace
;   0x61e3..0x6200  (29 bytes)
DATA_disparo_2:
	defb 003h,009h,001h,00ch,000h,007h,087h,000h,025h,0a5h,000h,00eh,00bh,008h,069h,0b4h	; 61e3  ........%.....i.
	defb 008h,00fh,00fh,008h,016h,04bh,000h,025h,02dh,000h,007h,007h,000h	; 61f3  .....K.%-....

; ----------------------------------------------------------------------
; DATOS disparo_3: Ya casi nada
;   0x6200..0x621d  (29 bytes)
DATA_disparo_3:
	defb 003h,009h,000h,000h,000h,000h,000h,000h,001h,00ch,000h,003h,086h,000h,012h,04ah	; 6200  ...............J
	defb 000h,003h,086h,000h,001h,00ch,000h,000h,000h,000h,000h,000h,000h	; 6210  .............

; ----------------------------------------------------------------------
; DATOS trozo_de_fuerza: De la barra; y su color
;   0x621d..0x6232  (21 bytes)
DATA_trozo_de_fuerza:
	defb 042h,008h,031h,062h,000h,000h,000h,000h,030h,0c0h,020h,0c0h,020h,040h,030h,0c0h	; 621d  B.1b....0. . @0.
	defb 000h,000h,000h,000h,060h	; 622d

; ----------------------------------------------------------------------
; DATOS arania_1
;   0x6232..0x62c0  (142 bytes)
DATA_arania_1:
	defb 007h,014h,000h,00eh,000h,000h,000h,000h,000h,000h,04bh,00ch,000h,007h,00ch,000h	; 6232  ..........K.....
	defb 000h,034h,086h,001h,03ch,086h,000h,000h,00fh,04bh,007h,0c3h,00fh,00ch,001h,078h	; 6242  .4..<....K.....x
	defb 0a5h,03ch,00fh,078h,084h,000h,00fh,05ah,04bh,078h,087h,008h,000h,000h,05ah,00fh	; 6252  .<.x...ZKx....Z.
	defb 00fh,00ch,000h,000h,000h,02dh,0a5h,087h,000h,000h,000h,003h,01eh,0d2h,069h,008h	; 6262  .....-........i.
	defb 000h,000h,016h,05ah,0e1h,0d2h,00ch,000h,000h,02dh,0e1h,0f0h,0a5h,00ch,000h,00eh	; 6272  ...Z.....-......
	defb 016h,05ah,0e1h,0d2h,00ch,000h,04bh,00bh,01eh,0d2h,069h,008h,000h,03ch,00dh,04bh	; 6282  .Z....K...i..<.K
	defb 0a5h,087h,000h,000h,007h,087h,0a5h,00fh,00ch,000h,000h,001h,078h,04bh,096h,087h	; 6292  ............xK..
	defb 00fh,000h,003h,00fh,04bh,04bh,078h,0e1h,008h,016h,087h,087h,04bh,00fh,00fh,000h	; 62a2  ....KKx.....K...
	defb 003h,078h,00ch,03ch,0e1h,008h,000h,000h,00fh,008h,007h,00fh,000h,000h	; 62b2  .x.<..........

; ----------------------------------------------------------------------
; DATOS arania_2
;   0x62c0..0x6355  (149 bytes)
DATA_arania_2:
	defb 007h,015h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,008h,007h,00fh,000h,000h	; 62c0  ................
	defb 003h,078h,00ch,03ch,0e1h,008h,000h,016h,087h,086h,04bh,00fh,00fh,000h,003h,00fh	; 62d0  .x.<......K.....
	defb 04bh,04bh,078h,0e1h,008h,000h,078h,04bh,096h,087h,00fh,000h,003h,087h,0a5h,00fh	; 62e0  KKx...xK........
	defb 00eh,000h,000h,034h,00fh,04bh,0a5h,087h,000h,000h,04bh,01eh,01eh,0d2h,069h,008h	; 62f0  ...4.K....K...i.
	defb 000h,00eh,02dh,05ah,0e1h,0d2h,00ch,000h,000h,007h,0e1h,0f0h,0a5h,00ch,000h,000h	; 6300  ..-Z............
	defb 02dh,05ah,0e1h,0d2h,00ch,000h,000h,016h,01eh,0d2h,069h,008h,000h,000h,003h,02dh	; 6310  -Z........i....-
	defb 0a5h,087h,000h,000h,000h,001h,05ah,00fh,00fh,00ch,000h,000h,00fh,05ah,04bh,078h	; 6320  ......Z......ZKx
	defb 087h,00ch,001h,078h,0a5h,03ch,00fh,078h,084h,000h,00fh,04bh,007h,0c3h,00fh,008h	; 6330  ...x.<.x...K....
	defb 000h,034h,086h,001h,03ch,086h,000h,000h,04bh,00ch,000h,007h,00ch,000h,000h,00eh	; 6340  .4..<...K.......
	defb 000h,000h,000h,000h,000h	; 6350

; ----------------------------------------------------------------------
; DATOS pterodactilo_1: Alas arriba
;   0x6355..0x640b  (182 bytes)
DATA_pterodactilo_1:
	defb 009h,014h,000h,000h,00fh,00fh,00eh,000h,000h,000h,000h,000h,003h,078h,0f0h,0c3h	; 6355  .............x..
	defb 00eh,000h,000h,000h,001h,01eh,0c3h,01eh,0f0h,0c3h,000h,000h,000h,007h,0e1h,02dh	; 6365  ...............-
	defb 087h,03ch,0e1h,000h,000h,000h,03ch,01eh,05ah,04bh,0f0h,0e1h,000h,000h,000h,04bh	; 6375  .<....<.ZK.....K
	defb 00bh,0a5h,03ch,0f0h,0c3h,000h,000h,000h,00eh,001h,04bh,0f0h,01eh,086h,000h,000h	; 6385  ..<.......K.....
	defb 000h,000h,000h,01eh,087h,0b4h,00eh,000h,000h,000h,000h,003h,069h,02dh,069h,0c3h	; 6395  ............i-i.
	defb 000h,000h,000h,000h,016h,096h,04bh,0c3h,069h,008h,000h,000h,000h,025h,02dh,096h	; 63a5  ......K.i....%-.
	defb 0a5h,02dh,00ch,000h,000h,000h,00eh,01eh,05ah,0b4h,02dh,087h,00ch,000h,000h,003h	; 63b5  .-......Z.-.....
	defb 0c3h,0b4h,01eh,0a5h,0b4h,087h,000h,000h,016h,0b4h,03ch,04bh,0f0h,096h,0e1h,008h	; 63c5  ..........<K....
	defb 001h,03ch,05ah,078h,0e1h,03ch,0f0h,0d2h,00ch,003h,0f0h,0f0h,0f0h,0f0h,078h,0f0h	; 63d5  .<Zx.<........x.
	defb 0e1h,084h,001h,01eh,0f0h,0f0h,0f0h,069h,0f0h,03ch,084h,000h,003h,078h,0f0h,00fh	; 63e5  .......i.<...x..
	defb 01eh,069h,05ah,008h,000h,000h,00fh,00fh,008h,003h,00fh,04bh,000h,000h,000h,000h	; 63f5  .iZ........K....
	defb 000h,000h,000h,000h,00ch,000h	; 6405

; ----------------------------------------------------------------------
; DATOS pterodactilo_2: Planea
;   0x640b..0x64d3  (200 bytes)
DATA_pterodactilo_2:
	defb 009h,016h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 640b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 641b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 642b  ................
	defb 000h,000h,000h,007h,00ch,000h,000h,000h,000h,000h,000h,000h,03ch,086h,000h,000h	; 643b  ............<...
	defb 000h,000h,000h,000h,000h,069h,0c3h,000h,000h,000h,000h,000h,000h,000h,069h,069h	; 644b  .....i........ii
	defb 008h,000h,000h,000h,000h,001h,00fh,069h,02dh,00ch,000h,000h,000h,000h,007h,0e1h	; 645b  .......i-.......
	defb 03ch,02dh,087h,00ch,000h,000h,001h,03ch,05ah,096h,0a5h,0b4h,087h,000h,000h,003h	; 646b  <-.....<Z.......
	defb 0e1h,0f0h,0c3h,0f0h,096h,0e1h,008h,000h,016h,0d2h,078h,0e1h,03ch,0f0h,0d2h,00ch	; 647b  ..........x.<...
	defb 001h,03ch,0a5h,0a5h,087h,01eh,0f0h,0e1h,084h,003h,0f0h,0f0h,05ah,078h,0c3h,01eh	; 648b  .<..........Zx..
	defb 03ch,084h,00dh,01eh,0f0h,0e1h,0a5h,0b4h,0c3h,05ah,00ch,04bh,001h,00fh,03ch,0d2h	; 649b  <........Z.K..<.
	defb 05ah,078h,087h,008h,03ch,00fh,01eh,0e1h,0a5h,0b4h,0a5h,0f0h,00ch,007h,0f0h,0f0h	; 64ab  Zx..<...........
	defb 05ah,078h,0f0h,0f0h,0f0h,084h,001h,03ch,0f0h,0f0h,0f0h,0e1h,00fh,00fh,00ch,000h	; 64bb  Zx.....<........
	defb 007h,00fh,00fh,00fh,00fh,000h,000h,000h	; 64cb  ........

; ----------------------------------------------------------------------
; DATOS pterodactilo_3: Alas abajo
;   0x64d3..0x65bf  (236 bytes)
DATA_pterodactilo_3:
	defb 009h,01ah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64d3  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 64e3  ................
	defb 000h,007h,00ch,000h,000h,000h,000h,000h,000h,000h,03ch,086h,000h,000h,000h,000h	; 64f3  ..........<.....
	defb 000h,000h,000h,069h,0c3h,000h,000h,000h,000h,000h,000h,000h,069h,069h,008h,000h	; 6503  ...i........ii..
	defb 000h,000h,000h,000h,000h,069h,069h,00ch,000h,000h,000h,000h,001h,00fh,03ch,02dh	; 6513  .....ii.......<-
	defb 087h,00ch,000h,000h,000h,007h,0e1h,01ah,0a5h,0b4h,087h,000h,000h,001h,03ch,05ah	; 6523  ..............<Z
	defb 087h,0f0h,096h,0e1h,008h,000h,003h,0e1h,0a5h,0e1h,03ch,0f0h,0d2h,00ch,000h,016h	; 6533  ..........<.....
	defb 0d2h,078h,0f0h,078h,0f0h,0e1h,084h,001h,03ch,0a5h,0e1h,078h,02dh,0f0h,03ch,084h	; 6543  .x.x....<..x-.<.
	defb 003h,0f0h,0f0h,05ah,086h,016h,069h,05ah,00ch,001h,03ch,0f0h,0a5h,0e1h,009h,00fh	; 6553  ...Z..iZ..<.....
	defb 04bh,008h,000h,007h,01eh,0d2h,078h,087h,000h,00ch,000h,000h,000h,003h,078h,0a5h	; 6563  K.....x.......x.
	defb 0e1h,00ch,000h,000h,000h,000h,000h,03ch,0d2h,05ah,087h,000h,000h,00eh,000h,003h	; 6573  .......<.Z......
	defb 078h,0a5h,0a5h,0e1h,008h,000h,04bh,008h,01eh,0f0h,05ah,05ah,078h,008h,000h,03ch	; 6583  x.....K...ZZx..<
	defb 00fh,078h,0a5h,0b4h,0f0h,0b4h,00ch,000h,007h,0f0h,0f0h,05ah,0f0h,0f0h,0f0h,084h	; 6593  .x.........Z....
	defb 000h,001h,03ch,0a5h,0b4h,0e1h,00fh,078h,084h,000h,000h,007h,0f0h,0f0h,00fh,000h	; 65a3  ..<....x........
	defb 00fh,00ch,000h,000h,001h,00fh,00fh,008h,000h,000h,000h,000h	; 65b3  ............

; ----------------------------------------------------------------------
; DATOS pterodactilo_4: De frente
;   0x65bf..0x66ab  (236 bytes)
DATA_pterodactilo_4:
	defb 009h,01ah,000h,001h,00fh,000h,000h,000h,000h,000h,000h,000h,003h,0e1h,008h,000h	; 65bf  ................
	defb 000h,000h,000h,000h,000h,012h,0b4h,00ch,000h,000h,000h,000h,000h,000h,012h,096h	; 65cf  ................
	defb 086h,007h,00fh,000h,000h,000h,000h,012h,087h,087h,03ch,0a5h,000h,000h,000h,000h	; 65df  ..........<.....
	defb 003h,0c3h,0a5h,0f0h,0e1h,000h,000h,000h,000h,003h,069h,0a5h,0e1h,0e1h,008h,000h	; 65ef  ..........i.....
	defb 000h,000h,01eh,03ch,0e1h,0d2h,04bh,00fh,00ch,000h,001h,078h,087h,078h,096h,01eh	; 65ff  ...<..K....x.x..
	defb 087h,086h,000h,003h,0f0h,0e1h,0f0h,00dh,078h,069h,04ah,000h,012h,0e1h,069h,05ah	; 660f  ........xiJ...iZ
	defb 00ch,02dh,096h,00fh,000h,016h,078h,087h,02dh,086h,016h,069h,069h,000h,034h,0a5h	; 661f  .-....x.-..ii.4.
	defb 0f0h,087h,00eh,003h,096h,0e1h,008h,034h,05ah,05ah,0f0h,087h,00dh,078h,0f0h,008h	; 662f  .......4ZZ...x..
	defb 02dh,0f0h,0a5h,0a5h,0f0h,0c3h,03ch,0f0h,008h,078h,078h,0f0h,05ah,05ah,078h,096h	; 663f  -.....<..xx.ZZx.
	defb 0e1h,008h,069h,0e1h,078h,0b4h,0a5h,0b4h,0e1h,0d2h,008h,05ah,0c3h,03ch,078h,0f0h	; 664f  ..i.x......Z.<x.
	defb 05ah,078h,069h,008h,078h,0c2h,016h,0e1h,078h,0b4h,0b4h,087h,000h,078h,086h,003h	; 665f  Zxi.x...x....x..
	defb 0c3h,03ch,078h,0d2h,086h,000h,078h,00ch,001h,086h,016h,0f0h,0f0h,0c2h,000h,04bh	; 666f  .<x...x........K
	defb 008h,001h,084h,012h,0c3h,078h,0c2h,000h,00eh,000h,001h,00ch,003h,086h,01eh,0c2h	; 667f  .....x..........
	defb 000h,004h,000h,000h,008h,001h,084h,003h,04ah,000h,000h,000h,000h,000h,001h,00ch	; 668f  ........J.......
	defb 000h,00eh,000h,000h,000h,000h,000h,000h,008h,000h,006h,000h	; 669f  ............

; ----------------------------------------------------------------------
; DATOS pterodactilo_5: De frente
;   0x66ab..0x6773  (200 bytes)
DATA_pterodactilo_5:
	defb 009h,016h,000h,000h,000h,007h,00ch,000h,000h,000h,000h,000h,000h,000h,03ch,086h	; 66ab  ..............<.
	defb 000h,000h,000h,000h,000h,000h,000h,069h,0c3h,000h,000h,000h,000h,000h,000h,000h	; 66bb  .......i........
	defb 069h,069h,008h,000h,000h,000h,000h,000h,001h,069h,02dh,00ch,000h,000h,000h,000h	; 66cb  ii.......i-.....
	defb 000h,003h,03ch,02dh,087h,00ch,000h,000h,000h,001h,01eh,0d2h,0a5h,0b4h,087h,000h	; 66db  ..<-............
	defb 000h,000h,007h,0f0h,087h,0f0h,096h,0e1h,008h,000h,001h,03ch,0f0h,0e1h,03ch,0f0h	; 66eb  ...........<..<.
	defb 0f0h,00ch,000h,003h,0e1h,00fh,00fh,01eh,087h,01eh,084h,000h,016h,0f0h,0f0h,0f0h	; 66fb  ................
	defb 0e1h,03ch,0e1h,00eh,000h,03ch,0e1h,0a5h,0a5h,0f0h,0f0h,0f0h,087h,000h,078h,05ah	; 670b  .<...<........xZ
	defb 05ah,05ah,05ah,078h,0f0h,0e1h,008h,069h,0f0h,0f0h,0a5h,0a5h,0a5h,0b4h,0f0h,008h	; 671b  ZZZx...i........
	defb 05ah,078h,01eh,0d2h,0f0h,0d2h,05ah,078h,00ch,069h,0e1h,00bh,0f0h,096h,0e1h,0f0h	; 672b  Zx....Zx.i......
	defb 0b4h,084h,05ah,0c3h,001h,078h,00fh,0f0h,0f0h,0d2h,084h,078h,0c2h,000h,069h,009h	; 673b  ..Z..x.....x..i.
	defb 078h,087h,0f0h,084h,03ch,086h,000h,04bh,000h,069h,00dh,03ch,084h,034h,00ch,000h	; 674b  x...<..K.i.<.4..
	defb 00eh,000h,04bh,000h,007h,084h,016h,008h,000h,004h,000h,00eh,000h,001h,00ch,003h	; 675b  ..K.............
	defb 000h,000h,000h,000h,004h,000h,000h,00ch	; 676b  ........

; ----------------------------------------------------------------------
; DATOS suelto_pterodactilo: Otro de frente, que nadie pinta
;   0x6773..0x683b  (200 bytes)
DATA_suelto_pterodactilo:
	defb 009h,016h,000h,000h,000h,007h,00bh,00ch,000h,000h,000h,000h,000h,000h,03ch,096h	; 6773  ..............<.
	defb 086h,000h,000h,000h,000h,000h,000h,069h,0c3h,0c2h,000h,000h,000h,000h,000h,000h	; 6783  .......i........
	defb 069h,069h,04ah,000h,000h,000h,000h,000h,000h,069h,02dh,04ah,000h,000h,000h,000h	; 6793  iiJ......i-J....
	defb 000h,000h,03ch,00fh,00eh,000h,000h,000h,000h,000h,003h,01eh,0b4h,084h,000h,000h	; 67a3  ..<.............
	defb 000h,000h,000h,01eh,087h,05ah,087h,008h,000h,000h,000h,001h,078h,0e1h,0c3h,0b4h	; 67b3  .....Z......x...
	defb 00eh,000h,000h,000h,003h,087h,00fh,0f0h,0f0h,0c3h,000h,000h,000h,016h,0f0h,0e1h	; 67c3  ................
	defb 00fh,078h,069h,00ch,000h,000h,034h,0a5h,0b4h,0e1h,02dh,00fh,086h,000h,000h,03ch	; 67d3  .xi...4...-....<
	defb 078h,05ah,05ah,096h,02dh,04bh,000h,000h,078h,0f0h,0a5h,0a5h,0e1h,02dh,0a5h,008h	; 67e3  xZZ.-K..x....-..
	defb 000h,069h,03ch,0d2h,0d2h,078h,01eh,05ah,008h,000h,078h,0c3h,0f0h,0e1h,0a5h,0c3h	; 67f3  .i<..x.Z..x.....
	defb 0a5h,008h,000h,078h,0e1h,078h,0f0h,0d2h,069h,05ah,00ch,000h,078h,0c3h,069h,03ch	; 6803  ...x.x..iZ..x.i<
	defb 0f0h,0a5h,0a5h,084h,000h,078h,086h,04bh,016h,096h,0e1h,05ah,00ch,000h,03ch,00ch	; 6813  .....x.K...Z..<.
	defb 00eh,012h,00fh,069h,00fh,084h,000h,025h,008h,004h,003h,009h,04bh,001h,00ch,000h	; 6823  ...i...%....K...
	defb 003h,000h,000h,001h,000h,00eh,000h,008h	; 6833  ........

; ----------------------------------------------------------------------
; DATOS letras: 50 de 8 por 8, de 16 bytes: tapa y tinta
;   0x683b..0x6b5b  (800 bytes)
DATA_letras:
	defb 00fh,00fh,078h,0e1h,069h,069h,069h,0e1h,078h,069h,069h,069h,078h,0e1h,00fh,00fh	; 683b  ..x.iii.xiiix...
	defb 001h,00eh,003h,0c2h,012h,0c2h,003h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,00eh	; 684b  ................
	defb 00fh,00fh,078h,0e1h,069h,069h,00fh,069h,078h,0e1h,069h,00fh,078h,0e1h,00fh,00fh	; 685b  ..x.ii.ix.i.x...
	defb 00fh,00fh,078h,0e1h,069h,069h,00fh,0c3h,00fh,069h,069h,069h,078h,0e1h,00fh,00fh	; 686b  ..x.ii...iiix...
	defb 000h,00fh,00fh,069h,069h,069h,069h,069h,078h,0e1h,00fh,069h,000h,069h,000h,00fh	; 687b  ...iiiiix..i.i..
	defb 00fh,00eh,078h,0c2h,069h,00fh,078h,0e1h,00fh,069h,069h,069h,078h,0e1h,00fh,00fh	; 688b  ..x.i.x..iiix...
	defb 00fh,00eh,078h,0c2h,069h,00fh,078h,0e1h,069h,069h,069h,069h,078h,0e1h,00fh,00fh	; 689b  ..x.i.x.iiiix...
	defb 00fh,00fh,078h,0e1h,069h,069h,00fh,069h,003h,0c3h,012h,086h,012h,084h,003h,00ch	; 68ab  ..x.ii.i........
	defb 00fh,00fh,078h,0e1h,069h,069h,03ch,0c3h,069h,069h,069h,069h,078h,0e1h,00fh,00fh	; 68bb  ..x.ii<.iiiix...
	defb 00fh,00fh,078h,0e1h,069h,069h,078h,0e1h,00fh,069h,007h,069h,034h,0e1h,007h,00fh	; 68cb  ..x.iix..i.i4...
	defb 00fh,00fh,078h,0e1h,069h,069h,078h,0e1h,069h,069h,069h,069h,069h,069h,00fh,00fh	; 68db  ..x.iix.iiiiii..
	defb 00fh,00fh,078h,0e1h,069h,069h,078h,0c3h,069h,069h,069h,069h,078h,0e1h,00fh,00fh	; 68eb  ..x.iix.iiiix...
	defb 00fh,00fh,078h,0e1h,069h,069h,069h,00fh,069h,00fh,069h,069h,078h,0e1h,00fh,00fh	; 68fb  ..x.iii.i.iix...
	defb 00fh,00fh,078h,0e1h,069h,069h,069h,069h,069h,069h,069h,0c3h,078h,086h,00fh,00ch	; 690b  ..x.iiiiiii.x...
	defb 00fh,00fh,078h,0e1h,069h,069h,078h,00fh,069h,00fh,069h,069h,078h,0e1h,00fh,00fh	; 691b  ..x.iix.i.iix...
	defb 00fh,00fh,078h,0e1h,069h,069h,078h,00fh,069h,008h,069h,000h,069h,000h,00fh,000h	; 692b  ..x.iix.i.i.i...
	defb 00fh,00fh,078h,0e1h,069h,069h,069h,00fh,069h,0e1h,069h,069h,078h,0e1h,00fh,00fh	; 693b  ..x.iii.i.iix...
	defb 00fh,00fh,069h,069h,069h,069h,078h,0e1h,069h,069h,069h,069h,069h,069h,00fh,00fh	; 694b  ..iiiix.iiiiii..
	defb 003h,00ch,012h,084h,012h,084h,012h,084h,012h,084h,012h,084h,012h,084h,003h,00ch	; 695b  ................
	defb 000h,00fh,000h,069h,000h,069h,00fh,069h,069h,069h,069h,069h,078h,0e1h,00fh,00fh	; 696b  ...i.i.iiiiix...
	defb 00fh,00fh,069h,069h,069h,0c3h,078h,086h,069h,0c3h,069h,069h,069h,069h,00fh,00fh	; 697b  ..iii.x.i.iiii..
	defb 00fh,000h,069h,000h,069h,000h,069h,000h,069h,00fh,069h,069h,078h,0e1h,00fh,00fh	; 698b  ..i.i.i.i.iix...
	defb 00fh,00fh,069h,069h,078h,0e1h,078h,0e1h,078h,0e1h,069h,069h,069h,069h,00fh,00fh	; 699b  ..iix.x.x.iiii..
	defb 00fh,00fh,078h,0e1h,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,00fh,00fh	; 69ab  ..x.iiiiiiiiii..
	defb 00fh,00fh,078h,0e1h,069h,069h,069h,069h,069h,069h,069h,069h,078h,0e1h,00fh,00fh	; 69bb  ..x.iiiiiiiix...
	defb 00fh,00fh,078h,0e1h,069h,069h,078h,0e1h,069h,00fh,069h,000h,069h,000h,00fh,000h	; 69cb  ..x.iix.i.i.i...
	defb 00fh,00fh,078h,0e1h,069h,069h,069h,069h,069h,069h,078h,0c3h,00fh,069h,000h,00fh	; 69db  ..x.iiiiiix..i..
	defb 00fh,00fh,078h,0e1h,069h,069h,078h,0c3h,069h,069h,069h,069h,069h,069h,00fh,00fh	; 69eb  ..x.iix.iiiiii..
	defb 00fh,00fh,078h,0e1h,069h,00fh,078h,0e1h,00fh,069h,069h,069h,078h,0e1h,00fh,00fh	; 69fb  ..x.i.x..iiix...
	defb 00fh,00fh,078h,0e1h,01eh,087h,012h,084h,012h,084h,012h,084h,012h,084h,003h,00ch	; 6a0b  ..x.............
	defb 00fh,00fh,069h,069h,069h,069h,069h,069h,069h,069h,069h,069h,078h,0e1h,00fh,00fh	; 6a1b  ..iiiiiiiiiix...
	defb 00fh,00fh,069h,069h,069h,069h,069h,0c3h,078h,086h,078h,00ch,069h,008h,00fh,000h	; 6a2b  ..iiiii.x.x.i...
	defb 00fh,00fh,069h,069h,069h,069h,078h,0e1h,078h,0e1h,078h,0e1h,069h,069h,00fh,00fh	; 6a3b  ..iiiix.x.x.ii..
	defb 00fh,00fh,069h,069h,03ch,0c3h,016h,086h,03ch,0c3h,069h,069h,069h,069h,00fh,00fh	; 6a4b  ..ii<...<.iiii..
	defb 00fh,00fh,069h,069h,069h,069h,078h,0e1h,00fh,069h,069h,069h,078h,0e1h,00fh,00fh	; 6a5b  ..iiiix..iiix...
	defb 00fh,00fh,078h,0e1h,00fh,0c3h,016h,086h,03ch,00fh,069h,069h,078h,0e1h,00fh,00fh	; 6a6b  ..x.....<.iix...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,034h,008h,034h,008h,007h,008h	; 6a7b  ..........4.4...
	defb 00fh,00eh,0f0h,0c2h,0f0h,0c2h,0f0h,0c2h,0f0h,0c2h,0f0h,0c2h,0f0h,0c2h,00fh,00eh	; 6a8b  ................
	defb 00fh,00fh,078h,0e1h,04bh,069h,01eh,0e1h,012h,087h,003h,00ch,012h,084h,003h,00ch	; 6a9b  ..x.Ki..........
	defb 00fh,00fh,078h,0e1h,00fh,00fh,078h,0e1h,069h,069h,069h,069h,069h,069h,00fh,00fh	; 6aab  ..x...x.iiiiii..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6abb  ................
	defb 000h,000h,007h,008h,034h,008h,034h,008h,007h,008h,034h,008h,034h,008h,007h,008h	; 6acb  ....4.4...4.4...
	defb 000h,000h,007h,00bh,034h,01eh,034h,03ch,007h,078h,003h,0e1h,016h,0c3h,034h,086h	; 6adb  ....4.4<.x....4.
	defb 000h,000h,00dh,00eh,087h,0c2h,0c3h,0c2h,0e1h,00eh,078h,00ch,03ch,086h,016h,0c2h	; 6aeb  ..........x.<...
	defb 016h,0c2h,03ch,086h,078h,00ch,0e1h,00eh,0c3h,0c2h,087h,0c2h,00dh,00eh,000h,000h	; 6afb  ..<.x...........
	defb 034h,086h,016h,0c3h,003h,0e1h,007h,078h,034h,03ch,034h,01eh,007h,00bh,000h,000h	; 6b0b  4......x4<4.....
	defb 034h,008h,034h,008h,034h,008h,034h,008h,034h,008h,034h,008h,034h,008h,034h,008h	; 6b1b  4.4.4.4.4.4.4.4.
	defb 000h,000h,00fh,00fh,0f0h,0f0h,0f0h,0f0h,00fh,00fh,000h,000h,000h,000h,000h,000h	; 6b2b  ................
	defb 001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h,001h,0c2h	; 6b3b  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,00fh,0f0h,0f0h,0f0h,0f0h,00fh,00fh,000h,000h	; 6b4b  ................

; ----------------------------------------------------------------------
; DATOS griegas: Once de 16 por 16: de alfa a fi, y el cursor
;   0x6b5b..0x6e1b  (704 bytes)
DATA_griegas:
	defb 000h,000h,000h,000h,000h,00fh,00ch,00fh,003h,078h,087h,069h,016h,0f0h,0e1h,0e1h	; 6b5b  .........x.i....
	defb 03ch,087h,078h,0c3h,078h,00ch,03ch,086h,069h,008h,016h,084h,069h,000h,016h,084h	; 6b6b  <.x.x.<.i...i...
	defb 069h,000h,034h,00ch,069h,008h,034h,008h,078h,00ch,03ch,00ch,03ch,087h,078h,087h	; 6b7b  i.4.i.4.x.<.<.x.
	defb 016h,0f0h,0e1h,0e1h,003h,078h,087h,069h,000h,00fh,00ch,00fh,000h,000h,000h,000h	; 6b8b  .....x.i........
	defb 001h,00fh,00ch,000h,003h,0f0h,087h,000h,012h,0f0h,0e1h,008h,016h,087h,078h,008h	; 6b9b  ..............x.
	defb 034h,00ch,03ch,008h,034h,00bh,078h,008h,034h,01eh,0e1h,008h,034h,078h,0c3h,000h	; 6bab  4.<.4.x.4...4x..
	defb 034h,01eh,0e1h,008h,034h,00fh,078h,00ch,034h,008h,03ch,084h,034h,00ch,03ch,084h	; 6bbb  4...4.x.4.<.4.<.
	defb 034h,087h,078h,00ch,034h,0f0h,0e1h,008h,034h,078h,087h,000h,007h,007h,00ch,000h	; 6bcb  4.x.4...4x......
	defb 000h,000h,000h,000h,007h,00ch,000h,000h,03ch,086h,003h,00ch,078h,0c2h,016h,084h	; 6bdb  ........<...x...
	defb 04bh,0c3h,03ch,00ch,00fh,069h,069h,008h,004h,069h,0c3h,000h,000h,03ch,086h,000h	; 6beb  K.<..ii..i...<..
	defb 000h,03ch,00ch,000h,001h,078h,00ch,000h,003h,0d2h,084h,000h,016h,096h,087h,00ch	; 6bfb  .<...x..........
	defb 03ch,00fh,0c3h,084h,069h,009h,0f0h,084h,00fh,001h,078h,00ch,006h,000h,00fh,008h	; 6c0b  <...i.....x.....
	defb 000h,00fh,00eh,000h,001h,078h,0c3h,008h,001h,0e1h,078h,00ch,001h,0c3h,01eh,084h	; 6c1b  .....x....x.....
	defb 001h,069h,00bh,084h,000h,03ch,00dh,00ch,003h,078h,087h,000h,016h,0f0h,0e1h,008h	; 6c2b  .i...<...x......
	defb 03ch,087h,078h,00ch,078h,00ch,03ch,084h,078h,008h,034h,084h,078h,00ch,03ch,084h	; 6c3b  <.x.x.<.x.4.x.<.
	defb 03ch,087h,078h,00ch,016h,0f0h,0e1h,008h,003h,078h,087h,000h,000h,00fh,00ch,000h	; 6c4b  <.x......x......
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00eh,000h,003h,078h,0c3h,008h	; 6c5b  .............x..
	defb 016h,0f0h,0f0h,00ch,034h,0c3h,01eh,084h,034h,086h,003h,00ch,034h,0c3h,008h,000h	; 6c6b  ....4...4...4...
	defb 016h,0f0h,00eh,000h,003h,0f0h,0c3h,000h,016h,0c3h,00eh,000h,034h,086h,001h,00ch	; 6c7b  ............4...
	defb 034h,0c3h,00fh,084h,016h,0f0h,0f0h,00ch,003h,078h,0c3h,008h,000h,00fh,00eh,000h	; 6c8b  4........x......
	defb 000h,003h,00ch,000h,000h,012h,084h,000h,000h,01eh,087h,000h,003h,078h,0e1h,00ch	; 6c9b  .............x..
	defb 016h,0f0h,0f0h,086h,03ch,096h,096h,0c3h,078h,01eh,087h,0e1h,078h,01ah,085h,0e1h	; 6cab  ....<...x...x...
	defb 078h,01ah,085h,0e1h,078h,01eh,087h,0e1h,03ch,096h,096h,0c3h,016h,0f0h,0f0h,086h	; 6cbb  x...x...<.......
	defb 003h,078h,0e1h,00ch,000h,01eh,087h,000h,000h,012h,084h,000h,000h,003h,00ch,000h	; 6ccb  .x..............
	defb 000h,000h,000h,000h,007h,00ch,000h,000h,03ch,086h,003h,00ch,078h,0c2h,016h,084h	; 6cdb  ........<...x...
	defb 04bh,0c2h,03ch,00ch,00fh,069h,069h,008h,004h,069h,0c3h,000h,000h,03ch,086h,000h	; 6ceb  K.<..ii..i...<..
	defb 000h,034h,00ch,000h,000h,034h,008h,000h,000h,03ch,008h,000h,000h,069h,008h,000h	; 6cfb  .4...4...<...i..
	defb 000h,069h,000h,000h,000h,069h,000h,000h,000h,069h,000h,000h,000h,00fh,000h,000h	; 6d0b  .i...i...i......
	defb 000h,000h,000h,000h,007h,00ch,007h,00ch,03ch,087h,03ch,086h,078h,0c3h,0f0h,0c3h	; 6d1b  ........<.<.x...
	defb 04bh,0d2h,0c3h,0e1h,00fh,078h,00fh,069h,004h,069h,008h,069h,000h,069h,000h,069h	; 6d2b  K....x.i.i.i.i.i
	defb 000h,069h,000h,069h,000h,069h,000h,069h,000h,069h,000h,069h,000h,069h,000h,069h	; 6d3b  .i.i.i.i.i.i.i.i
	defb 000h,069h,000h,069h,000h,00fh,000h,069h,000h,000h,000h,069h,000h,000h,000h,00fh	; 6d4b  .i.i...i...i....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,007h,008h,000h,000h,03ch,008h,000h	; 6d5b  .............<..
	defb 001h,078h,008h,000h,000h,03ch,008h,000h,000h,034h,008h,000h,000h,034h,008h,000h	; 6d6b  .x...<...4...4..
	defb 000h,034h,008h,000h,000h,034h,008h,000h,000h,034h,00fh,008h,000h,034h,096h,008h	; 6d7b  .4...4...4...4..
	defb 000h,034h,0e1h,008h,000h,016h,0c3h,000h,000h,003h,00eh,000h,000h,000h,000h,000h	; 6d8b  .4..............
	defb 000h,000h,000h,000h,000h,00fh,00fh,000h,003h,04bh,0e1h,00ch,016h,096h,0f0h,086h	; 6d9b  .........K......
	defb 03ch,01eh,096h,0c3h,078h,01ah,087h,0e1h,078h,01ah,085h,0e1h,078h,01eh,087h,0e1h	; 6dab  <...x...x...x...
	defb 03ch,096h,096h,0c3h,016h,0f0h,0f0h,086h,003h,078h,0e1h,00ch,000h,01eh,087h,000h	; 6dbb  <........x......
	defb 000h,012h,084h,000h,000h,012h,084h,000h,000h,012h,084h,000h,000h,003h,00ch,000h	; 6dcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ddb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6deb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00fh,00fh,00fh,00eh	; 6dfb  ................
	defb 078h,0f0h,0f0h,0c2h,078h,0f0h,0f0h,0c2h,00fh,00fh,00fh,00eh,000h,000h,000h,000h	; 6e0b  x...x...........

; ----------------------------------------------------------------------
; DATOS fondo_de_ventanas: 32 por 32 puntos
;   0x6e1b..0x6e9d  (130 bytes)
DATA_fondo_de_ventanas:
	defb 008h,0a0h,05fh,0ffh,0ffh,055h,0ffh,0ffh,0fah,0aah,0ffh,0ffh,055h,055h,0ffh,0eah	; 6e1b  .._..U......UU..
	defb 0aah,0afh,0ffh,0d5h,045h,07fh,0feh,0a8h,08bh,0ffh,0fdh,050h,017h,0ffh,0eah,0a0h	; 6e2b  ....E......P....
	defb 02fh,0ffh,055h,040h,05fh,0fdh,0aah,000h,0bfh,0eah,054h,005h,0ffh,055h,0a0h,02bh	; 6e3b  /.U@_.....T..U.+
	defb 0fah,0a8h,041h,057h,0f5h,041h,08ah,0afh,0eah,002h,055h,07fh,0d4h,005h,0aah,0ffh	; 6e4b  ..AW.A....U.....
	defb 0e8h,00ah,057h,0ffh,0d0h,055h,0bfh,0ffh,0a0h,0aah,0ffh,0fdh,001h,055h,0ffh,0fah	; 6e5b  ..W..U.......U..
	defb 002h,0afh,0ffh,0f4h,005h,05fh,0ffh,0a8h,02ah,0bfh,0ffh,050h,055h,0ffh,0feh,0a0h	; 6e6b  ....._..*..PU...
	defb 0afh,0feh,0fdh,041h,05fh,0f5h,0fah,082h,0bfh,0abh,0f5h,015h,07fh,057h,0aah,0abh	; 6e7b  ...A_........W..
	defb 0fah,0afh,055h,05fh,0f5h,07fh,0aah,0ffh,0eah,0feh,057h,0ffh,0d7h,0f5h,0afh,0ffh	; 6e8b  ..U_......W.....
	defb 0bfh,0eah	; 6e9b

; ----------------------------------------------------------------------
; DATOS escudo: La P
;   0x6e9d..0x700a  (365 bytes)
DATA_escudo:
	defb 00bh,021h,0f0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0f0h,030h,0e0h,010h	; 6e9d  .!...........0..
	defb 050h,050h,050h,050h,050h,040h,070h,0c0h,080h,0f0h,0c0h,020h,000h,000h,000h,020h	; 6ead  PPPPP@p.... ... 
	defb 030h,0f0h,020h,040h,030h,0f0h,090h,0f0h,0f0h,0f0h,090h,0f0h,0c0h,040h,020h,0c0h	; 6ebd  0. @0........@ .
	defb 0f0h,0d0h,0c0h,000h,010h,0e0h,0f0h,000h,080h,020h,030h,0f0h,010h,0e0h,070h,0e0h	; 6ecd  ......... 0...p.
	defb 070h,070h,0d0h,000h,010h,000h,0f0h,080h,060h,060h,030h,030h,0b0h,020h,000h,000h	; 6edd  pp......``00. ..
	defb 090h,030h,0e0h,060h,060h,010h,090h,080h,040h,000h,000h,080h,080h,0f0h,060h,060h	; 6eed  .0.``...@.....``
	defb 010h,090h,0a0h,0a0h,000h,000h,040h,040h,030h,060h,060h,010h,090h,090h,040h,000h	; 6efd  ......@@0``...@.
	defb 000h,020h,0a0h,0f0h,060h,060h,030h,030h,0a0h,080h,000h,000h,020h,050h,030h,060h	; 6f0d  . ..``00.... P0`
	defb 070h,0e0h,070h,050h,000h,000h,000h,010h,020h,080h,060h,000h,010h,0e0h,0a0h,000h	; 6f1d  p.pP.... .`.....
	defb 000h,000h,000h,090h,050h,060h,070h,0f0h,090h,040h,000h,000h,000h,000h,080h,0a0h	; 6f2d  ....P`p..@......
	defb 060h,060h,000h,020h,0a0h,000h,000h,000h,000h,040h,040h,060h,060h,010h,050h,040h	; 6f3d  ``. .....@@``.P@
	defb 000h,000h,000h,000h,020h,090h,0e0h,070h,0a0h,020h,080h,000h,000h,000h,000h,000h	; 6f4d  .... ..p. ......
	defb 010h,0c0h,030h,0b0h,0c0h,000h,000h,000h,000h,000h,070h,0d0h,0f0h,0f0h,0b0h,0f0h	; 6f5d  ..0.......p.....
	defb 0c0h,000h,000h,000h,000h,000h,0e0h,000h,000h,070h,0f0h,000h,000h,000h,000h,000h	; 6f6d  .........p......
	defb 000h,070h,0f0h,020h,0f0h,0c0h,000h,000h,000h,000h,000h,010h,0f0h,0c0h,050h,030h	; 6f7d  .p. ..........P0
	defb 0f0h,080h,000h,000h,000h,000h,0f0h,0f0h,020h,0a0h,080h,0f0h,0f0h,000h,000h,000h	; 6f8d  ........ .......
	defb 0f0h,0f0h,0c0h,050h,050h,050h,030h,0f0h,0f0h,000h,000h,070h,0f0h,010h,020h,0a0h	; 6f9d  ...PPP0....p.. .
	defb 0a0h,000h,0f0h,0e0h,000h,000h,030h,0c0h,000h,090h,050h,040h,000h,030h,0c0h,000h	; 6fad  ......0...P@.0..
	defb 000h,010h,000h,000h,080h,0a0h,0a0h,000h,000h,080h,000h,000h,000h,000h,000h,040h	; 6fbd  ...............@
	defb 050h,040h,000h,000h,000h,000h,000h,000h,000h,000h,020h,0a0h,080h,000h,000h,000h	; 6fcd  P@........ .....
	defb 000h,000h,000h,000h,000h,020h,050h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6fdd  ..... P.........
	defb 010h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,080h,000h,000h,000h	; 6fed  . ..............
	defb 000h,000h,000h,000h,000h,000h,000h,0a0h,000h,000h,000h,000h,000h	; 6ffd  .............

; ----------------------------------------------------------------------
; DATOS letra_p
;   0x700a..0x7066  (92 bytes)
DATA_letra_p:
	defb 005h,012h,007h,00fh,00fh,00eh,000h,078h,0f0h,0f0h,0e1h,008h,078h,00fh,00fh,078h	; 700a  .......x....x..x
	defb 084h,078h,096h,0f0h,096h,0c2h,016h,096h,087h,0c3h,0e1h,012h,096h,084h,069h,069h	; 701a  .x............ii
	defb 012h,096h,084h,069h,069h,012h,096h,084h,069h,069h,012h,096h,087h,0c3h,0e1h,012h	; 702a  ...ii...ii......
	defb 096h,0f0h,096h,0c2h,012h,087h,00fh,078h,084h,012h,096h,0f0h,0e1h,008h,012h,096h	; 703a  .......x........
	defb 087h,00eh,000h,016h,096h,086h,000h,000h,078h,096h,0e1h,000h,000h,078h,00fh,0e1h	; 704a  ........x....x..
	defb 000h,000h,078h,0f0h,0e1h,000h,000h,007h,00fh,00eh,000h,000h	; 705a  ..x.........

; ----------------------------------------------------------------------
; DATOS letra_g
;   0x7066..0x70c2  (92 bytes)
DATA_letra_g:
	defb 005h,012h,000h,003h,00fh,00ch,000h,000h,03ch,0f0h,0c3h,000h,001h,0e1h,00fh,078h	; 7066  ........<......x
	defb 008h,012h,096h,0f0h,096h,084h,034h,03ch,00fh,0c3h,0c2h,034h,02dh,000h,04bh,0c2h	; 7076  ......4<...4-.K.
	defb 069h,069h,000h,078h,0c2h,069h,069h,007h,00fh,00eh,069h,069h,078h,0f0h,0e1h,069h	; 7086  ii.x.ii...iix..i
	defb 069h,078h,00fh,069h,069h,069h,078h,0e1h,069h,069h,069h,007h,069h,069h,034h,02dh	; 7096  ix.iiix.iii.ii4-
	defb 000h,04bh,0c2h,034h,03ch,00fh,0c3h,0c2h,012h,096h,0f0h,096h,084h,001h,0e1h,00fh	; 70a6  .K.4<...........
	defb 078h,008h,000h,03ch,0f0h,0c3h,000h,000h,003h,00fh,00ch,000h	; 70b6  x..<........

; ----------------------------------------------------------------------
; DATOS letra_a
;   0x70c2..0x7130  (110 bytes)
DATA_letra_a:
	defb 006h,012h,000h,000h,00fh,00fh,000h,000h,000h,003h,0f0h,0f0h,00ch,000h,000h,034h	; 70c2  ...............4
	defb 087h,01eh,0c2h,000h,000h,069h,078h,0e1h,069h,000h,001h,0c3h,0c3h,03ch,03ch,008h	; 70d2  .....ix.i....<<.
	defb 001h,0c3h,084h,012h,03ch,008h,012h,096h,084h,012h,096h,084h,012h,096h,084h,012h	; 70e2  ....<...........
	defb 096h,084h,012h,096h,087h,01eh,096h,084h,012h,096h,0f0h,0f0h,096h,084h,012h,087h	; 70f2  ................
	defb 00fh,00fh,01eh,084h,012h,096h,0f0h,0f0h,096h,084h,012h,096h,087h,01eh,096h,084h	; 7102  ................
	defb 016h,096h,086h,016h,096h,086h,078h,096h,0e1h,078h,096h,0e1h,078h,00fh,0e1h,078h	; 7112  ......x..x..x..x
	defb 00fh,0e1h,078h,0f0h,0e1h,078h,0f0h,0e1h,007h,00fh,00eh,007h,00fh,00eh	; 7122  ..x..x........

; ----------------------------------------------------------------------
; DATOS letra_b
;   0x7130..0x718c  (92 bytes)
DATA_letra_b:
	defb 005h,012h,007h,00fh,00fh,00eh,000h,078h,0f0h,0f0h,0e1h,008h,078h,00fh,00fh,03ch	; 7130  .......x....x..<
	defb 084h,078h,096h,0f0h,0c3h,0c2h,016h,096h,087h,0e1h,069h,012h,096h,084h,069h,069h	; 7140  .x........i...ii
	defb 012h,096h,084h,069h,069h,012h,096h,087h,0e1h,0c2h,012h,096h,0f0h,0d2h,084h,012h	; 7150  ...ii...........
	defb 096h,0f0h,03ch,008h,012h,096h,087h,0d2h,084h,012h,096h,084h,069h,0c2h,012h,096h	; 7160  ..<.........i...
	defb 084h,069h,069h,016h,096h,087h,0e1h,069h,078h,096h,0f0h,0c3h,0c2h,078h,00fh,00fh	; 7170  .ii....ix....x..
	defb 03ch,084h,078h,0f0h,0f0h,0e1h,008h,007h,00fh,00fh,00eh,000h	; 7180  <.x.........

; ----------------------------------------------------------------------
; DATOS letra_o
;   0x718c..0x71e8  (92 bytes)
DATA_letra_o:
	defb 005h,012h,000h,003h,00fh,00ch,000h,000h,03ch,0f0h,0c3h,000h,001h,0e1h,00fh,078h	; 718c  ........<......x
	defb 008h,012h,096h,0f0h,096h,084h,034h,03ch,00fh,0c3h,0c2h,034h,02dh,000h,04bh,0c2h	; 719c  ......4<...4-.K.
	defb 069h,069h,000h,069h,069h,069h,069h,000h,069h,069h,069h,069h,000h,069h,069h,069h	; 71ac  ii.iiii.iiii.iii
	defb 069h,000h,069h,069h,069h,069h,000h,069h,069h,069h,069h,000h,069h,069h,034h,02dh	; 71bc  i.iiii.iiii.ii4-
	defb 000h,04bh,0c2h,034h,03ch,00fh,0c3h,0c2h,012h,096h,0f0h,096h,084h,001h,0e1h,00fh	; 71cc  .K.4<...........
	defb 078h,008h,000h,03ch,0f0h,0c3h,000h,000h,003h,00fh,00ch,000h	; 71dc  x..<........

; ----------------------------------------------------------------------
; DATOS logotipo_de_opera: El de la portada, y su color
;   0x71e8..0x72ad  (197 bytes)
DATA_logotipo_de_opera:
	defb 058h,090h,0ach,072h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 71e8  X..r............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,03fh,0ffh,0ffh,0ffh	; 71f8  ............?...
	defb 0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h	; 7208  ........?.......
	defb 000h,000h,000h,000h,03eh,007h,081h,0e0h,078h,01eh,007h,0c0h,000h,000h,000h,060h	; 7218  ....>...x......`
	defb 03ch,003h,000h,0c0h,030h,00ch,003h,0c3h,0e0h,0e0h,01fh,0fch,03ch,0f3h,03ch,0cfh	; 7228  <...0.......<.<.
	defb 0f3h,0cch,0f3h,0c7h,0f3h,0f0h,07fh,0f8h,03ch,0f3h,03ch,0c0h,0f3h,0cch,0f3h,0c6h	; 7238  ........<.<.....
	defb 006h,018h,0e0h,0c0h,03ch,0f3h,000h,0c0h,0f0h,00ch,003h,0c3h,08ch,019h,0f8h,0c0h	; 7248  ....<...........
	defb 03ch,0f3h,001h,0cfh,0f0h,01ch,003h,0c1h,0cch,039h,0f1h,080h,03ch,003h,03fh,0c0h	; 7258  <........9..<.?.
	defb 033h,09ch,0f3h,0dfh,0cfh,0f3h,001h,080h,03eh,007h,0bfh,0e0h,07bh,0ceh,0f7h,0cfh	; 7268  3.......>...{...
	defb 087h,0e3h,001h,080h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h	; 7278  ....?...........
	defb 03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,000h,000h	; 7288  ?...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7298  ................
	defb 000h,000h,000h,000h,08fh	; 72a8

; ----------------------------------------------------------------------
; DATOS hueco_2: Sin usar
;   0x72ad..0x82ad  (4096 bytes)
DATA_hueco_2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 72ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 72bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 72cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 72dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 72ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 72fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 730d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 731d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 732d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 733d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 734d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 735d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 736d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 737d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 738d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 739d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 73ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 73bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 73cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 73dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 73ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 73fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 740d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 741d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 742d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 743d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 744d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 745d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 746d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 747d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 748d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 749d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 74ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 74bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 74cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 74dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 74ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 74fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 750d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 751d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 752d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 753d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 754d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 755d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 756d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 757d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 758d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 759d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 75ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 75bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 75cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 75dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 75ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 75fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 760d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 761d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 762d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 763d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 764d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 765d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 766d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 767d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 768d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 769d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 76ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 76bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 76cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 76dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 76ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 76fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 770d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 771d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 772d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 773d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 774d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 775d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 776d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 777d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 778d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 779d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 77fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 780d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 781d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 782d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 783d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 784d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 785d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 786d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 787d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 788d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 789d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 78fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 790d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 791d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 792d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 793d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 794d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 795d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 796d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 797d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 798d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 799d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 79fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7a9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7aad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7abd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7acd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7add  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7aed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7afd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7bfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7c9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ccd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ced  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7cfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7d9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ddd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ded  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7dfd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7e9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ead  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ebd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ecd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7edd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7eed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7efd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f0d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f1d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f2d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f3d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f4d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f5d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f6d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f7d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f8d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7f9d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fbd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fcd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fdd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7fed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7ffd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 800d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 801d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 802d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 803d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 804d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 805d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 806d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 807d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 808d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 809d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 80fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 810d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 811d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 812d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 813d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 814d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 815d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 816d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 817d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 818d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 819d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81ad  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81bd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81cd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81dd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81ed  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 81fd  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 820d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 821d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 822d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 823d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 824d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 825d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 826d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 827d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 828d  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 829d  ................

; ======================================================================
; CODIGO 0x82ad..0x85db  (814 bytes)
; ======================================================================


pon_musica:		; HL, DE y BC, las tres partituras
	push ix		;82ad   ; guarda IX mientras llama a prepara_canal
	ld ix,09230h		;82af   ; el canal A
	ld (ix+001h),003h		;82b3   ; que canal es: 3
	call prepara_canal		;82b7   ; la partitura HL en la ficha IX
	ld ix,09252h		;82ba   ; el canal B
	ld (ix+001h),002h		;82be   ; que canal es: 2
	ex de,hl			;82c2   ; HL pasa a DE: que canal es: 2
	call prepara_canal		;82c3   ; la partitura HL en la ficha IX
	ld ix,09274h		;82c6   ; el canal C
	ld (ix+001h),001h		;82ca   ; que canal es: 1
	ld l,c			;82ce
	ld h,b			;82cf
	call prepara_canal		;82d0   ; la partitura HL en la ficha IX
	pop ix		;82d3   ; IX otra vez, como en 0x82AD
	ret			;82d5   ; fin de pon_musica
pon_efecto:		; HL, en el primer canal libre
	push ix		;82d6   ; guarda IX: el bucle lo gasta
	push de			;82d8   ; guarda DE: el bucle lo gasta
	ld de,00022h		;82d9   ; 34: una fila mas, y vuelve las dos columnas
	ld ix,09230h		;82dc   ; el canal A
	ld b,003h		;82e0   ; 3 vueltas
pon_efecto_1:
	ld (ix+001h),b		;82e2   ; guarda que canal es
	bit 0,(ix+000h)		;82e5   ; sonando?
	jr z,pon_efecto_3		;82e9   ; no: adelante, a 0x82F3: la partitura HL en la ficha IX
	add ix,de		;82eb   ; IX, 34 mas: a lo que sigue
	djnz pon_efecto_1		;82ed   ; repite desde 0x82E2, 3 vueltas: que canal es
pon_efecto_2:
	pop de			;82ef   ; DE otra vez, como en 0x82D8
	pop ix		;82f0   ; IX otra vez, como en 0x82D6
	ret			;82f2   ; fin de pon_efecto
pon_efecto_3:
	call prepara_canal		;82f3   ; la partitura HL en la ficha IX
	jr pon_efecto_2		;82f6   ; atras, a 0x82EF
calla:		; Los tres canales
	push de			;82f8   ; guarda DE mientras llama a calla_canal
	push bc			;82f9   ; guarda BC mientras llama a calla_canal
	push ix		;82fa   ; guarda IX mientras llama a calla_canal
	ld ix,09230h		;82fc   ; el canal A
	ld (ix+001h),003h		;8300   ; que canal es: 3
	call calla_canal		;8304   ; tono y volumen, a cero
	ld ix,09252h		;8307   ; el canal B
	ld (ix+001h),002h		;830b   ; que canal es: 2
	call calla_canal		;830f   ; tono y volumen, a cero
	ld ix,09274h		;8312   ; el canal C
	ld (ix+001h),001h		;8316   ; que canal es: 1
	call calla_canal		;831a   ; tono y volumen, a cero
	pop ix		;831d   ; IX otra vez, como en 0x82FA
	pop bc			;831f   ; BC otra vez, como en 0x82F9
	pop de			;8320   ; DE otra vez, como en 0x82F8
	ret			;8321   ; fin de calla
toca:		; Los tres canales, en cada interrupcion
	ld ix,09230h		;8322   ; el canal A
	ld b,003h		;8326   ; 3 vueltas
toca_1:
	bit 0,(ix+000h)		;8328   ; sonando?
	jr z,toca_2		;832c   ; no: adelante, a 0x8347: el canal A
	call lleva_canal		;832e   ; la nota acaba, o sigue
	bit 0,(ix+000h)		;8331   ; sonando?
	jr z,toca_2		;8335   ; no: adelante, a 0x8347: el canal A
	push bc			;8337   ; guarda BC mientras llama a mueve_tono y mueve_volumen
	bit 1,(ix+000h)		;8338   ; con curva de tono?
	call nz,mueve_tono		;833c   ; por su curva
	bit 2,(ix+000h)		;833f   ; con curva de volumen?
	call nz,mueve_volumen		;8343   ; por su curva
	pop bc			;8346   ; BC otra vez: el canal A
toca_2:
	ld de,00022h		;8347   ; 34: una fila mas, y vuelve las dos columnas
	add ix,de		;834a   ; IX, 34 mas: a lo que sigue
	djnz toca_1		;834c   ; repite desde 0x8328, 3 vueltas: sonando
	ld ix,09230h		;834e   ; el canal A
	ld b,003h		;8352   ; 3 vueltas
toca_3:
	bit 0,(ix+000h)		;8354   ; sonando?
	call nz,manda_al_chip		;8358   ; tono y volumen, si han cambiado
	ld de,00022h		;835b   ; 34: una fila mas, y vuelve las dos columnas
	add ix,de		;835e   ; IX, 34 mas: a lo que sigue
	djnz toca_3		;8360   ; repite desde 0x8354, 3 vueltas: sonando
	ret			;8362   ; fin de toca
lleva_canal:		; La nota acaba, o sigue
	ld e,(ix+006h)		;8363   ; lo que queda de la nota
	ld d,(ix+007h)		;8366   ; lo que queda, byte alto
	ld a,e			;8369   ; DE es cero? (lo que queda, byte alto)
	or d			;836a   ; cero si los dos bytes de DE lo son
	jr z,lleva_canal_1		;836b   ; si: adelante, a 0x8375: su pila
	dec de			;836d   ; DE, al byte de antes
	ld (ix+006h),e		;836e   ; guarda lo que queda de la nota
	ld (ix+007h),d		;8371   ; guarda lo que queda, byte alto
	ret			;8374   ; fin de lleva_canal
lleva_canal_1:
	push bc			;8375   ; guarda BC mientras llama a lee_partitura
	ld e,(ix+004h)		;8376   ; su pila
	ld d,(ix+005h)		;8379   ; su pila, byte alto
	push de			;837c   ; DE pasa a IY
	pop iy		;837d   ; y ya esta en IY
	ld l,(ix+002h)		;837f   ; la partitura
	ld h,(ix+003h)		;8382   ; la partitura, byte alto
lee_la_partitura:		; Hasta la nota siguiente
	call lee_partitura		;8385   ; nota si es menor que 0x80
	jr z,lee_la_partitura		;8388   ; si: hasta la nota siguiente
	ld (ix+002h),l		;838a   ; guarda la partitura
	ld (ix+003h),h		;838d   ; guarda la partitura, byte alto
	push iy		;8390   ; IY pasa a DE
	pop de			;8392   ; y ya esta en DE
	ld (ix+004h),e		;8393   ; guarda su pila
	ld (ix+005h),d		;8396   ; guarda su pila, byte alto
	pop bc			;8399   ; BC otra vez, como en 0x8375
	ret			;839a   ; fin de lee_la_partitura
manda_al_chip:		; Tono y volumen, si han cambiado
	push bc			;839b   ; guarda BC mientras llama a tono_al_chip y volumen_al_chip
	bit 3,(ix+000h)		;839c   ; tono nuevo?
	jr z,manda_al_chip_1		;83a0   ; no: adelante, a 0x83B2: volumen nuevo
	res 3,(ix+000h)		;83a2   ; quita la marca: tono nuevo
	ld e,(ix+008h)		;83a6   ; periodo
	ld d,(ix+009h)		;83a9   ; periodo, byte alto
	ld a,(ix+001h)		;83ac   ; que canal es
	call tono_al_chip		;83af   ; DE
manda_al_chip_1:
	bit 4,(ix+000h)		;83b2   ; volumen nuevo?
	jr z,manda_al_chip_2		;83b6   ; no: adelante, a 0x83C5
	res 4,(ix+000h)		;83b8   ; quita la marca: volumen nuevo
	ld c,(ix+00bh)		;83bc   ; volumen
	ld a,(ix+001h)		;83bf   ; que canal es
	call volumen_al_chip		;83c2   ; C
manda_al_chip_2:
	pop bc			;83c5   ; BC otra vez, como en 0x839B
	ret			;83c6   ; fin de manda_al_chip
mueve_volumen:		; Por su curva
	ld a,(ix+014h)		;83c7   ; lo que falta para mover el volumen
	dec (ix+014h)		;83ca   ; lo que falta para mover el volumen, uno menos
	or a			;83cd   ; lo que falta para mover el volumen: es cero?
	ret nz			;83ce   ; sale de mueve_volumen si no es cero: lo que falta para mover el volumen, uno menos
	ld a,(ix+015h)		;83cf   ; cada cuanto se mueve el volumen
	ld (ix+014h),a		;83d2   ; guarda lo que falta para mover el volumen
	ld l,(ix+011h)		;83d5   ; curva del volumen
	ld h,(ix+012h)		;83d8   ; curva del volumen, byte alto
	ld c,(ix+013h)		;83db   ; por donde va la del volumen
	ld b,000h		;83de   ; B a cero: solo cuenta C
	add hl,bc			;83e0   ; HL + BC
	ld a,(hl)			;83e1   ; lee el byte que toca
	cp 081h		;83e2   ; 0x81?
	ret z			;83e4   ; sale de mueve_volumen si es igual
	cp 080h		;83e5   ; 0x80?
	jr nz,mueve_volumen_1		;83e7   ; no: adelante, a 0x83EF: volumen
	ld (ix+013h),000h		;83e9   ; por donde va la del volumen, a cero
	jr mueve_volumen		;83ed   ; por su curva
mueve_volumen_1:
	ld c,a			;83ef
	ld a,(ix+00bh)		;83f0   ; volumen
	add a,c			;83f3   ; volumen + C
	ld (ix+00bh),a		;83f4   ; guarda volumen
	set 4,(ix+000h)		;83f7   ; pone la marca: volumen nuevo
	inc (ix+013h)		;83fb   ; por donde va la del volumen, uno mas
	ret			;83fe   ; fin de mueve_volumen
mueve_tono:		; Por su curva
	ld a,(ix+00fh)		;83ff   ; lo que falta para mover el tono
	dec (ix+00fh)		;8402   ; lo que falta para mover el tono, uno menos
	or a			;8405   ; lo que falta para mover el tono: es cero?
	ret nz			;8406   ; sale de mueve_tono si no es cero: lo que falta para mover el tono, uno menos
	ld a,(ix+010h)		;8407   ; cada cuanto se mueve el tono
	ld (ix+00fh),a		;840a   ; guarda lo que falta para mover el tono
	ld l,(ix+00ch)		;840d   ; curva del tono
	ld h,(ix+00dh)		;8410   ; curva del tono, byte alto
	ld c,(ix+00eh)		;8413   ; por donde va la del tono
	ld b,000h		;8416   ; B a cero: solo cuenta C
	add hl,bc			;8418   ; HL + BC
	ld a,(hl)			;8419   ; lee el byte que toca
	cp 081h		;841a   ; 0x81?
	ret z			;841c   ; sale de mueve_tono si es igual
	cp 080h		;841d   ; 0x80?
	jr nz,mueve_tono_1		;841f   ; no: adelante, a 0x8427: periodo
	ld (ix+00eh),000h		;8421   ; por donde va la del tono, a cero
	jr mueve_tono		;8425   ; por su curva
mueve_tono_1:
	ld l,(ix+008h)		;8427   ; periodo
	ld h,(ix+009h)		;842a   ; periodo, byte alto
	ld c,a			;842d
	bit 7,a		;842e   ; bit 7 de A?
	jr z,mueve_tono_2		;8430   ; no: adelante, a 0x8434: periodo
	ld b,0ffh		;8432
mueve_tono_2:
	add hl,bc			;8434   ; HL + BC
	ld (ix+008h),l		;8435   ; guarda periodo
	ld (ix+009h),h		;8438   ; guarda periodo, byte alto
	set 3,(ix+000h)		;843b   ; pone la marca: tono nuevo
	inc (ix+00eh)		;843f   ; por donde va la del tono, uno mas
	ret			;8442   ; fin de mueve_tono
lee_partitura:		; Nota si es menor que 0x80; si no, una orden
	ld a,(hl)			;8443   ; lee el byte que toca
	inc hl			;8444   ; HL al byte siguiente, para la proxima
	bit 7,a		;8445   ; bit 7 de A?
	jp z,orden_nota		;8447   ; no: tono y duracion
	and 07fh		;844a   ; A: solo los bits de 0x7F
	ld (salta_a_la_orden+1),a		;844c   ; lo escribe dentro de la instruccion de 0x844F
salta_a_la_orden:		; El salto lo cambia el propio programa
	jr salta_a_la_orden		;844f   ; el salto lo cambia el propio programa
salta_a_la_orden_1:
	jp orden_fin		;8451   ; se acaba, y calla el canal
salta_a_la_orden_2:
	jp orden_volumen		;8454   ; el de las notas
salta_a_la_orden_3:
	jp orden_ruido		;8457   ; enciende el ruido
salta_a_la_orden_4:
	jp orden_sin_ruido		;845a   ; lo apaga
salta_a_la_orden_5:
	jp orden_tono_del_ruido		;845d   ; lo agudo que es
salta_a_la_orden_6:
	jp orden_empieza_bucle		;8460   ; cuantas veces
salta_a_la_orden_7:
	jp orden_repite		;8463   ; vuelve al empezar el bucle
salta_a_la_orden_8:
	jp orden_curva_del_tono		;8466   ; Y cada cuanto se mueve
salta_a_la_orden_9:
	jp orden_curva_del_volumen		;8469   ; Y cada cuanto se mueve
salta_a_la_orden_10:
	jp orden_salta		;846c   ; la partitura sigue en otro sitio
salta_a_la_orden_11:
	jp orden_silencio		;846f   ; solo duracion
suelto_8472:		; Tres instrucciones a las que no se llega
	ld e,(hl)			;8472   ; E, byte bajo de la direccion leida
	inc hl			;8473   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;8474   ; D, byte alto de la direccion leida
	jr orden_nota_1		;8475   ; adelante, a 0x8479
orden_nota:		; Tono y duracion
	ld d,a			;8477
	ld e,(hl)			;8478
orden_nota_1:
	inc hl			;8479   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;847a   ; C, byte bajo de la direccion leida
	inc hl			;847b   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;847c   ; B, byte alto: lo que queda de la nota
	inc hl			;847d   ; HL al byte siguiente, para la proxima
	dec bc			;847e   ; BC, al byte de antes
	ld (ix+006h),c		;847f   ; guarda lo que queda de la nota
	ld (ix+007h),b		;8482   ; guarda lo que queda, byte alto
	ld (ix+008h),e		;8485   ; guarda periodo
	ld (ix+009h),d		;8488   ; guarda periodo, byte alto
	ld a,(ix+010h)		;848b   ; cada cuanto se mueve el tono
	ld (ix+00fh),a		;848e   ; guarda lo que falta para mover el tono
	ld (ix+00eh),000h		;8491   ; por donde va la del tono, a cero
	ld a,(ix+015h)		;8495   ; cada cuanto se mueve el volumen
	ld (ix+014h),a		;8498   ; guarda lo que falta para mover el volumen
	ld (ix+013h),000h		;849b   ; por donde va la del volumen, a cero
	set 3,(ix+000h)		;849f   ; pone la marca: tono nuevo
	set 4,(ix+000h)		;84a3   ; pone la marca: volumen nuevo
	ld a,(ix+00ah)		;84a7   ; volumen de las notas
	ld (ix+00bh),a		;84aa   ; guarda volumen
	xor a			;84ad   ; A a cero, y sin acarreo
	inc a			;84ae
	ret			;84af   ; fin de orden_nota
orden_silencio:		; Solo duracion
	ld c,(hl)			;84b0   ; C, byte bajo de la direccion leida
	inc hl			;84b1   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;84b2   ; B, byte alto: lo que queda de la nota
	inc hl			;84b3   ; HL al byte siguiente, para la proxima
	dec bc			;84b4   ; BC, al byte de antes
	ld (ix+006h),c		;84b5   ; guarda lo que queda de la nota
	ld (ix+007h),b		;84b8   ; guarda lo que queda, byte alto
	set 3,(ix+000h)		;84bb   ; pone la marca: tono nuevo
	set 4,(ix+000h)		;84bf   ; pone la marca: volumen nuevo
	ld de,00000h		;84c3
	ld (ix+008h),e		;84c6   ; guarda periodo
	ld (ix+009h),d		;84c9   ; guarda periodo, byte alto
	ld a,(ix+00ah)		;84cc   ; volumen de las notas
	ld (ix+00bh),a		;84cf   ; guarda volumen
	xor a			;84d2   ; A a cero, y sin acarreo
	inc a			;84d3
	ret			;84d4   ; fin de orden_silencio
orden_fin:		; Se acaba, y calla el canal
	call calla_canal		;84d5   ; tono y volumen, a cero
	xor a			;84d8   ; A a cero, y sin acarreo
	dec a			;84d9
	ret			;84da   ; fin de orden_fin
orden_volumen:		; El de las notas
	ld c,(hl)			;84db
	inc hl			;84dc   ; HL al byte siguiente, para la proxima
	ld (ix+00ah),c		;84dd   ; guarda volumen de las notas
	ld (ix+00bh),c		;84e0   ; guarda volumen
	set 4,(ix+000h)		;84e3   ; pone la marca: volumen nuevo
	xor a			;84e7   ; A a cero y Z
	ret			;84e8   ; sale con A a cero y Z de orden_volumen
orden_ruido:		; Enciende el ruido
	call bit_del_canal		;84e9   ; el de su ruido
	cpl			;84ec
	ld c,a			;84ed
	ld a,(085dbh)		;84ee   ; que canales suenan
	and c			;84f1   ; que canales suenan, solo lo comun con C
	call mezcla_al_chip		;84f2   ; A, que canales suenan
	xor a			;84f5   ; A a cero y Z
	ret			;84f6   ; sale con A a cero y Z de orden_ruido
orden_sin_ruido:		; Lo apaga
	call bit_del_canal		;84f7   ; el de su ruido
	ld c,a			;84fa
	ld a,(085dbh)		;84fb   ; que canales suenan
	or c			;84fe   ; que canales suenan, junto con C
	call mezcla_al_chip		;84ff   ; A, que canales suenan
	xor a			;8502   ; A a cero y Z
	ret			;8503   ; sale con A a cero y Z de orden_sin_ruido
orden_tono_del_ruido:		; Lo agudo que es
	ld c,(hl)			;8504
	inc hl			;8505   ; HL al byte siguiente, para la proxima
	call ruido_al_chip		;8506   ; C, en el registro 6
	xor a			;8509   ; A a cero y Z
	ret			;850a   ; sale con A a cero y Z de orden_tono_del_ruido
orden_empieza_bucle:		; Cuantas veces
	ld a,(hl)			;850b   ; lee el byte que toca
	inc hl			;850c   ; HL al byte siguiente, para la proxima
	dec iy		;850d   ; IY, al byte de antes
	dec iy		;850f   ; IY, al byte de antes
	dec iy		;8511   ; IY, al byte de antes
	ld (iy+000h),l		;8513   ; guarda donde empieza el bucle
	ld (iy+001h),h		;8516   ; guarda donde empieza, byte alto
	ld (iy+002h),a		;8519   ; guarda las veces que quedan
	xor a			;851c   ; A a cero y Z
	ret			;851d   ; sale con A a cero y Z de orden_empieza_bucle
orden_repite:		; Vuelve al empezar el bucle
	dec (iy+002h)		;851e   ; las veces que quedan, uno menos
	jr nz,orden_repite_1		;8521   ; no: adelante, a 0x852B: donde empieza el bucle
	inc iy		;8523   ; IY al byte siguiente
	inc iy		;8525   ; IY al byte siguiente
	inc iy		;8527   ; IY al byte siguiente
	jr orden_repite_2		;8529   ; adelante, a 0x8531
orden_repite_1:
	ld l,(iy+000h)		;852b   ; donde empieza el bucle
	ld h,(iy+001h)		;852e   ; donde empieza, byte alto
orden_repite_2:
	xor a			;8531   ; A a cero y Z
	ret			;8532   ; sale con A a cero y Z de orden_repite
orden_curva_del_tono:		; Y cada cuanto se mueve
	call lee_curva		;8533   ; E, D y A
	ld (ix+00ch),e		;8536   ; guarda curva del tono
	ld (ix+00dh),d		;8539   ; guarda curva del tono, byte alto
	ld (ix+010h),a		;853c   ; guarda cada cuanto se mueve el tono
	ld (ix+00fh),000h		;853f   ; lo que falta para mover el tono, a cero
	ld (ix+00eh),000h		;8543   ; por donde va la del tono, a cero
	set 1,(ix+000h)		;8547   ; pone la marca: con curva de tono
	xor a			;854b   ; A a cero y Z
	ret			;854c   ; sale con A a cero y Z de orden_curva_del_tono
orden_curva_del_volumen:		; Y cada cuanto se mueve
	call lee_curva		;854d   ; E, D y A
	ld (ix+011h),e		;8550   ; guarda curva del volumen
	ld (ix+012h),d		;8553   ; guarda curva del volumen, byte alto
	ld (ix+015h),a		;8556   ; guarda cada cuanto se mueve el volumen
	ld (ix+014h),000h		;8559   ; lo que falta para mover el volumen, a cero
	ld (ix+013h),000h		;855d   ; por donde va la del volumen, a cero
	set 2,(ix+000h)		;8561   ; pone la marca: con curva de volumen
	xor a			;8565   ; A a cero y Z
	ret			;8566   ; sale con A a cero y Z de orden_curva_del_volumen
lee_curva:		; E, D y A
	ld a,(hl)			;8567   ; lee el byte que toca
	inc hl			;8568   ; HL al byte siguiente, que es el que toca
	ld e,(hl)			;8569   ; E, byte bajo de la direccion leida
	inc hl			;856a   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;856b   ; D, byte alto de la direccion leida
	inc hl			;856c   ; HL al byte siguiente, para la proxima
	ret			;856d   ; fin de lee_curva
orden_salta:		; La partitura sigue en otro sitio
	ld a,(hl)			;856e   ; lee el byte que toca
	inc hl			;856f   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;8570
	ld l,a			;8571
	xor a			;8572   ; A a cero y Z
	ret			;8573   ; sale con A a cero y Z de orden_salta
calla_canal:		; Tono y volumen, a cero
	res 0,(ix+000h)		;8574   ; quita la marca: sonando
	ld de,00000h		;8578
	ld a,(ix+001h)		;857b   ; que canal es
	call tono_al_chip		;857e   ; DE
	ld c,000h		;8581
	ld a,(ix+001h)		;8583   ; que canal es
	call volumen_al_chip		;8586   ; C
	jp orden_sin_ruido		;8589   ; lo apaga
prepara_canal:		; La partitura HL en la ficha IX
	push bc			;858c   ; guarda BC: hace falta para otra cosa (la partitura)
	ld (ix+002h),l		;858d   ; guarda la partitura
	ld (ix+003h),h		;8590   ; guarda la partitura, byte alto
	push ix		;8593   ; IX pasa a HL
	pop hl			;8595   ; y ya esta en HL
	ld bc,00022h		;8596   ; 34: una fila mas, y vuelve las dos columnas
	add hl,bc			;8599   ; HL + 34
	ld (ix+004h),l		;859a   ; guarda su pila
	ld (ix+005h),h		;859d   ; guarda su pila, byte alto
	ld (ix+006h),000h		;85a0   ; lo que queda de la nota, a cero
	ld (ix+007h),000h		;85a4   ; lo que queda, byte alto, a cero
	ld (ix+000h),000h		;85a8   ; marcas del canal, a cero
	set 0,(ix+000h)		;85ac   ; pone la marca: sonando
	pop bc			;85b0   ; BC otra vez, como en 0x858C
	ret			;85b1   ; fin de prepara_canal
bit_del_canal:		; El de su ruido
	ld b,(ix+001h)		;85b2   ; que canal es
	ld a,004h		;85b5
bit_del_canal_1:
	rlca			;85b7   ; A: gira a la izquierda
	djnz bit_del_canal_1		;85b8   ; repite desde 0x85B7, B vueltas
	ret			;85ba   ; fin de bit_del_canal
tono_al_chip:		; DE
	dec a			;85bb
	add a,a			;85bc   ; cada canal tiene dos registros de tono
	ld c,e			;85bd
	push af			;85be   ; guarda A y banderas mientras llama a registro_del_chip
	call registro_del_chip		;85bf   ; A el registro, C el valor
	pop af			;85c2   ; A y banderas otra vez, como en 0x85BE
	inc a			;85c3
	ld c,d			;85c4
	jp registro_del_chip		;85c5   ; A el registro, C el valor
volumen_al_chip:		; C
	add a,007h		;85c8   ; A + 7
	jp registro_del_chip		;85ca   ; A el registro, C el valor
ruido_al_chip:		; C, en el registro 6
	ld a,006h		;85cd
	jp registro_del_chip		;85cf   ; A el registro, C el valor
mezcla_al_chip:		; A, que canales suenan
	ld (085dbh),a		;85d2   ; guarda que canales suenan
	ld c,a			;85d5
	ld a,007h		;85d6
	jp registro_del_chip		;85d8   ; A el registro, C el valor

; ----------------------------------------------------------------------
; DATOS canales_que_suenan: El registro 7 del chip
;   0x85db..0x85dc  (1 bytes)
DATA_canales_que_suenan:
	defb 038h	; 85db

; ======================================================================
; CODIGO 0x85dc..0x8623  (71 bytes)
; ======================================================================


un_segundo_menos:		; De minutos y segundos en cifras
	dec b			;85dc
	ret p			;85dd   ; sale de un_segundo_menos si positivo
	ld b,009h		;85de
	dec c			;85e0
	ret p			;85e1   ; sale de un_segundo_menos si positivo
	ld c,005h		;85e2
	dec d			;85e4
	ret p			;85e5   ; sale de un_segundo_menos si positivo
	ld d,009h		;85e6
	dec e			;85e8
	ret			;85e9   ; fin de un_segundo_menos
cada_medio_segundo:		; El reloj de las esperas y el del juego
	ld hl,08624h		;85ea   ; los segundos que pasan
	inc (hl)			;85ed   ; los segundos que pasan + 1
	jr nz,cada_medio_segundo_1		;85ee   ; no: adelante, a 0x85F2: si se juega
	inc hl			;85f0   ; HL al byte siguiente de los segundos que pasan
	inc (hl)			;85f1   ; los segundos que pasan + 1
cada_medio_segundo_1:
	ld a,(08623h)		;85f2   ; si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	or a			;85f5   ; si se juega: es cero?
	ret nz			;85f6   ; sale de cada_medio_segundo si no es cero: si se juega
	call baja_el_tiempo		;85f7   ; acarreo si ya estaba a cero
	ret nc			;85fa   ; sale de cada_medio_segundo si baja_el_tiempo vuelve con NC
	ld a,001h		;85fb   ; 1, para si se juega
	ld (08623h),a		;85fd   ; guarda si se juega: 0 si, 1 se acaba, 2 hoyo acabado, 3 pulga perdida
	ret			;8600   ; fin de cada_medio_segundo
baja_el_tiempo:		; Acarreo si ya estaba a cero
	ld de,(05885h)		;8601   ; los minutos, en cifras
	ld bc,(05888h)		;8605   ; las decenas de los segundos
	call un_segundo_menos		;8609   ; de minutos y segundos en cifras
	jp p,baja_el_tiempo_1		;860c   ; quedaba tiempo: se guarda
	scf			;860f   ; acarreo: baja_el_tiempo dice que no
	ret			;8610   ; sale con acarreo de baja_el_tiempo
baja_el_tiempo_1:
	ld (05885h),de		;8611   ; guarda los minutos, en cifras
	ld (05888h),bc		;8615   ; guarda las decenas de los segundos
	ld iy,0584dh		;8619   ; el tiempo
	set 0,(iy+000h)		;861d   ; pone el bit 0: marcas del control
	xor a			;8621   ; A a cero y Z
	ret			;8622   ; sale con A a cero y Z de baja_el_tiempo

; ----------------------------------------------------------------------
; DATOS como_va: 0 se juega, 1 se acaba, 2 hoyo hecho, 3 pulga perdida
;   0x8623..0x8624  (1 bytes)
DATA_como_va:
	defb 0ffh	; 8623

; ----------------------------------------------------------------------
; DATOS reloj_de_esperas: Segundos
;   0x8624..0x8626  (2 bytes)
DATA_reloj_de_esperas:
	defb 0ffh,0ffh	; 8624

; ======================================================================
; CODIGO 0x8626..0x8650  (42 bytes)
; ======================================================================


interrupcion_del_juego:		; 50 veces por segundo: el reloj y la musica
	di			;8626   ; sin interrupciones mientras: cuenta de interrupciones
	ld a,(09296h)		;8627   ; cuenta de interrupciones
	inc a			;862a   ; cuenta de interrupciones + 1
	ld (09296h),a		;862b   ; guarda cuenta de interrupciones
	cp 01eh		;862e   ; cuenta de interrupciones: 0x1E?
	jr nz,interrupcion_del_juego_1		;8630   ; no: adelante, a 0x8639: los tres canales, en cada interrupcion
	xor a			;8632   ; A a cero, para cuenta de interrupciones
	ld (09296h),a		;8633   ; guarda cuenta de interrupciones
	call cada_medio_segundo		;8636   ; el reloj de las esperas y el del juego
interrupcion_del_juego_1:
	call toca		;8639   ; los tres canales, en cada interrupcion
	ret			;863c   ; fin de interrupcion_del_juego
lee_los_mandos:		; Teclas, y palanca si se ha elegido
	ld e,000h		;863d
	ld hl,(08650h)		;863f   ; las teclas que valen ahora
	call lee_teclas		;8642   ; A, las de la lista HL
	ld (092a6h),a		;8645   ; guarda las teclas pulsadas
	ld a,(092a7h)		;8648   ; si se juega con palanca
	or a			;864b   ; si se juega con palanca: es cero?
	ret z			;864c   ; sale de lee_los_mandos si es cero: si se juega con palanca
	jp palanca_del_1		;864d   ; en lugar de sus teclas

; ----------------------------------------------------------------------
; DATOS teclas_que_valen: Las de jugar o las de los menus
;   0x8650..0x8652  (2 bytes)
DATA_teclas_que_valen:
	defb 0d1h,057h	; 8650

; ======================================================================
; CODIGO 0x8652..0x86e3  (145 bytes)
; ======================================================================


lee_teclas:		; A, las de la lista HL
	push de			;8652   ; guarda DE mientras llama a lee_el_teclado
	push hl			;8653   ; guarda HL mientras llama a lee_el_teclado
	call lee_el_teclado		;8654   ; las nueve filas, a la memoria
	pop hl			;8657   ; HL otra vez, como en 0x8653
	pop de			;8658   ; DE otra vez, como en 0x8652
mira_las_teclas:		; Lo mismo, con el teclado ya leido
	ld c,000h		;8659
	ld b,(hl)			;865b
mira_las_teclas_1:
	inc hl			;865c   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;865d   ; lee el byte que toca
	inc hl			;865e   ; HL al byte siguiente, para la proxima
	push de			;865f   ; guarda DE mientras llama a mira_una_leida
	push hl			;8660   ; guarda HL mientras llama a mira_una_leida
	push bc			;8661   ; guarda BC mientras llama a mira_una_leida
	call mira_una_leida		;8662   ; la A, sin volver a leer
	pop bc			;8665   ; BC otra vez, como en 0x8661
	pop hl			;8666   ; HL otra vez, como en 0x8660
	pop de			;8667   ; DE otra vez, como en 0x865F
	jr z,mira_las_teclas_3		;8668   ; si: adelante, a 0x8671
	ld a,(hl)			;866a   ; lee el byte que toca
	bit 7,e		;866b   ; bit 7 de E?
	jr nz,mira_las_teclas_2		;866d   ; si: adelante, a 0x8670
	or c			;866f
mira_las_teclas_2:
	ld c,a			;8670
mira_las_teclas_3:
	djnz mira_las_teclas_1		;8671   ; repite desde 0x865C, B vueltas
	ld a,c			;8673
	ret			;8674   ; fin de mira_las_teclas
que_tecla:		; El numero de la que se pulsa; Z si ninguna
	call lee_el_teclado		;8675   ; las nueve filas, a la memoria
	ld a,000h		;8678
	call mira_una_leida		;867a   ; la A, sin volver a leer
	jr z,que_tecla_1		;867d   ; si: adelante, a 0x8682: 80 vueltas
	ld a,000h		;867f
	ret			;8681   ; fin de que_tecla
que_tecla_1:
	ld b,050h		;8682   ; 80 vueltas
que_tecla_2:
	push bc			;8684   ; guarda BC mientras llama a mira_una_leida
	ld a,b			;8685   ; 80 vueltas, a A
	dec a			;8686   ; 80 vueltas - 1
	call mira_una_leida		;8687   ; la A, sin volver a leer
	pop bc			;868a   ; BC otra vez, como en 0x8684
	jr z,que_tecla_3		;868b   ; si: adelante, a 0x8692
	push af			;868d   ; guarda A y banderas: hace falta para otra cosa
	dec b			;868e
	pop af			;868f   ; A y banderas otra vez, como en 0x868D
	ld a,b			;8690
	ret			;8691   ; fin de que_tecla
que_tecla_3:
	djnz que_tecla_2		;8692   ; repite desde 0x8684, B vueltas: la A, sin volver a leer
	xor a			;8694   ; A a cero y Z
	ret			;8695   ; sale con A a cero y Z de que_tecla
mira_una_tecla:		; La A
	push af			;8696   ; guarda A y banderas mientras llama a lee_el_teclado
	call lee_el_teclado		;8697   ; las nueve filas, a la memoria
	pop af			;869a   ; A y banderas otra vez: el teclado leido
mira_una_leida:		; La A, sin volver a leer
	ld hl,086ech		;869b   ; el teclado leido
	call bit_de_la_tecla		;869e   ; HL, su fila
	and (hl)			;86a1
	ret			;86a2   ; fin de mira_una_leida
bit_de_la_tecla:		; HL, su fila; A, su bit
	push de			;86a3   ; guarda DE: hace falta para otra cosa
	push af			;86a4   ; guarda A y banderas: hace falta para otra cosa
	and 0f8h		;86a5   ; A: solo los bits de 0xF8
	rrca			;86a7   ; A: gira a la derecha
	rrca			;86a8   ; A: gira a la derecha
	rrca			;86a9   ; A: gira a la derecha
	ld e,a			;86aa
	ld d,000h		;86ab   ; D a cero: solo cuenta E
	add hl,de			;86ad   ; HL + DE
	pop af			;86ae   ; A y banderas otra vez: uno por columna
	push hl			;86af   ; guarda HL: hace falta para otra cosa (uno por columna)
	ld hl,086f6h		;86b0   ; uno por columna
	and 007h		;86b3   ; A: solo los bits de 7
	ld e,a			;86b5
	add hl,de			;86b6   ; uno por columna + DE
	ld a,(hl)			;86b7   ; lee uno por columna
	pop hl			;86b8   ; HL otra vez, como en 0x86AF
	pop de			;86b9   ; DE otra vez, como en 0x86A3
	ret			;86ba   ; fin de bit_de_la_tecla
lee_el_teclado:		; Las nueve filas, a la memoria
	push ix		;86bb   ; guarda IX mientras llama a llama_bios
	ld hl,086e3h		;86bd   ; las filas del teclado que se leen
	ld ix,086ech		;86c0   ; el teclado leido
	ld b,009h		;86c4   ; 9 vueltas
lee_el_teclado_1:
	push bc			;86c6   ; guarda BC mientras llama a llama_bios
	push hl			;86c7   ; guarda HL mientras llama a llama_bios
	push ix		;86c8   ; guarda IX mientras llama a llama_bios
	ld a,(hl)			;86ca   ; lee las filas del teclado que se leen
	ld ix,00141h		;86cb
	call llama_bios		;86cf   ; la rutina IX de la BIOS
	xor 0ffh		;86d2   ; A, con los bits de 0xFF del reves
	pop ix		;86d4   ; IX otra vez: una fila del teclado
	pop hl			;86d6   ; HL otra vez: una fila del teclado
	ld (ix+000h),a		;86d7   ; guarda una fila del teclado
	inc ix		;86da   ; IX al byte siguiente
	inc hl			;86dc   ; HL al byte siguiente, para la proxima
	pop bc			;86dd   ; BC otra vez, como en 0x86C6
	djnz lee_el_teclado_1		;86de   ; repite desde 0x86C6, 9 vueltas
	pop ix		;86e0   ; IX otra vez, como en 0x86BB
	ret			;86e2   ; fin de lee_el_teclado

; ----------------------------------------------------------------------
; DATOS filas_que_se_leen: Nueve
;   0x86e3..0x86ec  (9 bytes)
DATA_filas_que_se_leen:
	defb 000h,001h,002h,003h,004h,005h,006h,007h,008h	; 86e3  .........

; ----------------------------------------------------------------------
; DATOS teclado_leido: Una fila por byte
;   0x86ec..0x86f6  (10 bytes)
DATA_teclado_leido:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 86ec  ..........

; ----------------------------------------------------------------------
; DATOS bit_de_cada_columna: Uno por columna
;   0x86f6..0x86fe  (8 bytes)
DATA_bit_de_cada_columna:
	defb 001h,002h,004h,008h,010h,020h,040h,080h	; 86f6  ..... @.

; ======================================================================
; CODIGO 0x86fe..0x8741  (67 bytes)
; ======================================================================


palanca_del_1:		; En lugar de sus teclas
	ld a,(092a6h)		;86fe   ; las teclas pulsadas
	and 0e0h		;8701   ; las teclas pulsadas: solo los bits de 0xE0
	ld b,a			;8703   ; las teclas pulsadas, a B
	ld c,000h		;8704
	ld a,001h		;8706
	push bc			;8708   ; guarda BC mientras llama a lee_palanca
	call lee_palanca		;8709   ; la direccion y el boton de la palanca A
	pop bc			;870c   ; BC otra vez: las teclas pulsadas
	and 01fh		;870d   ; A: solo los bits de 0x1F
	or b			;870f
	ld (092a6h),a		;8710   ; guarda las teclas pulsadas
	ret			;8713   ; fin de palanca_del_1
palanca_de_los_menus:		; La del 1
	ld a,001h		;8714
	ld c,000h		;8716
lee_palanca:		; La direccion y el boton de la palanca A
	push af			;8718   ; guarda A y banderas mientras llama a llama_bios y suma_direccion
	ld ix,000d5h		;8719
	call llama_bios		;871d   ; la rutina IX de la BIOS
	or a			;8720   ; sin acarreo
	call nz,suma_direccion		;8721   ; los bits de una direccion de la palanca
	pop af			;8724   ; A y banderas otra vez: la rutina IX de la BIOS
	push bc			;8725   ; guarda BC mientras llama a llama_bios
	ld ix,000d8h		;8726
	call llama_bios		;872a   ; la rutina IX de la BIOS
	pop bc			;872d   ; BC otra vez, como en 0x8725
	or a			;872e   ; A es cero?
	jr z,lee_palanca_1		;872f   ; si: adelante, a 0x8733
	set 4,c		;8731   ; pone el bit 4 de C
lee_palanca_1:
	ld a,c			;8733
	ret			;8734   ; fin de lee_palanca
suma_direccion:		; Los bits de una direccion de la palanca
	ld hl,l8740h		;8735
	add a,l			;8738
	ld l,a			;8739
	jr nc,suma_direccion_1		;873a   ; no: adelante, a 0x873D
	inc h			;873c
suma_direccion_1:
	ld a,(hl)			;873d   ; lee el byte que toca
	or c			;873e
	ld c,a			;873f
L_8740:
	ret			;8740   ; fin de suma_direccion

; ----------------------------------------------------------------------
; DATOS direccion_de_la_palanca: Que teclas son, de 1 a 8
;   0x8741..0x8749  (8 bytes)
DATA_direccion_de_la_palanca:
	defb 001h,009h,008h,00ah,002h,006h,004h,005h	; 8741  ........

; ======================================================================
; CODIGO 0x8749..0x879c  (83 bytes)
; ======================================================================


registro_del_chip:		; A el registro, C el valor
	out (0a0h),a		;8749   ; elige el registro del PSG
	push af			;874b   ; guarda A y banderas: hace falta para otra cosa (su valor)
	ld a,c			;874c
	out (0a1h),a		;874d   ; su valor
	pop af			;874f   ; A y banderas otra vez, como en 0x874B
	ret			;8750   ; fin de registro_del_chip
llama_bios:		; La rutina IX de la BIOS
	ex af,af'			;8751   ; guarda A en el otro juego
	push af			;8752   ; guarda A y banderas mientras llama a la BIOS
	ex af,af'			;8753   ; recupera el A guardado: CALSLT: llama a otra ranura
	push iy		;8754   ; guarda IY mientras llama a la BIOS
	ld iy,(0fcc0h)		;8756
	call 0001ch		;875a   ; BIOS CALSLT - Executes inter-slot call | CALSLT: llama a otra ranura
	pop iy		;875d   ; IY otra vez, como en 0x8754
	ex af,af'			;875f   ; guarda A en el otro juego
	pop af			;8760   ; A y banderas otra vez, como en 0x8752
	ex af,af'			;8761   ; recupera el A guardado
	ret			;8762   ; fin de llama_bios
a_vram:		; A en la direccion HL de la VRAM
	di			;8763   ; sin interrupciones mientras: al VDP
	push af			;8764   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	ld a,l			;8765
	out (099h),a		;8766   ; al VDP
	ld a,h			;8768
	and 03fh		;8769   ; solo 14 bits de direccion
	or 040h		;876b   ; bit 6: es para escribir
	out (099h),a		;876d   ; al VDP
	ex (sp),hl			;876f   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8770   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;8771   ; A y banderas otra vez: a la VRAM
	out (098h),a		;8772   ; a la VRAM
	ei			;8774   ; vuelven las interrupciones, y con ellas la musica
	ret			;8775   ; fin de a_vram
a_la_vram_sin_nadie:		; BC bytes de HL a DE, sin interrupciones
	di			;8776   ; sin interrupciones mientras: al VDP
a_la_vram:		; BC bytes de HL a la direccion DE
	ld a,e			;8777   ; la direccion de la VRAM, byte bajo
	out (099h),a		;8778   ; al VDP
	ld a,d			;877a   ; la direccion de la VRAM, byte alto
	and 03fh		;877b   ; solo 14 bits de direccion
	or 040h		;877d   ; bit 6: es para escribir
	out (099h),a		;877f   ; al VDP
	ex (sp),hl			;8781   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;8782   ; tiempo muerto: el VDP no va mas deprisa
copia_vram_byte:		; Copia un byte
	ld a,(hl)			;8783   ; lee el byte que toca: a la VRAM
	out (098h),a		;8784   ; a la VRAM
	inc hl			;8786   ; HL al byte siguiente, para la proxima
	dec bc			;8787   ; BC, al byte de antes
	ld a,c			;8788
	or b			;8789
	jr nz,copia_vram_byte		;878a   ; no: copia un byte
	ei			;878c   ; vuelven las interrupciones, y con ellas la musica
	ret			;878d   ; fin de copia_vram_byte
color_del_borde:		; A
	ld a,000h		;878e
	ld (0f3ebh),a		;8790
	ld ix,00062h		;8793
	call llama_bios		;8797   ; la rutina IX de la BIOS
	ret			;879a   ; fin de color_del_borde
sin_nada:		; No hace nada
	ret			;879b   ; no hay nada que hacer en el MSX

; ----------------------------------------------------------------------
; DATOS suelto_879C: 27 numeros que nadie lee
;   0x879c..0x87b7  (27 bytes)
DATA_suelto_879C:
	defb 014h,004h,015h,01ch,018h,01dh,00ch,005h,00dh,016h,006h,017h,01eh,000h,01fh,00eh	; 879c  ................
	defb 007h,00fh,012h,002h,013h,01ah,019h,01bh,00ah,003h,00bh	; 87ac  ...........

; ----------------------------------------------------------------------
; DATOS gancho_guardado: Lo que habia en 0xFD9F
;   0x87b7..0x87bc  (5 bytes)
DATA_gancho_guardado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 87b7

; ----------------------------------------------------------------------
; DATOS hueco_3: Sin usar
;   0x87bc..0x87c1  (5 bytes)
DATA_hueco_3:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; 87bc

; ======================================================================
; CODIGO 0x87c1..0x8844  (131 bytes)
; ======================================================================


pon_las_interrupciones:		; El gancho de la BIOS, y la de 0x0038
	di			;87c1   ; sin interrupciones mientras: lo que habia
	ld hl,0fd9fh		;87c2
	ld de,087b7h		;87c5   ; lo que habia en 0xFD9F
	ld bc,00005h		;87c8   ; 5 bytes
	ldir		;87cb   ; copia BC bytes de HL a DE en: lo que habia
	ld a,0c3h		;87cd
	ld hl,08626h		;87cf   ; la rutina: 50 veces por segundo
	ld (0fd9fh),a		;87d2
	ld (0fda0h),hl		;87d5
	ld hl,interrupcion		;87d8   ; la rutina: guarda todo y llama a la rutina 0x0038 de la BIOS
	ld (00038h),a		;87db
	ld (00039h),hl		;87de
	ei			;87e1   ; vuelven las interrupciones, y con ellas la musica
	ret			;87e2   ; fin de pon_las_interrupciones
interrupcion:		; Guarda todo y llama a la rutina 0x0038 de la BIOS
	di			;87e3   ; sin interrupciones: va a usar la pila o el VDP
interrupcion_1:
	push ix		;87e4   ; guarda IX mientras llama a llama_bios
	push iy		;87e6   ; guarda IY mientras llama a llama_bios
	push hl			;87e8   ; guarda HL mientras llama a llama_bios
	push bc			;87e9   ; guarda BC mientras llama a llama_bios
	push de			;87ea   ; guarda DE mientras llama a llama_bios
	push af			;87eb   ; guarda A y banderas mientras llama a llama_bios
	exx			;87ec   ; cambia al otro juego de registros
	push hl			;87ed   ; guarda HL mientras llama a llama_bios
	push bc			;87ee   ; guarda BC mientras llama a llama_bios
	push de			;87ef   ; guarda DE mientras llama a llama_bios
	ex af,af'			;87f0   ; guarda A en el otro juego: la rutina IX de la BIOS
	push af			;87f1   ; guarda A y banderas mientras llama a llama_bios
	ld ix,00038h		;87f2
	call llama_bios		;87f6   ; la rutina IX de la BIOS
	pop af			;87f9   ; A y banderas otra vez, como en 0x87F1
	ex af,af'			;87fa   ; recupera el A guardado
	pop de			;87fb   ; DE otra vez, como en 0x87EF
	pop bc			;87fc   ; BC otra vez, como en 0x87EE
	pop hl			;87fd   ; HL otra vez, como en 0x87ED
	exx			;87fe   ; vuelve a los de antes
	pop af			;87ff   ; A y banderas otra vez, como en 0x87EB
	pop de			;8800   ; DE otra vez, como en 0x87EA
	pop bc			;8801   ; BC otra vez, como en 0x87E9
	pop hl			;8802   ; HL otra vez, como en 0x87E8
	pop iy		;8803   ; IY otra vez, como en 0x87E6
	pop ix		;8805   ; IX otra vez, como en 0x87E4
	ret			;8807   ; fin de interrupcion
quita_las_interrupciones:		; El gancho como estaba; nadie la llama
	di			;8808   ; sin interrupciones mientras: lo que habia
	ld hl,087b7h		;8809   ; lo que habia en 0xFD9F
	ld de,0fd9fh		;880c
	ld bc,00005h		;880f   ; 5 bytes
	ldir		;8812   ; copia lo que habia
	ret			;8814   ; fin de quita_las_interrupciones
pon_screen_2:		; SCREEN 2, con los puntos y los colores borrados
	ld a,(0f3e0h)		;8815
	or 000h		;8818   ; A, con los bits de 0 puestos
	ld (0f3e0h),a		;881a
	ld a,002h		;881d
	ld ix,0005fh		;881f
	call llama_bios		;8823   ; la rutina IX de la BIOS
	ld hl,00000h		;8826
	ld bc,01800h		;8829
	ld a,000h		;882c
	ld ix,00056h		;882e
	call llama_bios		;8832   ; la rutina IX de la BIOS
	ld hl,02000h		;8835
	ld bc,01800h		;8838
	ld a,0e0h		;883b
	ld ix,00056h		;883d
	jp llama_bios		;8841   ; la rutina IX de la BIOS

; ----------------------------------------------------------------------
; DATOS suelto_8844: Un ret al que no se llega
;   0x8844..0x8845  (1 bytes)
DATA_suelto_8844:
	defb 0c9h	; 8844

; ======================================================================
; CODIGO 0x8845..0x887a  (53 bytes)
; ======================================================================


sin_nada_2:		; No hace nada
	ret			;8845   ; no hay nada que hacer en el MSX
dir_vram_y_color:		; DE, los puntos; y apunta donde van los colores
	call dir_vram		;8846   ; DE, la direccion de los puntos en B y C
	set 5,d		;8849   ; pone el bit 5 de D
	ld (0887dh),de		;884b   ; guarda donde van los colores de lo que se pinta
	ret			;884f   ; fin de dir_vram_y_color
dir_vram:		; DE, la direccion de los puntos en B y C
	xor a			;8850   ; A a cero, para lo que sobra de media columna
	srl c		;8851   ; C: entre 2
	srl c		;8853   ; C: entre 2
	srl c		;8855   ; C: entre 2
	sbc a,a			;8857
	ld (0887ah),a		;8858   ; guarda lo que sobra de media columna
	ld a,b			;885b
	and 007h		;885c   ; A: solo los bits de 7
	sla c		;885e   ; C: x 2
	sla c		;8860   ; C: x 2
	sla c		;8862   ; C: x 2
	add a,c			;8864
	ld e,a			;8865
	ld a,b			;8866
	rra			;8867   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;8868   ; A: a la derecha: el bit 0 sale al acarreo
	rra			;8869   ; A: a la derecha: el bit 0 sale al acarreo
	and 01fh		;886a   ; A: solo los bits de 0x1F
	ld d,a			;886c
	ret			;886d   ; fin de dir_vram
linea_de_abajo:		; HL, la linea siguiente de la pantalla
	inc l			;886e
	ld a,l			;886f
	and 007h		;8870   ; A: solo los bits de 7
	ret nz			;8872   ; sale de linea_de_abajo si no es cero
	dec l			;8873
	ld a,l			;8874
	and 0f8h		;8875   ; A: solo los bits de 0xF8
	ld l,a			;8877
	inc h			;8878
	ret			;8879   ; fin de linea_de_abajo

; ----------------------------------------------------------------------
; DATOS media_columna: Lo que sobra al colocar
;   0x887a..0x887d  (3 bytes)
DATA_media_columna:
	defb 0ffh,0ffh,0ffh	; 887a

; ----------------------------------------------------------------------
; DATOS sitio_de_los_colores: En la VRAM
;   0x887d..0x887f  (2 bytes)
DATA_sitio_de_los_colores:
	defb 0ffh,0ffh	; 887d

; ======================================================================
; CODIGO 0x887f..0x88b3  (52 bytes)
; ======================================================================


prepara_la_maquina:		; Memoria, pantalla e interrupciones
	call dieciseis_veces_nada		;887f   ; llama 16 veces a una rutina vacia
	ld hl,092a8h		;8882   ; el final de las variables
	ld de,08e32h		;8885   ; si las letras del titulo ya estan en su sitio
	call borra_de_a		;8888   ; de DE a HL, a cero
	call arranque_vacio		;888b   ; no hace nada
	call prepara_la_pantalla		;888e   ; borde, SCREEN 2 e interrupciones
	call sin_nada_2		;8891   ; no hace nada
	jp sin_nada		;8894   ; no hace nada
prepara_la_pantalla:		; Borde, SCREEN 2 e interrupciones
	ld bc,00000h		;8897
	call color_del_borde		;889a   ; A
	ld a,000h		;889d
	call pon_screen_2		;889f   ; SCREEN 2, con los puntos y los colores borrados
	jp pon_las_interrupciones		;88a2   ; el gancho de la BIOS, y la de 0x0038
borra_de_a:		; De DE a HL, a cero
	or a			;88a5   ; sin acarreo, para restar bien
	sbc hl,de		;88a6   ; HL - DE
	ld c,l			;88a8
	ld b,h			;88a9
	dec bc			;88aa   ; BC, al byte de antes
	push de			;88ab   ; DE pasa a HL
	pop hl			;88ac   ; y ya esta en HL
	ld (hl),000h		;88ad
	inc de			;88af   ; DE al byte siguiente, para la proxima
	ldir		;88b0   ; copia BC bytes de HL a DE
	ret			;88b2   ; fin de borra_de_a

; ----------------------------------------------------------------------
; DATOS suelto_88B3: Una direccion y 16 numeros que nadie lee
;   0x88b3..0x88c5  (18 bytes)
DATA_suelto_88B3:
	defb 0b5h,088h,009h,002h,001h,000h,011h,012h,007h,00ch,019h,01ah,00dh,004h,00fh,006h	; 88b3  ................
	defb 003h,000h	; 88c3

; ======================================================================
; CODIGO 0x88c5..0x88d5  (16 bytes)
; ======================================================================


dieciseis_veces_nada:		; Llama 16 veces a una rutina vacia
	ld b,010h		;88c5   ; 16 vueltas
dieciseis_veces_nada_1:
	xor a			;88c7   ; A a cero, para no hace nada
	call sin_nada		;88c8   ; no hace nada
	djnz dieciseis_veces_nada_1		;88cb   ; repite desde 0x88C7, 16 vueltas: no hace nada
	ret			;88cd   ; fin de dieciseis_veces_nada
suma_32:		; A HL
	push de			;88ce   ; guarda DE: hace falta para otra cosa
	ld de,00020h		;88cf   ; 32: una fila del mapa mas abajo
	add hl,de			;88d2   ; HL + 32: una fila del mapa mas abajo
	pop de			;88d3   ; DE otra vez, como en 0x88CE
	ret			;88d4   ; fin de suma_32

; ----------------------------------------------------------------------
; DATOS suelto_88D5: Dos bytes de otra rutina
;   0x88d5..0x88d7  (2 bytes)
DATA_suelto_88D5:
	defb 0c5h,05fh	; 88d5

; ======================================================================
; CODIGO 0x88d7..0x89a1  (202 bytes)
; ======================================================================


suelto_borra_bloque:		; B por C a cero; nadie la llama
	push bc			;88d7   ; guarda BC mientras llama a suma_32
	push hl			;88d8   ; guarda HL: el bucle lo gasta
suelto_borra_bloque_1:
	ld (hl),000h		;88d9
	inc hl			;88db   ; HL al byte siguiente, para la proxima
	djnz suelto_borra_bloque_1		;88dc   ; repite desde 0x88D9, B vueltas: A HL
	pop hl			;88de   ; HL otra vez: A HL
	call suma_32		;88df   ; A HL
	pop bc			;88e2   ; BC otra vez, como en 0x88D7
	dec c			;88e3
	jr nz,suelto_borra_bloque		;88e4   ; no: B por C a cero
	pop bc			;88e6   ; saca BC, que se guardo antes de llegar aqui
	ret			;88e7   ; fin de suelto_borra_bloque
borra_en_la_pantalla:		; Rectangulo sin puntos y del color puesto
	push af			;88e8   ; guarda A y banderas mientras llama a a_vram y linea_de_abajo
	push bc			;88e9   ; guarda BC mientras llama a a_vram y linea_de_abajo
	srl b		;88ea   ; B: entre 2
borra_en_la_pantalla_1:
	push bc			;88ec   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push hl			;88ed   ; guarda HL mientras llama a a_vram
borra_en_la_pantalla_2:
	ld a,000h		;88ee
	call a_vram		;88f0   ; A en la direccion HL de la VRAM
	ld a,008h		;88f3
	add a,l			;88f5
	ld l,a			;88f6
	djnz borra_en_la_pantalla_2		;88f7   ; repite desde 0x88EE, B vueltas: A en la direccion HL de la VRAM
	pop hl			;88f9   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;88fa   ; HL, la linea siguiente de la pantalla
	pop bc			;88fd   ; BC otra vez, como en 0x88EC
	dec c			;88fe
	jr nz,borra_en_la_pantalla_1		;88ff   ; no: atras, a 0x88EC: A en la direccion HL de la VRAM
	pop bc			;8901   ; BC otra vez: donde van los colores de lo que se pinta
	pop af			;8902   ; A y banderas otra vez: donde van los colores de lo que se pinta
	ld hl,(0887dh)		;8903   ; donde van los colores de lo que se pinta
	push bc			;8906   ; guarda BC mientras llama a a_vram y linea_de_abajo
	srl b		;8907   ; B: entre 2
	ld e,a			;8909
borra_en_la_pantalla_3:
	push bc			;890a   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push hl			;890b   ; guarda HL mientras llama a a_vram
borra_en_la_pantalla_4:
	ld a,(01e95h)		;890c   ; el color del rectangulo
	call a_vram		;890f   ; A en la direccion HL de la VRAM
	ld a,008h		;8912
	add a,l			;8914
	ld l,a			;8915
	djnz borra_en_la_pantalla_4		;8916   ; repite desde 0x890C, B vueltas: el color del rectangulo
	pop hl			;8918   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8919   ; HL, la linea siguiente de la pantalla
	pop bc			;891c   ; BC otra vez, como en 0x890A
	dec c			;891d
	jr nz,borra_en_la_pantalla_3		;891e   ; no: atras, a 0x890A: el color del rectangulo
	pop bc			;8920   ; BC otra vez, como en 0x8906
	ret			;8921   ; fin de borra_en_la_pantalla
lee_vram:		; A, de la direccion HL
	ld ix,0004ah		;8922
	jp llama_bios		;8926   ; la rutina IX de la BIOS
suelto_pinta_nube:		; Un dibujo encima del cuadro; nadie la llama
	push hl			;8929   ; guarda HL mientras llama a dir_en_el_cuadro
	call dir_en_el_cuadro		;892a   ; DE, sin mirar la ventana
	pop hl			;892d   ; HL otra vez, como en 0x8929
pinta_nube:		; Lee su ancho y su alto
	ld b,(hl)			;892e
	inc hl			;892f   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;8930
	inc hl			;8931   ; HL al byte siguiente, para la proxima
pinta_nube_1:		; Linea a linea
	push bc			;8932   ; guarda BC mientras llama a suma_32
	push hl			;8933   ; guarda HL mientras llama a suma_32
	push de			;8934   ; guarda DE, que saldra en HL
pinta_nube_1_1:
	ld a,(hl)			;8935   ; lee el byte que toca
	ld (de),a			;8936   ; lo guarda donde apunta DE
	inc hl			;8937   ; HL al byte siguiente, para la proxima
	inc de			;8938   ; DE al byte siguiente, para la proxima
	djnz pinta_nube_1_1		;8939   ; repite desde 0x8935, B vueltas
	pop hl			;893b   ; HL, con lo que habia en DE
	call suma_32		;893c   ; A HL
	ex de,hl			;893f   ; HL pasa a DE: A HL
	pop hl			;8940   ; HL otra vez, como en 0x8933
	pop bc			;8941   ; BC otra vez, como en 0x8932
	ld a,b			;8942
	add a,l			;8943
	ld l,a			;8944
	jr nc,pinta_nube_1_2		;8945   ; no: adelante, a 0x8948
	inc h			;8947
pinta_nube_1_2:
	dec c			;8948
	jr nz,pinta_nube_1		;8949   ; no: linea a linea
	ret			;894b   ; fin de pinta_nube_1
dibujo_a_la_pantalla:		; El HL, en X = C, Y = B
	push hl			;894c   ; guarda HL mientras llama a dir_vram_y_color y dir_vram
	push bc			;894d   ; guarda BC mientras llama a dir_vram_y_color
	call dir_vram_y_color		;894e   ; DE, los puntos
	pop bc			;8951   ; BC otra vez: DE, la direccion de los puntos en B y C
	call dir_vram		;8952   ; DE, la direccion de los puntos en B y C
	pop hl			;8955   ; HL otra vez, como en 0x894C
	push ix		;8956   ; guarda IX mientras llama a pon_los_colores y pon_el_color_de_la_letra
	push iy		;8958   ; guarda IY mientras llama a pon_los_colores y pon_el_color_de_la_letra
	ld b,(hl)			;895a
	inc hl			;895b   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;895c
	inc hl			;895d   ; HL al byte siguiente, para la proxima
	bit 7,c		;895e   ; bit 7 de C?
	res 7,c		;8960   ; quita el bit 7 de C
	jp z,pon_los_colores_5		;8962   ; si: adelante, a 0x89D2: marcas de como se pinta
	bit 6,b		;8965   ; bit 6 de B?
	res 6,b		;8967   ; quita el bit 6 de B
	call nz,pon_los_colores		;8969   ; el que dice el dibujo
	ld a,(01cc1h)		;896c   ; si el dibujo lleva el color de la ventana
	cp 0ffh		;896f   ; es 0xFF? (si el dibujo lleva el color de la ventana)
	call z,pon_el_color_de_la_letra		;8971   ; el de la ventana
	srl b		;8974   ; B: entre 2
	ex de,hl			;8976   ; HL pasa a DE: el de la ventana
dibujo_a_la_pantalla_1:
	push bc			;8977   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push de			;8978   ; guarda DE mientras llama a a_vram y linea_de_abajo
	push hl			;8979   ; guarda HL mientras llama a a_vram
dibujo_a_la_pantalla_2:
	ld a,(de)			;897a   ; lee el byte que toca: A en la direccion HL de la VRAM
	call a_vram		;897b   ; A en la direccion HL de la VRAM
	ld a,008h		;897e
	add a,l			;8980
	ld l,a			;8981
	inc de			;8982   ; DE al byte siguiente, para la proxima
	djnz dibujo_a_la_pantalla_2		;8983   ; repite desde 0x897A, B vueltas: A en la direccion HL de la VRAM
	pop hl			;8985   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8986   ; HL, la linea siguiente de la pantalla
	pop de			;8989   ; DE otra vez, como en 0x8978
	pop bc			;898a   ; BC otra vez, como en 0x8977
	ld a,b			;898b
	add a,e			;898c
	ld e,a			;898d
	jr nc,dibujo_a_la_pantalla_3		;898e   ; no: adelante, a 0x8991
	inc d			;8990
dibujo_a_la_pantalla_3:
	dec c			;8991
	jr nz,dibujo_a_la_pantalla_1		;8992   ; no: atras, a 0x8977: A en la direccion HL de la VRAM
	pop iy		;8994   ; IY otra vez, como en 0x8958
	pop ix		;8996   ; IX otra vez, como en 0x8956
	ret			;8998   ; fin de dibujo_a_la_pantalla
pon_el_color_de_la_letra:		; El de la ventana
	push de			;8999   ; guarda DE: se saca mas adelante, en otra parte
	push bc			;899a   ; guarda BC: se saca mas adelante, en otra parte
	push hl			;899b   ; guarda HL: se saca mas adelante, en otra parte
	ld de,089a1h		;899c   ; azul claro sobre negro
	jr $+10		;899f   ; adelante, a 0x89A9: donde van los colores de lo que se pinta

; ----------------------------------------------------------------------
; DATOS color_de_las_letras: Azul claro sobre negro
;   0x89a1..0x89a2  (1 bytes)
DATA_color_de_las_letras:
	defb 050h	; 89a1

; ======================================================================
; CODIGO 0x89a2..0x8a89  (231 bytes)
; ======================================================================


pon_los_colores:		; El que dice el dibujo
	push de			;89a2   ; guarda DE mientras llama a a_vram y linea_de_abajo
	push bc			;89a3   ; guarda BC mientras llama a a_vram y linea_de_abajo
	ld e,(hl)			;89a4   ; E, byte bajo de la direccion leida
	inc hl			;89a5   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;89a6   ; D, byte alto: donde van los colores de lo que se pinta
	inc hl			;89a7   ; HL al byte siguiente, para la proxima
	push hl			;89a8   ; guarda HL mientras llama a a_vram y linea_de_abajo
pon_los_colores_1:
	ld hl,(0887dh)		;89a9   ; donde van los colores de lo que se pinta
	ex de,hl			;89ac   ; HL pasa a DE: donde van los colores de lo que se pinta
	srl b		;89ad   ; B: entre 2
	ld a,c			;89af
	or a			;89b0   ; A es cero?
	jr z,pon_los_colores_4		;89b1   ; si: adelante, a 0x89CE
	ld a,(hl)			;89b3   ; lee el byte que toca
	ex de,hl			;89b4   ; HL pasa a DE, y al reves
pon_los_colores_2:
	push af			;89b5   ; guarda A y banderas mientras llama a a_vram y linea_de_abajo
	push bc			;89b6   ; guarda BC mientras llama a a_vram y linea_de_abajo
	push hl			;89b7   ; guarda HL mientras llama a a_vram
pon_los_colores_3:
	call a_vram		;89b8   ; A en la direccion HL de la VRAM
	inc l			;89bb
	inc l			;89bc
	inc l			;89bd
	inc l			;89be
	inc l			;89bf
	inc l			;89c0
	inc l			;89c1
	inc l			;89c2
	djnz pon_los_colores_3		;89c3   ; repite desde 0x89B8, B vueltas: A en la direccion HL de la VRAM
	pop hl			;89c5   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;89c6   ; HL, la linea siguiente de la pantalla
	pop bc			;89c9   ; BC otra vez, como en 0x89B6
	pop af			;89ca   ; A y banderas otra vez, como en 0x89B5
	dec c			;89cb
	jr nz,pon_los_colores_2		;89cc   ; no: atras, a 0x89B5: A en la direccion HL de la VRAM
pon_los_colores_4:
	pop hl			;89ce   ; HL otra vez, como en 0x89A8
	pop bc			;89cf   ; BC otra vez, como en 0x89A3
	pop de			;89d0   ; DE otra vez, como en 0x89A2
	ret			;89d1   ; fin de pon_los_colores
pon_los_colores_5:
	ld a,c			;89d2
	cp 010h		;89d3   ; 0x10?
	jr z,pon_los_colores_12		;89d5   ; si: adelante, a 0x8A34: el que dice el dibujo
	ld a,(02052h)		;89d7   ; marcas de como se pinta
	bit 1,a		;89da   ; bit 1 de marcas de como se pinta?
	jr nz,pon_los_colores_6		;89dc   ; si: adelante, a 0x89E2: el que dice el dibujo
	bit 2,a		;89de   ; bit 2 de marcas de como se pinta?
	jr z,pon_los_colores_12		;89e0   ; no: adelante, a 0x8A34: el que dice el dibujo
pon_los_colores_6:
	bit 6,b		;89e2   ; bit 6 de B?
	res 6,b		;89e4   ; quita el bit 6 de B
	call nz,pon_los_colores		;89e6   ; el que dice el dibujo
	ex de,hl			;89e9   ; HL pasa a DE: el que dice el dibujo
pon_los_colores_7:
	push bc			;89ea   ; guarda BC mientras llama a lee_vram y a_vram
	push de			;89eb   ; guarda DE mientras llama a lee_vram y a_vram
	push hl			;89ec   ; guarda HL mientras llama a lee_vram y a_vram
pon_los_colores_8:
	ld a,(de)			;89ed   ; lee el byte que toca
	rlca			;89ee   ; A: gira a la izquierda
	rlca			;89ef   ; A: gira a la izquierda
	rlca			;89f0   ; A: gira a la izquierda
	rlca			;89f1   ; A: gira a la izquierda
	and 0f0h		;89f2   ; A: solo los bits de 0xF0
	cpl			;89f4
	ld c,a			;89f5
	call lee_vram		;89f6   ; A, de la direccion HL
	and c			;89f9
	ld c,a			;89fa
	ld a,(de)			;89fb   ; lee el byte que toca
	and 0f0h		;89fc   ; A: solo los bits de 0xF0
	or c			;89fe
	call a_vram		;89ff   ; A en la direccion HL de la VRAM
	inc de			;8a02   ; DE al byte siguiente, que es el que toca
	djnz pon_los_colores_9		;8a03   ; repite desde 0x8907, B vueltas: el color del rectangulo
	jr pon_los_colores_10		;8a05   ; adelante, a 0x8A20: HL, la linea siguiente de la pantalla
pon_los_colores_9:
	ld a,(de)			;8a07   ; lee el byte que toca
	and 00fh		;8a08   ; A: solo los bits de 0x0F
	cpl			;8a0a
	ld c,a			;8a0b
	call lee_vram		;8a0c   ; A, de la direccion HL
	and c			;8a0f
	ld c,a			;8a10
	ld a,(de)			;8a11   ; lee el byte que toca
	rlca			;8a12   ; A: gira a la izquierda
	rlca			;8a13   ; A: gira a la izquierda
	rlca			;8a14   ; A: gira a la izquierda
	rlca			;8a15   ; A: gira a la izquierda
	and 00fh		;8a16   ; A: solo los bits de 0x0F
	or c			;8a18
	call a_vram		;8a19   ; A en la direccion HL de la VRAM
	inc de			;8a1c   ; DE al byte siguiente, para la proxima
	inc hl			;8a1d   ; HL al byte siguiente, para la proxima
	djnz pon_los_colores_8		;8a1e   ; repite desde 0x89ED, B vueltas
pon_los_colores_10:
	pop hl			;8a20   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8a21   ; HL, la linea siguiente de la pantalla
	pop de			;8a24   ; DE otra vez, como en 0x89EB
	pop bc			;8a25   ; BC otra vez, como en 0x89EA
	ld a,b			;8a26
	add a,e			;8a27
	ld e,a			;8a28
	jr nc,pon_los_colores_11		;8a29   ; no: adelante, a 0x8A2C
	inc d			;8a2b
pon_los_colores_11:
	dec c			;8a2c
	jr nz,pon_los_colores_7		;8a2d   ; no: atras, a 0x89EA
	pop iy		;8a2f   ; saca IY, que se guardo antes de llegar aqui
	pop ix		;8a31   ; saca IX, que se guardo antes de llegar aqui
	ret			;8a33   ; fin de pon_los_colores
pon_los_colores_12:
	bit 6,b		;8a34   ; bit 6 de B?
	res 6,b		;8a36   ; quita el bit 6 de B
	call nz,pon_los_colores		;8a38   ; el que dice el dibujo
	ex de,hl			;8a3b   ; HL pasa a DE: el que dice el dibujo
pon_los_colores_13:
	push bc			;8a3c   ; guarda BC mientras llama a lee_vram y a_vram
	push de			;8a3d   ; guarda DE mientras llama a lee_vram y a_vram
	push hl			;8a3e   ; guarda HL mientras llama a lee_vram y a_vram
pon_los_colores_14:
	ld a,(de)			;8a3f   ; lee el byte que toca
	rlca			;8a40   ; A: gira a la izquierda
	rlca			;8a41   ; A: gira a la izquierda
	rlca			;8a42   ; A: gira a la izquierda
	rlca			;8a43   ; A: gira a la izquierda
	ld a,0f0h		;8a44
	cpl			;8a46
	ld c,a			;8a47
	call lee_vram		;8a48   ; A, de la direccion HL
	and c			;8a4b
	ld c,a			;8a4c
	ld a,(de)			;8a4d   ; lee el byte que toca
	and 0f0h		;8a4e   ; A: solo los bits de 0xF0
	or c			;8a50
	call a_vram		;8a51   ; A en la direccion HL de la VRAM
	inc de			;8a54   ; DE al byte siguiente, que es el que toca
	djnz pon_los_colores_15		;8a55   ; la otra mitad de la columna
	jr pon_los_colores_16		;8a57   ; adelante, a 0x8A75: HL, la linea siguiente de la pantalla
pon_los_colores_15:
	ld a,(de)			;8a59   ; lee el byte que toca
	ld a,00fh		;8a5a
	cpl			;8a5c
	ld c,a			;8a5d
	call lee_vram		;8a5e   ; A, de la direccion HL
	and c			;8a61
	ld c,a			;8a62
	ld a,(de)			;8a63   ; lee el byte que toca
	rlca			;8a64   ; A: gira a la izquierda
	rlca			;8a65   ; A: gira a la izquierda
	rlca			;8a66   ; A: gira a la izquierda
	rlca			;8a67   ; A: gira a la izquierda
	and 00fh		;8a68   ; A: solo los bits de 0x0F
	or c			;8a6a
	call a_vram		;8a6b   ; A en la direccion HL de la VRAM
	inc de			;8a6e   ; DE al byte siguiente, para la proxima
	ld a,008h		;8a6f
	add a,l			;8a71
	ld l,a			;8a72
	djnz pon_los_colores_14		;8a73   ; repite desde 0x8A3F, B vueltas
pon_los_colores_16:
	pop hl			;8a75   ; HL otra vez: HL, la linea siguiente de la pantalla
	call linea_de_abajo		;8a76   ; HL, la linea siguiente de la pantalla
	pop de			;8a79   ; DE otra vez, como en 0x8A3D
	pop bc			;8a7a   ; BC otra vez, como en 0x8A3C
	ld a,b			;8a7b
	add a,e			;8a7c
	ld e,a			;8a7d
	jr nc,pon_los_colores_17		;8a7e   ; no: adelante, a 0x8A81
	inc d			;8a80
pon_los_colores_17:
	dec c			;8a81
	jr nz,pon_los_colores_13		;8a82   ; no: atras, a 0x8A3C
	pop iy		;8a84   ; saca IY, que se guardo antes de llegar aqui
	pop ix		;8a86   ; saca IX, que se guardo antes de llegar aqui
	ret			;8a88   ; fin de pon_los_colores

; ----------------------------------------------------------------------
; DATOS hueco_4: Sin usar
;   0x8a89..0x8b89  (256 bytes)
DATA_hueco_4:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a89  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8a99  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8aa9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ab9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ac9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ad9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ae9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8af9  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b09  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b19  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b29  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b39  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b49  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b59  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b69  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8b79  ................

; ----------------------------------------------------------------------
; DATOS lista_de_efectos: Diez partituras
;   0x8b89..0x8b9d  (20 bytes)
DATA_lista_de_efectos:
	defb 0c1h,08bh,0d4h,08bh,00ch,08ch,0e7h,08bh,0f2h,08bh,001h,08ch,0bah,08bh,01bh,08ch	; 8b89  ................
	defb 0abh,08bh,09dh,08bh	; 8b99

; ----------------------------------------------------------------------
; DATOS sonido_dispara: Dispara
;   0x8b9d..0x8bab  (14 bytes)
DATA_sonido_dispara:
	defb 083h,009h,08ch,00ah,086h,098h,001h,012h,08eh,000h,010h,004h,000h,080h	; 8b9d  ..............

; ----------------------------------------------------------------------
; DATOS sonido_acierto: Da al pterodactilo
;   0x8bab..0x8bba  (15 bytes)
DATA_sonido_acierto:
	defb 083h,009h,001h,00ch,002h,000h,000h,0c9h,002h,000h,000h,086h,002h,000h,080h	; 8bab  ...............

; ----------------------------------------------------------------------
; DATOS sonido_hueco: El que no suena nunca
;   0x8bba..0x8bc1  (7 bytes)
DATA_sonido_hueco:
	defb 083h,009h,001h,0c3h,006h,000h,080h	; 8bba

; ----------------------------------------------------------------------
; DATOS sonido_la_cogen: Se la llevan, o cae en la telarania
;   0x8bc1..0x8bd4  (19 bytes)
DATA_sonido_la_cogen:
	defb 083h,00ah,003h,0bch,002h,000h,003h,0f4h,002h,000h,004h,070h,004h,000h,005h,098h	; 8bc1  ...........p....
	defb 004h,000h,080h	; 8bd1

; ----------------------------------------------------------------------
; DATOS sonido_otra_pulga: Mil puntos
;   0x8bd4..0x8be7  (19 bytes)
DATA_sonido_otra_pulga:
	defb 083h,009h,001h,00ch,006h,000h,001h,052h,006h,000h,001h,00ch,006h,000h,001h,052h	; 8bd4  .......R.......R
	defb 006h,000h,080h	; 8be4

; ----------------------------------------------------------------------
; DATOS sonido_se_posa: Llega al suelo
;   0x8be7..0x8bf2  (11 bytes)
DATA_sonido_se_posa:
	defb 083h,00bh,098h,000h,012h,08eh,001h,0c3h,004h,000h,080h	; 8be7  ...........

; ----------------------------------------------------------------------
; DATOS sonido_rebota: Resbala
;   0x8bf2..0x8c01  (15 bytes)
DATA_sonido_rebota:
	defb 083h,009h,098h,000h,012h,08eh,095h,000h,012h,08eh,000h,071h,008h,000h,080h	; 8bf2  ...........q...

; ----------------------------------------------------------------------
; DATOS sonido_salta: Salta
;   0x8c01..0x8c0c  (11 bytes)
DATA_sonido_salta:
	defb 083h,007h,095h,000h,030h,08eh,000h,038h,004h,000h,080h	; 8c01  ....0..8...

; ----------------------------------------------------------------------
; DATOS sonido_mosca: Una mosca cogida
;   0x8c0c..0x8c1b  (15 bytes)
DATA_sonido_mosca:
	defb 083h,009h,000h,043h,001h,000h,000h,032h,001h,000h,000h,022h,001h,000h,080h	; 8c0c  ...C...2..."...

; ----------------------------------------------------------------------
; DATOS sonido_bonificacion: Cuenta los puntos
;   0x8c1b..0x8c25  (10 bytes)
DATA_sonido_bonificacion:
	defb 083h,009h,000h,043h,001h,000h,09eh,007h,000h,080h	; 8c1b  ...C......

; ----------------------------------------------------------------------
; DATOS musica_del_menu: Sus tres voces
;   0x8c25..0x8c2b  (6 bytes)
DATA_musica_del_menu:
	defb 02bh,08ch,0f2h,08dh,020h,08dh	; 8c25

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La melodia
;   0x8c2b..0x8d20  (245 bytes)
DATA_musica_voz_1:
	defb 083h,008h,095h,002h,015h,08eh,098h,001h,014h,08eh,08fh,002h,08fh,002h,000h,050h	; 8c2b  ...............P
	defb 024h,000h,000h,059h,00ch,000h,000h,064h,024h,000h,000h,050h,00ch,000h,000h,04bh	; 8c3b  $..Y...d$..P...K
	defb 00ch,000h,000h,050h,00ch,000h,000h,059h,00ch,000h,000h,064h,00ch,000h,000h,06ah	; 8c4b  ...P...Y...d...j
	defb 018h,000h,000h,050h,018h,000h,000h,064h,048h,000h,09eh,018h,000h,092h,08fh,002h	; 8c5b  ...P...dH.......
	defb 08fh,002h,000h,04bh,006h,000h,09eh,006h,000h,092h,000h,04bh,00ch,000h,000h,050h	; 8c6b  ...K.......K...P
	defb 00ch,000h,000h,059h,018h,000h,000h,096h,00ch,000h,000h,077h,00ch,000h,000h,04bh	; 8c7b  ...Y.......w...K
	defb 012h,000h,000h,043h,012h,000h,000h,03ch,00ch,000h,000h,043h,018h,000h,000h,04bh	; 8c8b  ...C...<...C...K
	defb 018h,000h,000h,050h,048h,000h,09eh,018h,000h,092h,092h,08fh,002h,098h,002h,012h	; 8c9b  ...PH...........
	defb 08eh,000h,059h,00ch,000h,000h,059h,00ch,000h,000h,059h,012h,000h,000h,059h,00ch	; 8cab  ..Y...Y...Y...Y.
	defb 000h,000h,059h,00ch,000h,000h,059h,006h,000h,000h,059h,018h,000h,000h,064h,00ch	; 8cbb  ..Y...Y...Y...d.
	defb 000h,000h,064h,00ch,000h,000h,064h,012h,000h,000h,064h,00ch,000h,000h,064h,00ch	; 8ccb  ..d...d...d...d.
	defb 000h,000h,064h,006h,000h,000h,064h,018h,000h,000h,06ah,00ch,000h,000h,06ah,00ch	; 8cdb  ..d...d...j...j.
	defb 000h,000h,06ah,012h,000h,000h,06ah,00ch,000h,000h,06ah,00ch,000h,000h,06ah,006h	; 8ceb  ..j...j...j...j.
	defb 000h,000h,06ah,018h,000h,000h,064h,00ch,000h,000h,064h,00ch,000h,000h,064h,012h	; 8cfb  ..j...d...d...d.
	defb 000h,000h,064h,00ch,000h,000h,064h,00ch,000h,000h,064h,006h,000h,000h,064h,018h	; 8d0b  ..d...d...d...d.
	defb 000h,092h,09bh,02bh,08ch	; 8d1b

; ----------------------------------------------------------------------
; DATOS musica_voz_2: El bajo
;   0x8d20..0x8df2  (210 bytes)
DATA_musica_voz_2:
	defb 083h,009h,098h,001h,012h,08eh,08fh,002h,08fh,002h,08fh,002h,003h,0bch,012h,000h	; 8d20  ................
	defb 003h,024h,006h,000h,09eh,00ch,000h,002h,07eh,00ch,000h,092h,002h,05ah,012h,000h	; 8d30  .$......~....Z..
	defb 001h,0deh,006h,000h,09eh,00ch,000h,002h,0cch,00ch,000h,002h,07eh,012h,000h,003h	; 8d40  ............~...
	defb 053h,006h,000h,09eh,00ch,000h,003h,0f4h,00ch,000h,08fh,002h,003h,0bch,012h,000h	; 8d50  S...............
	defb 003h,024h,006h,000h,09eh,00ch,000h,002h,07eh,00ch,000h,092h,092h,08fh,002h,08fh	; 8d60  .$......~.......
	defb 003h,002h,0cch,012h,000h,002h,05ah,006h,000h,09eh,00ch,000h,001h,0deh,00ch,000h	; 8d70  ......Z.........
	defb 092h,002h,0cch,012h,000h,003h,0bch,006h,000h,09eh,00ch,000h,004h,0b4h,00ch,000h	; 8d80  ................
	defb 08fh,002h,003h,0bch,012h,000h,003h,024h,006h,000h,09eh,00ch,000h,002h,07eh,00ch	; 8d90  .......$......~.
	defb 000h,092h,092h,092h,08fh,002h,08fh,002h,003h,0bch,012h,000h,002h,0cch,006h,000h	; 8da0  ................
	defb 09eh,00ch,000h,002h,05ah,00ch,000h,092h,08fh,002h,003h,0bch,012h,000h,003h,024h	; 8db0  ....Z..........$
	defb 006h,000h,09eh,00ch,000h,002h,07eh,00ch,000h,092h,08fh,002h,003h,0f4h,012h,000h	; 8dc0  ......~.........
	defb 003h,053h,006h,000h,09eh,00ch,000h,002h,07eh,00ch,000h,092h,08fh,002h,003h,0bch	; 8dd0  .S......~.......
	defb 012h,000h,003h,024h,006h,000h,09eh,00ch,000h,002h,07eh,00ch,000h,092h,092h,09bh	; 8de0  ...$......~.....
	defb 020h,08dh	; 8df0

; ----------------------------------------------------------------------
; DATOS musica_voz_3: El ritmo
;   0x8df2..0x8e0b  (25 bytes)
DATA_musica_voz_3:
	defb 098h,001h,02eh,08eh,08ch,000h,089h,09eh,006h,000h,086h,083h,00bh,09eh,00ch,000h	; 8df2  ................
	defb 083h,008h,09eh,006h,000h,09eh,00ch,000h,083h	; 8e02  .........

; ----------------------------------------------------------------------
; DATOS curvas: Las de volumen y de tono
;   0x8e0b..0x8e32  (39 bytes)
DATA_curvas:
	defb 00bh,09eh,00ch,000h,09bh,0f8h,08dh,0ffh,080h,081h,000h,000h,000h,000h,001h,0ffh	; 8e0b  ................
	defb 001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh,001h,0ffh	; 8e1b  ................
	defb 001h,0ffh,081h,0feh,080h,003h,080h	; 8e2b

; ----------------------------------------------------------------------
; DATOS hueco_5: Las variables, las fichas y el cuadro: aqui, sin usar todavia
;   0x8e32..0xc000  (12750 bytes)
DATA_hueco_5:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8e92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ea2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8eb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ec2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ed2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ee2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ef2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8f92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8fe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 8ff2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9002  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9012  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9022  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9032  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9042  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9052  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9062  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9072  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9082  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9092  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 90f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9102  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9112  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9122  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9132  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9142  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9152  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9162  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9172  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9182  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9192  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 91f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9202  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9212  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9222  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9232  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9242  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9252  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9262  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9272  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9282  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9292  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 92f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9302  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9312  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9322  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9332  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9342  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9352  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9362  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9372  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9382  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9392  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 93f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9402  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9412  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9422  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9432  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9442  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9452  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9462  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9472  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9482  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9492  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 94f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9502  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9512  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9522  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9532  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9542  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9552  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9562  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9572  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9582  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9592  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 95f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9602  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9612  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9622  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9632  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9642  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9652  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9662  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9672  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9682  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9692  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 96f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9702  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9712  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9722  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9732  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9742  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9752  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9762  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9772  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9782  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9792  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 97f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9802  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9812  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9822  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9832  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9842  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9852  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9862  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9872  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9882  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9892  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9902  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9912  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9922  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9932  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9942  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9952  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9962  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9972  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9982  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9992  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ab2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ad2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ae2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9af2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ba2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9be2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ca2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ce2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9da2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9db2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9de2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9df2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ea2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ec2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ed2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ee2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ef2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a002  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a012  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a022  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a032  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a042  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a052  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a062  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a072  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a082  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a092  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a0f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a102  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a112  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a122  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a132  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a142  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a152  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a162  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a172  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a182  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a192  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a1f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a202  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a212  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a222  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a232  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a242  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a252  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a262  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a272  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a282  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a292  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a2f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a302  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a312  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a322  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a332  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a342  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a352  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a362  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a372  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a382  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a392  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a3f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a402  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a412  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a422  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a432  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a442  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a452  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a462  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a472  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a482  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a492  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a4f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a502  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a512  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a522  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a532  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a542  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a552  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a562  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a572  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a582  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a592  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a5f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a602  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a612  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a622  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a632  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a642  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a652  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a662  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a672  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a682  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a692  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a6f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a702  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a712  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a722  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a732  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a742  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a752  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a762  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a772  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a782  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a792  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a7f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a802  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a812  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a822  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a832  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a842  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a852  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a862  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a872  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a882  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a892  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a8f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a902  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a912  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a922  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a932  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a942  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a952  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a962  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a972  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a982  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a992  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; a9f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aab2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aac2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aad2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aae2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aaf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ab92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aba2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; abf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ac92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aca2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ace2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; acf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ad92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ada2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; add2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ade2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; adf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ae92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aea2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aeb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aec2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aed2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aee2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aef2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; af92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; afe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aff2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b002  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b012  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b022  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b032  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b042  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b052  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b062  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b072  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b082  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b092  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b0f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b102  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b112  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b122  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b132  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b142  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b152  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b162  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b172  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b182  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b192  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b1f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b202  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b212  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b222  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b232  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b242  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b252  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b262  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b272  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b282  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b292  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b2f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b302  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b312  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b322  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b332  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b342  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b352  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b362  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b372  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b382  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b392  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b3f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b402  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b412  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b422  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b432  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b442  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b452  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b462  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b472  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b482  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b492  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b4f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b502  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b512  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b522  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b532  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b542  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b552  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b562  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b572  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b582  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b592  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b5f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b602  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b612  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b622  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b632  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b642  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b652  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b662  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b672  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b682  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b692  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b6f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b702  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b712  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b722  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b732  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b742  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b752  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b762  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b772  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b782  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b792  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b7f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b802  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b812  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b822  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b832  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b842  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b852  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b862  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b872  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b882  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b892  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b8f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b902  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b912  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b922  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b932  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b942  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b952  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b962  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b972  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b982  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b992  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9a2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9b2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9c2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9d2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9f2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf02  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf12  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf22  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf32  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf42  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf52  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf62  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf72  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf82  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf92  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe2  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff2  ..............

; ======================================================================
; CODIGO 0xc000..0xc1ae  (430 bytes)
; ======================================================================


grabador:		; El que hizo la cinta: graba el juego en sus dos bloques
	di			;c000   ; sin interrupciones mientras: 2 vueltas
	ld sp,0f000h		;c001
	ld b,002h		;c004   ; 2 vueltas
	call espera_un_rato		;c006   ; B vueltas de 65
	call pon_la_bios		;c009   ; en la pagina 0
	in a,(0feh)		;c00c   ; que RAM se ve en 0x8000
	push af			;c00e   ; guarda A y banderas mientras llama a la BIOS y graba_el_primer_trozo
	in a,(0fch)		;c00f
	out (0feh),a		;c011   ; que RAM se ve en 0x8000
	ld a,001h		;c013
	call 000eah		;c015   ; BIOS TAPOON - Turns on the cassette motor and writes the header
	call graba_el_primer_trozo		;c018   ; 0x3F00 bytes, desde 0x8100
	pop af			;c01b   ; A y banderas otra vez: que RAM se ve
	out (0feh),a		;c01c   ; que RAM se ve en 0x8000
	ld a,001h		;c01e
	call 000eah		;c020   ; BIOS TAPOON - Turns on the cassette motor and writes the header
	call graba_el_segundo_trozo		;c023   ; 0x9000 bytes, desde 0x4000
	call para_el_motor		;c026   ; el del casete
grabador_1:
	jp grabador_1		;c029   ; adelante, a 0xC029
graba_el_primer_trozo:		; 0x3F00 bytes, desde 0x8100
	ld hl,08100h		;c02c
	ld bc,03f00h		;c02f
	jr graba_uno_a_uno		;c032   ; BC bytes de HL a la cinta
graba_el_segundo_trozo:		; 0x9000 bytes, desde 0x4000
	ld hl,04000h		;c034
	ld bc,09000h		;c037
graba_uno_a_uno:		; BC bytes de HL a la cinta
	push bc			;c03a   ; guarda BC mientras llama a la BIOS
	push hl			;c03b   ; guarda HL mientras llama a la BIOS
	ld a,(hl)			;c03c   ; lee el byte que toca
	nop			;c03d
	nop			;c03e
	nop			;c03f
	call 000edh		;c040   ; BIOS TAPOUT - Writes data on the tape
	pop hl			;c043   ; HL otra vez, como en 0xC03B
	pop bc			;c044   ; BC otra vez, como en 0xC03A
	inc hl			;c045   ; HL al byte siguiente, para la proxima
	dec bc			;c046   ; BC, una vuelta menos
	ld a,b			;c047   ; queda algo en BC?
	or c			;c048   ; cero si los dos bytes de BC lo son
	jr nz,graba_uno_a_uno		;c049   ; no: BC bytes de HL a la cinta
	ret			;c04b   ; fin de graba_uno_a_uno
motor_en_marcha:		; El del casete
	ld a,008h		;c04c
	out (0abh),a		;c04e
	ret			;c050   ; fin de motor_en_marcha
para_el_motor:		; El del casete
	ld a,009h		;c051
	out (0abh),a		;c053
	ret			;c055   ; fin de para_el_motor
espera_un_rato:		; B vueltas de 65.536
	ld hl,00000h		;c056
espera_un_rato_1:
	dec hl			;c059   ; HL, al byte de antes
	ld a,l			;c05a
	or h			;c05b
	jr nz,espera_un_rato_1		;c05c   ; no: atras, a 0xC059
	djnz espera_un_rato		;c05e   ; repite desde 0xC056, B vueltas
	ret			;c060   ; fin de espera_un_rato
suelto_apaga_la_pantalla:		; El final de una rutina que escribe en el VDP
	out (099h),a		;c061   ; al VDP
	ld a,087h		;c063
	out (099h),a		;c065   ; al VDP
	ret			;c067   ; fin de suelto_apaga_la_pantalla
calslt:		; Llama a la rutina IX de la BIOS con ella en la pagina 0
	call pon_la_bios		;c068   ; en la pagina 0
	call llama_a_ix		;c06b   ; jp
	call pon_la_ram		;c06e   ; en la pagina 0
	ei			;c071   ; vuelven las interrupciones, y con ellas la musica
	ret			;c072   ; fin de calslt
llama_a_ix:		; jp (ix)
	jp (ix)		;c073
pon_la_ram:		; En la pagina 0
	di			;c075   ; sin interrupciones mientras: la ranura de la RAM
	push hl			;c076   ; guarda HL mientras llama a pon_ranura
	push de			;c077   ; guarda DE mientras llama a pon_ranura
	push bc			;c078   ; guarda BC mientras llama a pon_ranura
	push af			;c079   ; guarda A y banderas mientras llama a pon_ranura
	ld hl,00000h		;c07a
	ld a,(0c1aeh)		;c07d   ; la ranura de la RAM
	call pon_ranura		;c080   ; la ranura A en la pagina de HL
	pop af			;c083   ; A y banderas otra vez, como en 0xC079
	pop bc			;c084   ; BC otra vez, como en 0xC078
	pop de			;c085   ; DE otra vez, como en 0xC077
	pop hl			;c086   ; HL otra vez, como en 0xC076
	ret			;c087   ; fin de pon_la_ram
pon_la_bios:		; En la pagina 0
	di			;c088   ; sin interrupciones mientras: la ranura de la BIOS
	push hl			;c089   ; guarda HL mientras llama a pon_ranura
	push bc			;c08a   ; guarda BC mientras llama a pon_ranura
	push de			;c08b   ; guarda DE mientras llama a pon_ranura
	push af			;c08c   ; guarda A y banderas mientras llama a pon_ranura
	ld hl,00000h		;c08d
	ld a,(0fcc1h)		;c090   ; la ranura de la BIOS
	call pon_ranura		;c093   ; la ranura A en la pagina de HL
	pop af			;c096   ; A y banderas otra vez, como en 0xC08C
	pop de			;c097   ; DE otra vez, como en 0xC08B
	pop bc			;c098   ; BC otra vez, como en 0xC08A
	pop hl			;c099   ; HL otra vez, como en 0xC089
	ret			;c09a   ; fin de pon_la_bios
pon_ranura:		; La ranura A en la pagina de HL
	call mascaras_de_ranura		;c09b   ; B, C, D y E, para cambiar una pagina
	jp m,pon_ranura_doble		;c09e   ; salta: con ranuras dentro de ranuras
	in a,(0a8h)		;c0a1   ; las ranuras de las cuatro paginas
	and c			;c0a3
	or b			;c0a4
	out (0a8h),a		;c0a5   ; las ranuras de las cuatro paginas
	ret			;c0a7   ; fin de pon_ranura
pon_ranura_doble:		; Con ranuras dentro de ranuras
	push hl			;c0a8   ; guarda HL mientras llama a pon_la_subranura
	call pon_la_subranura		;c0a9   ; la de esa pagina
	ld c,a			;c0ac
	ld b,000h		;c0ad   ; 0 vueltas
	ld a,l			;c0af
	and h			;c0b0
	or d			;c0b1
	ld hl,0fcc5h		;c0b2   ; 0xFCC5: a lo que se suma
	add hl,bc			;c0b5   ; 0xFCC5: a lo que se suma + BC
	ld (hl),a			;c0b6   ; lo guarda donde apunta HL
	pop hl			;c0b7   ; HL otra vez, como en 0xC0A8
	ld a,c			;c0b8
	jr pon_ranura		;c0b9   ; la ranura A en la pagina de HL
calslt_larga:		; La de la BIOS, copiada
	exx			;c0bb   ; cambia al otro juego de registros
	ex af,af'			;c0bc   ; guarda A en el otro juego
	push iy		;c0bd   ; IY pasa a A y banderas
	pop af			;c0bf   ; y ya esta en A y banderas
	push ix		;c0c0   ; IX pasa a HL
	pop hl			;c0c2   ; y ya esta en HL
	call mascaras_de_ranura		;c0c3   ; B, C, D y E, para cambiar una pagina
	jp m,mascaras_de_ranura_3		;c0c6   ; la ranura esta partida en cuatro
	in a,(0a8h)		;c0c9   ; las ranuras de las cuatro paginas
	push af			;c0cb   ; guarda A y banderas: se saca mas adelante, en otra parte
	and c			;c0cc
	or b			;c0cd
	exx			;c0ce   ; vuelve a los de antes
	jp 0f38ch		;c0cf   ; BIOS CLPRIM - Routine that calls a routine in a primary slot
mascaras_de_ranura:		; B, C, D y E, para cambiar una pagina
	di			;c0d2   ; sin interrupciones: va a usar la pila o el VDP
	push af			;c0d3   ; guarda A y banderas: hace falta para otra cosa
	ld a,h			;c0d4
	rlca			;c0d5   ; A: gira a la izquierda
	rlca			;c0d6   ; A: gira a la izquierda
	and 003h		;c0d7   ; A: solo los bits de 3
	ld e,a			;c0d9
	ld a,0c0h		;c0da
mascaras_de_ranura_1:
	rlca			;c0dc   ; A: gira a la izquierda
	rlca			;c0dd   ; A: gira a la izquierda
	dec e			;c0de
	jp p,mascaras_de_ranura_1		;c0df   ; hasta la pagina pedida
	ld e,a			;c0e2
	cpl			;c0e3
	ld c,a			;c0e4
	pop af			;c0e5   ; A y banderas otra vez, como en 0xC0D3
	push af			;c0e6   ; guarda A y banderas: el bucle lo gasta
	and 003h		;c0e7   ; A: solo los bits de 3
	inc a			;c0e9
	ld b,a			;c0ea
	ld a,0abh		;c0eb
mascaras_de_ranura_2:
	add a,055h		;c0ed   ; A + 0x55
	djnz mascaras_de_ranura_2		;c0ef   ; repite desde 0xC0ED, B vueltas
	ld d,a			;c0f1
	and e			;c0f2
	ld b,a			;c0f3
	pop af			;c0f4   ; A y banderas otra vez, como en 0xC0E6
	and a			;c0f5   ; sale sin acarreo, y con Z si A es cero
	ret			;c0f6   ; sale con Z si A es cero, y sin acarreo de mascaras_de_ranura
mascaras_de_ranura_3:
	push af			;c0f7   ; guarda A y banderas: hace falta para otra cosa
	and 003h		;c0f8   ; A: solo los bits de 3
	jr nz,mascaras_de_ranura_4		;c0fa   ; no: adelante, a 0xC102: la de esa pagina
	ld a,h			;c0fc
	and 0c0h		;c0fd   ; A: solo los bits de 0xC0
	jp z,calslt_doble		;c0ff   ; si: en la pagina 3
mascaras_de_ranura_4:
	pop af			;c102   ; A y banderas otra vez: la de esa pagina
	call pon_la_subranura		;c103   ; la de esa pagina
	push af			;c106   ; A y banderas pasa a IY
	pop iy		;c107   ; y ya esta en IY
	push hl			;c109   ; guarda HL, que saldra en DE
	push bc			;c10a   ; guarda BC mientras llama a calslt_larga
	ld c,a			;c10b
	ld b,000h		;c10c   ; B a cero: solo cuenta C
	ld a,l			;c10e
	and h			;c10f
	or d			;c110
	ld hl,0fcc5h		;c111   ; 0xFCC5: a lo que se suma
	add hl,bc			;c114   ; 0xFCC5: a lo que se suma + BC
	ld (hl),a			;c115   ; lo guarda donde apunta HL
	push hl			;c116   ; guarda HL mientras llama a calslt_larga
	ex af,af'			;c117   ; guarda A en el otro juego: la de la BIOS, copiada
	exx			;c118   ; cambia al otro juego de registros: la de la BIOS, copiada
	call calslt_larga		;c119   ; la de la BIOS, copiada
	exx			;c11c   ; vuelve a los de antes
	ex af,af'			;c11d   ; recupera el A guardado
	pop hl			;c11e   ; HL otra vez, como en 0xC116
	pop bc			;c11f   ; BC otra vez, como en 0xC10A
	pop de			;c120   ; DE, con lo que habia en HL
	ld a,i		;c121
	push af			;c123   ; guarda A y banderas: hace falta para otra cosa (las ranuras de las cuatro paginas)
	ld a,b			;c124
	and 03fh		;c125   ; A: solo los bits de 0x3F
	or c			;c127
	di			;c128   ; sin interrupciones mientras: las ranuras de las cuatro paginas
	out (0a8h),a		;c129   ; las ranuras de las cuatro paginas
	ld a,e			;c12b
	ld (0ffffh),a		;c12c
	ld a,b			;c12f
	out (0a8h),a		;c130   ; las ranuras de las cuatro paginas
	ld (hl),e			;c132
	pop af			;c133   ; A y banderas otra vez: si las interrupciones estaban quitadas
	jp po,mascaras_de_ranura_5		;c134   ; si las interrupciones estaban quitadas, siguen asi
	ei			;c137   ; vuelven las interrupciones, y con ellas la musica
mascaras_de_ranura_5:
	ex af,af'			;c138   ; guarda A en el otro juego
	exx			;c139   ; cambia al otro juego de registros
	ret			;c13a   ; fin de mascaras_de_ranura
pon_la_subranura:		; La de esa pagina
	push af			;c13b   ; guarda A y banderas: hace falta para otra cosa
	ld a,d			;c13c
	and 0c0h		;c13d   ; A: solo los bits de 0xC0
	ld c,a			;c13f
	pop af			;c140   ; A y banderas otra vez: las ranuras de las cuatro paginas
	push af			;c141   ; guarda A y banderas: hace falta para otra cosa (las ranuras de las cuatro paginas)
	ld d,a			;c142
	in a,(0a8h)		;c143   ; las ranuras de las cuatro paginas
	ld b,a			;c145
	and 03fh		;c146   ; A: solo los bits de 0x3F
	or c			;c148
	out (0a8h),a		;c149   ; las ranuras de las cuatro paginas
	ld a,d			;c14b
	rrca			;c14c   ; A: gira a la derecha
	rrca			;c14d   ; A: gira a la derecha
	and 003h		;c14e   ; A: solo los bits de 3
	ld d,a			;c150
	ld a,0abh		;c151
pon_la_subranura_1:
	add a,055h		;c153   ; A + 0x55
	dec d			;c155
	jp p,pon_la_subranura_1		;c156   ; hasta la subranura pedida
	and e			;c159
	ld d,a			;c15a
	ld a,e			;c15b
	cpl			;c15c
	ld h,a			;c15d
	ld a,(0ffffh)		;c15e
	cpl			;c161
	ld l,a			;c162
	and h			;c163
	or d			;c164
	ld (0ffffh),a		;c165
	ld a,b			;c168
	out (0a8h),a		;c169   ; las ranuras de las cuatro paginas
	pop af			;c16b   ; A y banderas otra vez, como en 0xC141
	and 003h		;c16c   ; A: solo los bits de 3
	ret			;c16e   ; fin de pon_la_subranura
calslt_doble:		; En la pagina 3
	pop af			;c16f   ; saca A y banderas, que se guardo antes de llegar aqui
	ld d,0fch		;c170
	and 00ch		;c172   ; A: solo los bits de 0x0C
	rrca			;c174   ; A: gira a la derecha
	rrca			;c175   ; A: gira a la derecha
	ld h,a			;c176
	in a,(0a8h)		;c177   ; las ranuras de las cuatro paginas
	ld b,a			;c179
	and 03fh		;c17a   ; A: solo los bits de 0x3F
	out (0a8h),a		;c17c   ; las ranuras de las cuatro paginas
	ld a,(0ffffh)		;c17e
	cpl			;c181
	ld c,a			;c182
	and d			;c183
	or h			;c184
	ld e,a			;c185
	ld (0ffffh),a		;c186
	ld a,b			;c189
	and d			;c18a
	out (0a8h),a		;c18b   ; las ranuras de las cuatro paginas
	ld a,b			;c18d
	ld (0ffc5h),a		;c18e
	push bc			;c191   ; guarda BC mientras llama a la BIOS
	exx			;c192   ; cambia al otro juego de registros
	ex af,af'			;c193   ; guarda A en el otro juego
	call 0f398h		;c194
	di			;c197   ; sin interrupciones mientras: las ranuras de las cuatro paginas
	ex af,af'			;c198   ; recupera el A guardado
	exx			;c199   ; vuelve a los de antes: las ranuras de las cuatro paginas
	pop bc			;c19a   ; BC otra vez: las ranuras de las cuatro paginas
	ld a,b			;c19b
	and 03fh		;c19c   ; A: solo los bits de 0x3F
	out (0a8h),a		;c19e   ; las ranuras de las cuatro paginas
	ld a,c			;c1a0
	ld (0ffffh),a		;c1a1
	ld a,b			;c1a4
	out (0a8h),a		;c1a5   ; las ranuras de las cuatro paginas
	ld a,c			;c1a7
	ld (0fcc5h),a		;c1a8
	ex af,af'			;c1ab   ; guarda A en el otro juego
	exx			;c1ac   ; cambia al otro juego de registros
	ret			;c1ad   ; fin de calslt_doble

; ----------------------------------------------------------------------
; DATOS restos_2: Un trozo de MSX-DOS: COMMAND.COM 1.11, de quien hizo la
;   cinta
;   0xc1ae..0xd000  (3666 bytes)
DATA_restos_2:
	defb 08bh,000h,014h,003h,0c8h,0fch,0c0h,0fch,01ah,012h,0aeh,00ch,0e8h,00ch,0c1h,0f1h	; c1ae  ................
	defb 014h,003h,0ach,0fch,0f3h,00ch,00ch,0ffh,010h,040h,042h,000h,000h,000h,00bh,040h	; c1be  .........@B....@
	defb 097h,0ebh,084h,074h,042h,000h,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0c0h,0fch	; c1ce  ...tB...........
	defb 044h,000h,080h,060h,097h,0ebh,014h,003h,055h,060h,092h,0f3h,014h,0fch,014h,003h	; c1de  D..`....U`......
	defb 0c8h,0fch,0c0h,0fch,044h,000h,073h,07ah,0dah,0ddh,0a9h,0ddh,0bbh,05ah,0dah,05ah	; c1ee  ....D.sz.....Z.Z
	defb 03ah,05bh,031h,000h,0d6h,021h,000h,0c3h,022h,013h,0d6h,001h,050h,010h,0cbh,038h	; c1fe  :[1..!.."...P..8
	defb 0cbh,019h,0edh,043h,015h,0d6h,011h,000h,000h,07eh,023h,083h,05fh,07eh,023h,08ah	; c20e  ...C.....~#._~#.
	defb 057h,00bh,078h,0b1h,020h,0f3h,0edh,053h,017h,0d6h,03ah,01ah,0d6h,0b7h,0c2h,000h	; c21e  W.x. ..S..:.....
	defb 0c3h,03ch,032h,01ah,0d6h,011h,084h,0c2h,00eh,009h,0cdh,005h,000h,021h,077h,0c2h	; c22e  .<2..........!w.
	defb 011h,02fh,0d6h,001h,00dh,000h,0edh,0b0h,011h,02fh,0d6h,00eh,00fh,0cdh,005h,000h	; c23e  ./......./......
	defb 0b7h,020h,015h,021h,000h,000h,022h,050h,0d6h,022h,052h,0d6h,023h,022h,03dh,0d6h	; c24e  . .!.."P."R.#"=.
	defb 03eh,001h,032h,019h,0d6h,0c3h,000h,0c3h,03eh,00dh,032h,081h,000h,03ah,038h,0f3h	; c25e  >.2.....>.2..:8.
	defb 0a7h,020h,003h,0cdh,098h,0cbh,0c3h,000h,0c3h,000h,041h,055h,054h,04fh,045h,058h	; c26e  . ........AUTOEX
	defb 045h,043h,042h,041h,054h,000h,00dh,00ah,043h,04fh,04dh,04dh,041h,04eh,044h,020h	; c27e  ECBAT...COMMAND 
	defb 076h,065h,072h,073h,069h,06fh,06eh,020h,031h,02eh,031h,031h,00dh,00ah,024h,037h	; c28e  version 1.11..$7
	defb 0f5h,03ah,008h,03fh,0b7h,028h,021h,0cdh,096h,00eh,0cdh,057h,00fh,020h,004h,0e6h	; c29e  .:.?.(!....W. ..
	defb 0a0h,020h,009h,0cdh,042h,00fh,028h,004h,0f1h,09fh,018h,091h,0f1h,03fh,09fh,018h	; c2ae  . ..B.(......?..
	defb 08ch,03ah,008h,03fh,0b7h,0c2h,094h,02bh,0c1h,0afh,021h,0b0h,010h,022h,026h,03fh	; c2be  .:.?...+..!.."&?
	defb 0c3h,01ch,02ch,0f6h,037h,0f5h,0cdh,0e6h,02ch,020h,0edh,022h,026h,03fh,078h,0b1h	; c2ce  ..,.7..., ."&?x.
	defb 028h,0dah,018h,0d4h,0f6h,037h,0f5h,0cdh,0e6h,02ch,020h,0dch,0d5h,0c5h,07eh,0feh	; c2de  (....7..., ...~.
	defb 02ch,020h,01dh,023h,022h,026h,03fh,0cdh,0e6h,02ch,020h,017h,022h,026h,03fh,079h	; c2ee  , .#"&?.., ."&?y
	defb 0c1h,0e1h,031h,000h,0d6h,01eh,0ffh,00eh,00eh,0cdh,005h,000h,032h,033h,0d4h,0cdh	; c2fe  ..1.........23..
	defb 072h,0d0h,011h,048h,0d3h,0cdh,08ch,0d0h,021h,016h,0c3h,0e5h,00eh,019h,0cdh,005h	; c30e  r..H....!.......
	defb 000h,032h,032h,0d4h,0c6h,041h,0cdh,07dh,0d0h,03eh,03eh,0cdh,07dh,0d0h,02ah,051h	; c31e  .22..A.}.>>.}.*Q
	defb 0d3h,022h,0e2h,0d3h,03ah,019h,0d6h,0b7h,020h,01fh,011h,050h,0d3h,03eh,080h,012h	; c32e  ."..:... ..P.>..
	defb 00eh,00ah,0cdh,005h,000h,03ah,051h,0d3h,0feh,080h,038h,00ah,03eh,07fh,032h,051h	; c33e  .....:Q...8.>.2Q
	defb 0d3h,03eh,00dh,032h,0d1h,0d3h,0c3h,0f2h,0c3h,011h,02fh,0d6h,00eh,00fh,0cdh,005h	; c34e  .>.2....../.....
	defb 000h,0b7h,011h,030h,0d1h,0c2h,0e9h,0cfh,021h,001h,000h,022h,03dh,0d6h,011h,031h	; c35e  ...0....!.."=..1
	defb 0d4h,00eh,01ah,0cdh,005h,000h,011h,052h,0d3h,0cdh,0bfh,0c3h,0feh,025h,020h,02eh	; c36e  .......R.....% .
	defb 0cdh,0bfh,0c3h,0feh,025h,028h,027h,0feh,00dh,028h,023h,0d6h,030h,038h,0eah,0feh	; c37e  ....%('..(#.08..
	defb 00ah,030h,0e6h,087h,021h,01bh,0d6h,085h,06fh,07eh,023h,066h,06fh,0b4h,028h,0d9h	; c38e  .0..!...o~#fo.(.
	defb 07eh,023h,0cdh,0beh,0ceh,028h,0d2h,038h,0d0h,0cdh,0e0h,0c3h,018h,0f2h,0cdh,0e0h	; c39e  ~#...(.8........
	defb 0c3h,0feh,00dh,020h,0c4h,07bh,0d6h,053h,032h,051h,0d3h,0cdh,0bfh,0c3h,0c3h,0f2h	; c3ae  ... .{.S2Q......
	defb 0c3h,0e5h,0d5h,0c5h,011h,02fh,0d6h,021h,001h,000h,00eh,027h,0cdh,005h,000h,0c1h	; c3be  ...../.!...'....
	defb 0d1h,0e1h,0b7h,020h,006h,03ah,031h,0d4h,0feh,01ah,0c0h,0afh,032h,019h,0d6h,03eh	; c3ce  ... .:1.....2..>
	defb 00dh,0c9h,0e5h,021h,0d0h,0d3h,0b7h,0edh,052h,0e1h,030h,003h,0feh,00dh,0c0h,012h	; c3de  ...!....R.0.....
	defb 013h,0c3h,07dh,0d0h,0cdh,077h,0d0h,03ah,051h,0d3h,0b7h,020h,00fh,02ah,0e2h,0d3h	; c3ee  ..}..w.:Q.. .*..
	defb 022h,051h,0d3h,0c9h,00eh,009h,0cdh,005h,000h,0c3h,072h,0d0h,021h,052h,0d3h,011h	; c3fe  "Q........r.!R..
	defb 0e7h,0d3h,0afh,0cdh,06ah,0cdh,0e5h,011h,081h,000h,006h,0ffh,07eh,012h,004h,023h	; c40e  ....j.......~..#
	defb 013h,0feh,00dh,020h,0f7h,078h,032h,080h,000h,0e1h,0cdh,01ah,0ceh,032h,0e4h,0d3h	; c41e  ... .x2......2..
	defb 011h,05ch,000h,03eh,001h,0cdh,06ah,0cdh,0cdh,01ah,0ceh,032h,0e5h,0d3h,011h,06ch	; c42e  .\.>..j....2...l
	defb 000h,03eh,001h,0cdh,06ah,0cdh,0cdh,01ah,0ceh,032h,0e6h,0d3h,0afh,032h,07ch,000h	; c43e  .>..j....2...2|.
	defb 021h,0e7h,0d3h,07eh,0b7h,020h,026h,023h,07eh,0feh,020h,0c8h,021h,09ah,0d0h,00eh	; c44e  !..~. &#~. .!...
	defb 00fh,006h,008h,011h,0e8h,0d3h,01ah,0beh,020h,009h,023h,013h,010h,0f8h,05eh,023h	; c45e  ........ .#...^#
	defb 056h,0ebh,0e9h,023h,010h,0fdh,023h,023h,00dh,020h,0e6h,018h,016h,0feh,0ffh,011h	; c46e  V..#..##. ......
	defb 087h,0d1h,0cah,002h,0c4h,05fh,01dh,023h,07eh,0feh,020h,020h,006h,00eh,00eh,0cdh	; c47e  ....._.#~.  ....
	defb 005h,000h,0c9h,03ah,0f0h,0d3h,0feh,020h,020h,02fh,011h,0f0h,0d3h,006h,003h,0cdh	; c48e  ...:...  /......
	defb 00ch,0ceh,011h,00ch,0d4h,00eh,01ah,0cdh,005h,000h,00eh,011h,011h,0e7h,0d3h,0cdh	; c49e  ................
	defb 005h,000h,0b7h,020h,014h,021h,041h,0d3h,0cdh,0cdh,0c4h,028h,032h,021h,03eh,0d3h	; c4ae  ... .!A....(2!>.
	defb 0cdh,0cdh,0c4h,028h,07ch,00eh,012h,018h,0e3h,011h,0a3h,0d1h,0c3h,002h,0c4h,011h	; c4be  ...(|...........
	defb 015h,0d4h,006h,003h,0cdh,008h,0cah,0c0h,011h,00ch,0d4h,00eh,00fh,0cdh,005h,000h	; c4ce  ................
	defb 021h,000h,000h,022h,02dh,0d4h,022h,02fh,0d4h,023h,022h,01ah,0d4h,0afh,0c9h,021h	; c4de  !.."-."/.#"....!
	defb 01bh,0d6h,006h,014h,0afh,077h,023h,010h,0fch,011h,054h,0d6h,021h,051h,0d3h,04eh	; c4ee  .....w#...T.!Q.N
	defb 006h,000h,003h,023h,0edh,0b0h,021h,054h,0d6h,011h,01bh,0d6h,006h,00ah,018h,012h	; c4fe  ...#..!T........
	defb 023h,07eh,0cdh,0beh,0ceh,038h,019h,020h,0f7h,0cdh,092h,0ceh,0cdh,0beh,0ceh,020h	; c50e  #~...8. ....... 
	defb 001h,023h,0cdh,092h,0ceh,038h,009h,0ebh,073h,023h,072h,023h,0ebh,02bh,010h,0e0h	; c51e  .#...8..s#r#.+..
	defb 021h,00ch,0d4h,011h,02fh,0d6h,001h,025h,000h,0edh,0b0h,03eh,001h,032h,019h,0d6h	; c52e  !.../..%...>.2..
	defb 0c9h,011h,044h,0d3h,0cdh,08ch,0d0h,02ah,01eh,0d4h,07dh,0b4h,020h,032h,02ah,01ch	; c53e  ..D....*..}. 2*.
	defb 0d4h,011h,0ceh,0d4h,0edh,052h,030h,028h,021h,0cdh,0d5h,0f9h,0ebh,021h,084h,0c5h	; c54e  .....R0(!....!..
	defb 001h,00eh,000h,0edh,0b0h,021h,00ch,0d4h,001h,025h,000h,0edh,0b0h,011h,000h,001h	; c55e  .....!...%......
	defb 00eh,01ah,0cdh,005h,000h,02ah,01ch,0d4h,011h,0dbh,0d5h,00eh,027h,0c3h,005h,000h	; c56e  .....*......'...
	defb 011h,0bch,0d1h,0c3h,002h,0c4h,0d3h,0d5h,000h,001h,000h,000h,011h,080h,000h,00eh	; c57e  ................
	defb 01ah,0c3h,005h,000h,0cdh,0cdh,0ceh,011h,05dh,000h,0cdh,00ah,0ceh,021h,081h,000h	; c58e  ........]....!..
	defb 0cdh,01ah,0ceh,011h,05ch,000h,03eh,00dh,0cdh,06ah,0cdh,03ah,0e5h,0d3h,021h,0e4h	; c59e  ....\.>..j.:..!.
	defb 0d3h,0b6h,077h,0e6h,001h,03eh,001h,028h,00eh,03ah,0b0h,0f3h,0c6h,004h,00fh,00fh	; c5ae  ..w..>.(.:......
	defb 00fh,00fh,0e6h,00fh,020h,001h,03ch,032h,035h,0d4h,032h,036h,0d4h,03eh,017h,032h	; c5be  .... .<25.26.>.2
	defb 037h,0d4h,0afh,032h,034h,0d4h,03ah,05ch,000h,0f6h,080h,032h,05ch,000h,00eh,011h	; c5ce  7..24.:\...2\...
	defb 0cdh,0e3h,0ceh,0c2h,0dfh,0c6h,03ah,019h,0d4h,0e6h,00eh,0c2h,0d9h,0c6h,021h,034h	; c5de  ......:.......!4
	defb 0d4h,034h,0cdh,0f6h,0cfh,03ah,0e4h,0d3h,0e6h,001h,0c2h,0a5h,0c6h,03ah,019h,0d4h	; c5ee  .4...:.......:..
	defb 0e6h,010h,028h,00ah,011h,0ddh,0d1h,00eh,009h,0cdh,005h,000h,018h,01ah,03ah,0ddh	; c5fe  ..(...........:.
	defb 0f3h,03dh,0cah,0a5h,0c6h,0c6h,007h,021h,0b0h,0f3h,0beh,0d2h,0a5h,0c6h,02ah,029h	; c60e  .=.....!......*)
	defb 0d4h,0edh,05bh,02bh,0d4h,0cdh,028h,0d0h,02ah,025h,0d4h,07dh,0b4h,028h,078h,03ah	; c61e  ..[+..(.*%.}.(x:
	defb 0ddh,0f3h,03dh,028h,072h,0c6h,008h,0e5h,021h,0b0h,0f3h,0beh,0e1h,030h,068h,0cdh	; c62e  ..=(r...!....0h.
	defb 07bh,0d0h,07dh,0e6h,01fh,05fh,04ch,029h,029h,029h,07ch,0e6h,00fh,057h,006h,000h	; c63e  {.}.._L)))|..W..
	defb 0cbh,039h,021h,0bch,007h,009h,0cdh,002h,0cfh,03ah,00eh,0f3h,0b7h,006h,008h,028h	; c64e  .9!......:.....(
	defb 007h,006h,006h,0cdh,003h,0d0h,006h,002h,023h,023h,0cdh,003h,0d0h,02ah,023h,0d4h	; c65e  ........##...*#.
	defb 07dh,0b4h,028h,033h,03ah,0ddh,0f3h,03dh,028h,02dh,0c6h,006h,0e5h,021h,0b0h,0f3h	; c66e  }.(3:..=(-...!..
	defb 0beh,0e1h,030h,023h,0cdh,07bh,0d0h,011h,000h,000h,044h,0cbh,038h,0cbh,038h,0cbh	; c67e  ..0#.{....D.8.8.
	defb 038h,029h,029h,029h,07ch,0e6h,03fh,06fh,060h,0cdh,053h,0cfh,006h,005h,0cdh,003h	; c68e  8)))|.?o`.S.....
	defb 0d0h,03ah,0e0h,0d3h,0cdh,07dh,0d0h,021h,036h,0d4h,035h,028h,007h,03eh,009h,0cdh	; c69e  .:...}.!6.5(.>..
	defb 07dh,0d0h,018h,027h,03ah,035h,0d4h,032h,036h,0d4h,03ah,0ddh,0f3h,03dh,020h,006h	; c6ae  }..':5.26.:..= .
	defb 011h,04ch,0d3h,0cdh,08ch,0d0h,0cdh,072h,0d0h,03ah,0e4h,0d3h,0e6h,002h,028h,00bh	; c6be  .L.....r.:....(.
	defb 021h,037h,0d4h,035h,020h,005h,036h,017h,0cdh,071h,0c7h,0cdh,0d9h,0ceh,0c3h,0e1h	; c6ce  !7.5 .6..q......
	defb 0c5h,03ah,034h,0d4h,0b7h,011h,0f8h,0d1h,0cah,002h,0c4h,02ah,035h,0d4h,07ch,0bdh	; c6de  .:4........*5.|.
	defb 028h,003h,0cdh,072h,0d0h,0cdh,00bh,0d0h,03ah,0b0h,0f3h,0feh,022h,0f5h,0d4h,07bh	; c6ee  (..r....:..."..{
	defb 0d0h,0f1h,0dch,072h,0d0h,03ah,05ch,000h,0e6h,07fh,05fh,00eh,01bh,0cdh,005h,000h	; c6fe  ...r.:\..._.....
	defb 0e5h,05fh,016h,000h,0cdh,0b2h,0cfh,0d1h,0cdh,0b2h,0cfh,0ebh,069h,060h,0cdh,028h	; c70e  ._..........i`.(
	defb 0d0h,011h,0ech,0d1h,0c3h,002h,0c4h,0cdh,0cdh,0ceh,011h,000h,001h,00eh,01ah,0cdh	; c71e  ................
	defb 005h,000h,011h,05ch,000h,00eh,00fh,0cdh,005h,000h,0b7h,011h,0f8h,0d1h,0c2h,002h	; c72e  ...\............
	defb 0c4h,021h,000h,000h,022h,07dh,000h,022h,07fh,000h,023h,022h,06ah,000h,011h,05ch	; c73e  .!.."}."..#"j..\
	defb 000h,021h,000h,0c2h,00eh,027h,0cdh,005h,000h,07dh,0b4h,028h,013h,011h,000h,001h	; c74e  .!...'...}.(....
	defb 01ah,013h,0feh,01ah,028h,00ah,0cdh,07dh,0d0h,02bh,07dh,0b4h,020h,0f2h,018h,0deh	; c75e  ....(..}.+}. ...
	defb 0c3h,072h,0d0h,011h,06eh,0d1h,0c3h,0e9h,0cfh,0cdh,0cdh,0ceh,011h,05ch,000h,00eh	; c76e  .r..n........\..
	defb 017h,0cdh,005h,000h,0b7h,0c8h,011h,01ch,0d2h,0c3h,002h,0c4h,0cdh,0cdh,0ceh,006h	; c77e  ................
	defb 00bh,021h,05dh,000h,03eh,03fh,0beh,023h,020h,01dh,010h,0fah,011h,007h,0d2h,00eh	; c78e  .!].>?.# .......
	defb 009h,0cdh,005h,000h,00eh,001h,0cdh,005h,000h,0f5h,0cdh,072h,0d0h,0f1h,0e6h,05fh	; c79e  ...........r..._
	defb 0feh,04eh,0c8h,0feh,059h,020h,0e5h,011h,05ch,000h,00eh,013h,0cdh,005h,000h,0b7h	; c7ae  .N..Y ..\.......
	defb 0c8h,011h,0f8h,0d1h,0c3h,002h,0c4h,021h,05dh,000h,07eh,0feh,04fh,020h,01dh,023h	; c7be  .......!].~.O .#
	defb 07eh,0feh,04eh,01eh,001h,028h,009h,0feh,046h,020h,011h,023h,0beh,020h,00dh,01dh	; c7ce  ~.N..(..F .#. ..
	defb 023h,07eh,0feh,020h,020h,006h,00eh,02eh,0cdh,005h,000h,0c9h,011h,029h,0d2h,0c3h	; c7de  #~.  ........)..
	defb 002h,0c4h,0edh,073h,03ch,0d4h,0afh,032h,054h,0d4h,032h,034h,0d4h,021h,000h,001h	; c7ee  ...s<..2T.24.!..
	defb 022h,03eh,0d4h,022h,04ch,0d4h,021h,081h,000h,0cdh,01ah,0ceh,011h,05ch,000h,0cdh	; c7fe  ">."L.!......\..
	defb 06dh,0c9h,022h,04eh,0d4h,0cdh,05dh,0c9h,020h,0fbh,011h,00ch,0d4h,0cdh,06dh,0c9h	; c80e  m."N..]. .....m.
	defb 079h,032h,0e6h,0d3h,020h,004h,013h,0cdh,00ah,0ceh,021h,00ch,0d4h,011h,040h,0d4h	; c81e  y2.. .....!...@.
	defb 0edh,0a0h,0ddh,021h,05dh,000h,0cdh,095h,0c9h,021h,041h,0d4h,0cdh,0f5h,0ceh,05fh	; c82e  ...!]....!A...._
	defb 0eeh,001h,04fh,021h,05dh,000h,0cdh,0f5h,0ceh,0a1h,04fh,03ah,054h,0d4h,0b1h,032h	; c83e  ..O!].....O:T..2
	defb 053h,0d4h,032h,050h,0d4h,087h,0b3h,032h,055h,0d4h,03ah,0e4h,0d3h,0cdh,0a7h,0c9h	; c84e  S.2P...2U.:.....
	defb 03ah,0e5h,0d3h,0cdh,0a7h,0c9h,032h,0e4h,0d3h,00eh,011h,0cdh,0e3h,0ceh,011h,0f8h	; c85e  :.....2.........
	defb 0d1h,0c2h,002h,0c4h,03ah,055h,0d4h,0e6h,001h,028h,006h,0cdh,0f6h,0cfh,0cdh,072h	; c86e  ....:U...(.....r
	defb 0d0h,0cdh,0bbh,0c9h,021h,040h,0d4h,0edh,0a0h,0ddh,021h,00dh,0d4h,0cdh,095h,0c9h	; c87e  ....!@....!.....
	defb 0afh,012h,032h,051h,0d4h,032h,052h,0d4h,0cdh,000h,0cah,020h,03dh,03ah,055h,0d4h	; c88e  ..2Q.2R.... =:U.
	defb 0e6h,002h,011h,03bh,0d2h,0cah,049h,0c9h,03eh,001h,032h,051h,0d4h,03ah,053h,0d4h	; c89e  ...;..I.>.2Q.:S.
	defb 0b7h,028h,007h,032h,052h,0d4h,018h,022h,018h,023h,011h,00ch,0d4h,00eh,00fh,0cdh	; c8ae  .(.2R..".#......
	defb 005h,000h,02ah,03eh,0d4h,011h,021h,000h,019h,0ebh,021h,01ch,0d4h,001h,004h,000h	; c8be  ..*>..!...!.....
	defb 0edh,0b0h,021h,002h,000h,019h,036h,001h,018h,003h,0cdh,010h,0cah,03ah,055h,0d4h	; c8ce  ..!...6......:U.
	defb 0e6h,001h,028h,045h,021h,00dh,0d4h,011h,056h,0d4h,001h,00bh,000h,0edh,0b0h,02ah	; c8de  ..(E!...V......*
	defb 04eh,0d4h,0cdh,05dh,0c9h,028h,013h,0e5h,021h,00dh,0d4h,05dh,054h,0ddh,021h,056h	; c8ee  N..].(..!..]T.!V
	defb 0d4h,0cdh,095h,0c9h,0cdh,0edh,0c9h,0e1h,018h,0e8h,0cdh,079h,0cbh,03ah,0e4h,0d3h	; c8fe  ...........y.:..
	defb 032h,053h,0d4h,0cdh,0d9h,0ceh,0cah,072h,0c8h,018h,024h,00eh,011h,0cdh,0e3h,0ceh	; c90e  2S.....r..$.....
	defb 011h,0f8h,0d1h,0c2h,002h,0c4h,0cdh,0edh,0c9h,0cdh,0d9h,0ceh,028h,0f8h,02ah,04eh	; c91e  ............(.*N
	defb 0d4h,011h,05ch,000h,0cdh,060h,0c9h,022h,04eh,0d4h,020h,0dfh,0cdh,079h,0cbh,0cdh	; c92e  ..\..`."N. ..y..
	defb 0c1h,0cah,0cdh,00bh,0d0h,011h,0bfh,0d2h,0c3h,002h,0c4h,0edh,07bh,03ch,0d4h,02ah	; c93e  ............{<.*
	defb 03eh,0d4h,022h,04ch,0d4h,00eh,009h,0cdh,005h,000h,0cdh,072h,0d0h,018h,0e0h,011h	; c94e  >."L.......r....
	defb 00ch,0d4h,0cdh,092h,0ceh,0feh,02bh,020h,026h,03eh,001h,032h,054h,0d4h,023h,0d5h	; c95e  ......+ &>.2T.#.
	defb 03eh,001h,0cdh,06ah,0cdh,0d1h,01ah,0feh,0ffh,028h,016h,0b7h,020h,005h,03ah,032h	; c96e  >..j.....(.. .:2
	defb 0d4h,03ch,012h,0cdh,01ah,0ceh,0cdh,0a7h,0c9h,013h,01ah,01bh,0feh,020h,0c9h,0afh	; c97e  .<........... ..
	defb 0c9h,011h,087h,0d1h,0c3h,049h,0c9h,006h,00bh,07eh,023h,0feh,03fh,020h,003h,0ddh	; c98e  .....I...~#.? ..
	defb 07eh,000h,012h,013h,0ddh,023h,010h,0f1h,0c9h,0e6h,018h,0eah,0b6h,0c9h,0e6h,008h	; c99e  ~....#..........
	defb 032h,053h,0d4h,028h,003h,032h,050h,0d4h,03ah,053h,0d4h,0b7h,0c9h,02ah,04ch,0d4h	; c9ae  2S.(.2P.:S...*L.
	defb 011h,0d2h,0c1h,0b7h,0edh,052h,0d4h,0c1h,0cah,02ah,04ch,0d4h,022h,03eh,0d4h,0ebh	; c9be  .....R...*L.">..
	defb 021h,02dh,000h,019h,022h,04ch,0d4h,021h,021h,000h,019h,006h,008h,0afh,077h,023h	; c9ce  !-.."L.!!.....w#
	defb 010h,0fch,0d5h,0fdh,0e1h,02ah,04ch,0d4h,0fdh,075h,025h,0fdh,074h,026h,0c9h,0cdh	; c9de  .....*L..u%.t&..
	defb 000h,0cah,020h,01eh,03ah,051h,0d4h,0b7h,0c0h,011h,05dh,0d2h,00eh,009h,0cdh,005h	; c9ee  .. .:Q....].....
	defb 000h,0c9h,02ah,03eh,0d4h,011h,00ch,0d4h,006h,00ch,01ah,0beh,0c0h,023h,013h,010h	; c9fe  ..*>.........#..
	defb 0f9h,0c9h,021h,000h,000h,022h,02dh,0d4h,022h,02fh,0d4h,0afh,032h,018h,0d4h,011h	; ca0e  ..!.."-."/..2...
	defb 00ch,0d4h,00eh,00fh,0cdh,005h,000h,0b7h,0c0h,02ah,03eh,0d4h,011h,029h,000h,019h	; ca1e  .........*>..)..
	defb 0ebh,021h,020h,0d4h,001h,004h,000h,0edh,0b0h,021h,001h,000h,022h,01ah,0d4h,0edh	; ca2e  .! ......!.."...
	defb 05bh,04ch,0d4h,0d5h,00eh,01ah,0cdh,005h,000h,0d1h,021h,0ffh,0c2h,0b7h,0edh,052h	; ca3e  [L........!....R
	defb 011h,00ch,0d4h,00eh,027h,0cdh,005h,000h,0ebh,02ah,04ch,0d4h,019h,03ah,053h,0d4h	; ca4e  ....'....*L..:S.
	defb 0b7h,028h,010h,07bh,0b2h,028h,00ch,02ah,04ch,0d4h,042h,04bh,03eh,01ah,0edh,0b1h	; ca5e  .(.{.(.*L.BK>...
	defb 020h,001h,02bh,0fdh,02ah,03eh,0d4h,03ah,052h,0d4h,0b7h,020h,014h,022h,04ch,0d4h	; ca6e   .+.*>.:R.. ."L.
	defb 0fdh,075h,025h,0fdh,074h,026h,011h,0ffh,0c2h,0edh,052h,0c0h,0cdh,0c1h,0cah,018h	; ca7e  .u%.t&....R.....
	defb 08ah,0e5h,02ah,03eh,0d4h,011h,02dh,000h,019h,0ebh,0e1h,0e5h,0edh,052h,0fdh,05eh	; ca8e  ..*>..-......R.^
	defb 021h,0fdh,056h,022h,019h,0fdh,075h,021h,0fdh,074h,022h,030h,008h,0fdh,034h,023h	; ca9e  !.V"..u!.t"0..4#
	defb 020h,003h,0fdh,034h,024h,0e1h,011h,0ffh,0c2h,0edh,052h,0cah,019h,0cah,0afh,032h	; caae   ..4$.....R....2
	defb 052h,0d4h,0c9h,02ah,04ch,0d4h,036h,0ffh,021h,000h,001h,022h,04ch,0d4h,07eh,03ch	; cabe  R..*L.6.!.."L.~<
	defb 0c8h,022h,03eh,0d4h,011h,000h,001h,001h,02dh,000h,0edh,0b0h,0cdh,0fch,0cah,03ah	; cace  .">.....-......:
	defb 028h,001h,0b7h,028h,009h,021h,034h,0d4h,034h,02ah,025h,001h,018h,0e0h,021h,000h	; cade  (..(.!4.4*%...!.
	defb 001h,022h,03eh,0d4h,021h,02dh,001h,022h,025h,001h,022h,04ch,0d4h,0c9h,03ah,027h	; caee  .">.!-."%."L..:'
	defb 001h,0b7h,020h,015h,03ch,032h,027h,001h,011h,000h,001h,00eh,016h,0cdh,005h,000h	; cafe  .. .<2'.........
	defb 0b7h,011h,087h,0d2h,0c2h,049h,0c9h,018h,00fh,011h,000h,001h,00eh,00fh,0cdh,005h	; cb0e  .....I..........
	defb 000h,0b7h,011h,09bh,0d2h,0c2h,049h,0c9h,021h,001h,000h,022h,00eh,001h,02ah,03eh	; cb1e  ......I.!.."..*>
	defb 0d4h,011h,02dh,000h,019h,0ebh,02ah,025h,001h,0edh,052h,0e5h,00eh,01ah,0cdh,005h	; cb2e  ..-...*%..R.....
	defb 000h,0e1h,011h,000h,001h,00eh,026h,0cdh,005h,000h,0f5h,03ah,050h,0d4h,0b7h,020h	; cb3e  ......&....:P.. 
	defb 00bh,021h,029h,001h,011h,014h,001h,001h,004h,000h,0edh,0b0h,011h,000h,001h,00eh	; cb4e  .!).............
	defb 010h,0cdh,005h,000h,0f1h,0b7h,0c8h,03ah,051h,0d4h,0b7h,020h,008h,011h,000h,001h	; cb5e  .......:Q.. ....
	defb 00eh,013h,0cdh,005h,000h,011h,0a7h,0d2h,0c3h,049h,0c9h,0fdh,02ah,03eh,0d4h,0fdh	; cb6e  .........I..*>..
	defb 036h,028h,001h,03ah,0e6h,0d3h,0cdh,0a7h,0c9h,0c8h,02ah,04ch,0d4h,036h,01ah,023h	; cb7e  6(.:......*L.6.#
	defb 022h,04ch,0d4h,0fdh,075h,025h,0fdh,074h,026h,0c9h,021h,081h,000h,0cdh,069h,0ceh	; cb8e  "L..u%.t&.!...i.
	defb 020h,041h,011h,0c7h,0d2h,00eh,009h,0cdh,005h,000h,00eh,02ah,0cdh,005h,000h,0e5h	; cb9e   A.........*....
	defb 04fh,087h,081h,04fh,006h,000h,021h,029h,0d3h,009h,006h,003h,0cdh,003h,0d0h,0cdh	; cbae  O..O..!)........
	defb 07bh,0d0h,0e1h,0cdh,002h,0cfh,006h,00ah,03ah,00eh,0f3h,0b7h,020h,00bh,03ah,0b0h	; cbbe  {.......:... .:.
	defb 0f3h,0feh,01eh,030h,004h,006h,008h,023h,023h,0cdh,003h,0d0h,011h,0e5h,0d2h,0cdh	; cbce  ...0...##.......
	defb 053h,0ceh,0c8h,038h,051h,047h,03ah,00eh,0f3h,0b7h,078h,020h,018h,0cdh,042h,0cch	; cbde  S..8QG:...x ..B.
	defb 038h,044h,0cdh,075h,0cch,038h,03fh,057h,07eh,023h,0b8h,020h,039h,0cdh,06fh,0ceh	; cbee  8D.u.8?W~#. 9.o.
	defb 038h,034h,05fh,018h,01dh,057h,0cdh,075h,0cch,038h,02bh,05fh,07eh,023h,0b8h,020h	; cbfe  84_..W.u.8+_~#. 
	defb 007h,0cdh,03eh,0cch,038h,020h,018h,00ah,0d5h,00eh,02ah,0cdh,005h,000h,0e5h,0ddh	; cc0e  ..>.8 ....*.....
	defb 0e1h,0d1h,03ah,00eh,0f3h,0feh,002h,038h,003h,07bh,05ah,057h,0ddh,0e5h,0e1h,00eh	; cc1e  ..:....8.{ZW....
	defb 02bh,0cdh,005h,000h,0b7h,0c8h,011h,0d8h,0d2h,00eh,009h,0cdh,005h,000h,018h,09ch	; cc2e  +...............
	defb 0cdh,06fh,0ceh,0d8h,047h,0cdh,088h,0ceh,038h,018h,02bh,0cdh,06fh,0ceh,0d8h,0e5h	; cc3e  .o..G...8.+.o...
	defb 04fh,0c5h,048h,006h,000h,0d5h,011h,064h,000h,0cdh,0b2h,0cfh,0d1h,0e1h,026h,000h	; cc4e  O.H....d......&.
	defb 018h,00fh,0e5h,048h,006h,000h,021h,06ch,007h,079h,0feh,050h,030h,003h,021h,0d0h	; cc5e  ...H..!l.y.P0.!.
	defb 007h,009h,0e5h,0ddh,0e1h,0e1h,0c9h,07eh,023h,047h,0feh,02fh,028h,008h,0feh,02eh	; cc6e  .......~#G./(...
	defb 028h,004h,0feh,02dh,037h,0c0h,0c3h,06fh,0ceh,021h,081h,000h,0cdh,069h,0ceh,020h	; cc7e  (..-7..o.!...i. 
	defb 022h,011h,0f8h,0d2h,00eh,009h,0cdh,005h,000h,00eh,02ch,0cdh,005h,000h,0cdh,053h	; cc8e  ".........,....S
	defb 0cfh,006h,00ch,0cdh,003h,0d0h,02ah,0e0h,0d3h,022h,0ddh,0d3h,011h,016h,0d3h,0cdh	; cc9e  ......*.."......
	defb 053h,0ceh,0c8h,038h,041h,047h,011h,000h,000h,07eh,023h,0feh,03ah,020h,013h,0cdh	; ccae  S..8AG...~#.: ..
	defb 06fh,0ceh,038h,032h,05fh,07eh,023h,0feh,03ah,020h,007h,0cdh,06fh,0ceh,038h,026h	; ccbe  o.82_~#.: ..o.8&
	defb 057h,07eh,06bh,060h,01eh,000h,0feh,00dh,028h,015h,0e6h,05fh,0feh,041h,028h,020h	; ccce  W~k`....(.._.A( 
	defb 0feh,050h,020h,012h,07ch,0feh,00ch,030h,006h,0b7h,028h,00ah,0c6h,00ch,067h,00eh	; ccde  .P .|..0..(...g.
	defb 02dh,0cdh,005h,000h,0b7h,0c8h,011h,009h,0d3h,00eh,009h,0cdh,005h,000h,018h,0a6h	; ccee  -...............
	defb 07ch,0feh,00dh,030h,0f1h,0d6h,00ch,020h,0e6h,067h,018h,0e3h,021h,081h,000h,0cdh	; ccfe  |..0... .g..!...
	defb 092h,0ceh,0cdh,06fh,0ceh,038h,037h,0b7h,028h,034h,0feh,051h,030h,030h,0feh,029h	; cd0e  ...o.87.(4.Q00.)
	defb 038h,008h,047h,03ah,0f8h,0fah,0b7h,028h,025h,078h,047h,0cdh,092h,0ceh,0feh,00dh	; cd1e  8.G:...(%xG.....
	defb 020h,01ch,078h,0feh,021h,030h,009h,032h,0afh,0f3h,0ddh,021h,06fh,000h,018h,007h	; cd2e   .x.!0.2...!o...
	defb 032h,0aeh,0f3h,0ddh,021h,06ch,000h,0fdh,02ah,0c0h,0fch,0c3h,01ch,000h,011h,029h	; cd3e  2...!l..*......)
	defb 0d2h,0c3h,002h,0c4h,0cdh,068h,0f3h,0c3h,022h,040h,021h,000h,001h,001h,000h,0c2h	; cd4e  .....h.."@!.....
	defb 0cdh,068h,0f3h,0cdh,025h,040h,0cdh,06bh,0f3h,0c3h,072h,0d0h,0d5h,0ebh,0cbh,04fh	; cd5e  .h..%@.k..r....O
	defb 020h,002h,036h,000h,023h,001h,008h,000h,0cbh,057h,0cch,013h,0ceh,009h,00eh,003h	; cd6e   .6.#....W......
	defb 0cbh,05fh,0cch,013h,0ceh,009h,070h,023h,070h,023h,070h,023h,070h,0ebh,0d1h,0cbh	; cd7e  ._....p#p#p#p...
	defb 047h,028h,009h,0cdh,092h,0ceh,0cdh,0beh,0ceh,020h,004h,023h,0cdh,092h,0ceh,0cdh	; cd8e  G(....... .#....
	defb 09bh,0ceh,038h,01fh,028h,01dh,04fh,023h,07eh,02bh,0feh,03ah,079h,020h,014h,023h	; cd9e  ..8.(.O#~+.:y .#
	defb 023h,0d6h,041h,038h,008h,0e5h,021h,033h,0d4h,0beh,0e1h,038h,004h,03eh,0ffh,018h	; cdae  #.A8..!3...8.>..
	defb 001h,03ch,012h,013h,00eh,000h,006h,008h,0cdh,0d6h,0cdh,07eh,0feh,02eh,020h,006h	; cdbe  .<.........~.. .
	defb 023h,006h,003h,0cdh,0ddh,0cdh,079h,0c9h,0cdh,09bh,0ceh,038h,022h,028h,020h,0cdh	; cdce  #.....y....8"( .
	defb 09bh,0ceh,028h,021h,038h,01fh,023h,004h,005h,028h,0f4h,0feh,02ah,028h,009h,012h	; cdde  ..(!8.#..(..*(..
	defb 013h,005h,0feh,03fh,028h,005h,018h,0e7h,0cdh,00ch,0ceh,00eh,001h,018h,0e0h,07bh	; cdee  ...?(..........{
	defb 080h,05fh,0d0h,014h,0c9h,004h,005h,0c8h,03eh,020h,018h,004h,006h,00bh,03eh,03fh	; cdfe  ._......> ....>?
	defb 012h,013h,010h,0fch,0c9h,036h,020h,023h,00dh,020h,0fah,0c9h,00eh,000h,0cdh,092h	; ce0e  .....6 #. ......
	defb 0ceh,0cdh,0beh,0ceh,020h,004h,023h,0cdh,092h,0ceh,0feh,02fh,020h,020h,023h,0cdh	; ce1e  .... .#..../  #.
	defb 09bh,0ceh,028h,01ah,038h,018h,023h,0e5h,021h,04eh,0ceh,006h,010h,0beh,028h,008h	; ce2e  ..(.8.#.!N....(.
	defb 023h,0cbh,038h,030h,0f8h,0e1h,018h,0d6h,078h,0b1h,04fh,0e1h,018h,0d0h,079h,0c9h	; ce3e  #.80....x.O...y.
	defb 042h,041h,056h,050h,057h,00eh,009h,0cdh,005h,000h,011h,0d3h,0d3h,03eh,00ch,012h	; ce4e  BAVPW........>..
	defb 00eh,00ah,0cdh,005h,000h,0cdh,077h,0d0h,021h,0d5h,0d3h,0cdh,092h,0ceh,0feh,00dh	; ce5e  ......w.!.......
	defb 0c8h,0cdh,088h,0ceh,0d8h,04fh,0cdh,088h,0ceh,038h,00bh,0f5h,079h,087h,087h,081h	; ce6e  .....O...8..y...
	defb 087h,04fh,0f1h,081h,00ch,0c9h,0f6h,001h,079h,0c9h,07eh,0d6h,030h,0d8h,0feh,00ah	; ce7e  .O......y.~.0...
	defb 03fh,0d8h,023h,0c9h,07eh,023h,0cdh,0c7h,0ceh,028h,0f9h,02bh,0c9h,07eh,0feh,061h	; ce8e  ?.#.~#...(.+.~.a
	defb 038h,006h,0feh,07bh,030h,002h,0d6h,020h,0feh,03ah,0c8h,0feh,02eh,0c8h,0feh,022h	; ce9e  8..{0.. .:....."
	defb 0c8h,0feh,05bh,0c8h,0feh,05dh,0c8h,0feh,05fh,0c8h,0feh,02fh,0c8h,0feh,02bh,0c8h	; ceae  ..[..].._../..+.
	defb 0feh,03dh,0c8h,0feh,03bh,0c8h,0feh,02ch,0c8h,0feh,009h,0c8h,0feh,020h,0c9h,03ah	; cebe  .=..;..,..... .:
	defb 05ch,000h,03ch,0c0h,0d1h,011h,087h,0d1h,0c3h,002h,0c4h,021h,05dh,000h,0cdh,0f5h	; cece  \.<........!]...
	defb 0ceh,03dh,0c0h,00eh,012h,0c5h,011h,00ch,0d4h,00eh,01ah,0cdh,005h,000h,0c1h,011h	; cede  .=..............
	defb 05ch,000h,0cdh,005h,000h,0b7h,0c9h,006h,00bh,03eh,03fh,0beh,023h,03eh,001h,0c8h	; ceee  \........>?.#>..
	defb 010h,0f7h,03dh,0c9h,0d5h,011h,064h,000h,04dh,044h,0cdh,0c8h,0cfh,05dh,051h,0c1h	; cefe  ..=...d.MD...]Q.
	defb 03ah,00eh,0f3h,0feh,001h,030h,022h,0d5h,050h,059h,0c1h,0cdh,086h,0cfh,0cdh,04ah	; cf0e  :....0".PY.....J
	defb 0cfh,0e5h,011h,0d7h,0d3h,021h,0d8h,0d3h,001h,008h,000h,0edh,0b0h,03eh,02dh,032h	; cf1e  .....!.......>-2
	defb 0dch,0d3h,03eh,00dh,032h,0dfh,0d3h,0e1h,0c9h,028h,003h,078h,041h,04fh,0cdh,086h	; cf2e  ..>.2....(.xAO..
	defb 0cfh,02ah,0deh,0d3h,022h,0ddh,0d3h,03eh,00dh,032h,0dfh,0d3h,03eh,00ah,032h,0d4h	; cf3e  .*.."..>.2..>.2.
	defb 0d3h,03eh,02dh,018h,029h,07ch,0feh,00ch,03eh,061h,038h,002h,03eh,070h,032h,0e0h	; cf4e  .>-.)|..>a8.>p2.
	defb 0d3h,07ch,0feh,00dh,030h,005h,0b7h,020h,004h,0c6h,018h,0d6h,00ch,04dh,047h,0cdh	; cf5e  .|..0.. .....MG.
	defb 086h,0cfh,03eh,02eh,032h,0ddh,0d3h,03eh,009h,032h,0d4h,0d3h,03eh,03ah,032h,0d7h	; cf6e  ..>.2..>.2..>:2.
	defb 0d3h,032h,0dah,0d3h,021h,0d5h,0d3h,0c9h,021h,0d5h,0d3h,078h,0cdh,0a3h,0cfh,079h	; cf7e  .2..!...!..x...y
	defb 0cdh,0a3h,0cfh,07ah,0cdh,0a3h,0cfh,07bh,0cdh,0a3h,0cfh,03eh,030h,021h,0d5h,0d3h	; cf8e  ...z...{...>0!..
	defb 0beh,0c0h,036h,020h,0c9h,006h,02fh,004h,0d6h,00ah,030h,0fbh,0c6h,03ah,070h,023h	; cf9e  ..6 ../...0..:p#
	defb 077h,023h,023h,0c9h,021h,000h,000h,078h,006h,011h,018h,007h,030h,001h,019h,0cbh	; cfae  w##.!..x....0...
	defb 01ch,0cbh,01dh,01fh,0cbh,019h,010h,0f4h,047h,0c9h,021h,000h,000h,078h,006h,010h	; cfbe  ........G.!..x..
	defb 0cbh,011h,017h,0cbh,015h,0cbh,014h,038h,00dh,0edh,052h,030h,001h,019h,03fh,0cbh	; cfce  .......8..R0..?.
	defb 011h,017h,010h,0efh,047h,0c9h,0b7h,0edh,052h,018h,0f4h,00eh,009h,0cdh,005h,000h	; cfde  ....G...R.......
	defb 00eh,008h,0cdh,005h,000h,0c3h,072h,0d0h,021h,00dh,0d4h,006h,008h,0cdh,003h,0d0h	; cfee  ......r.!.......
	defb 0cdh,07bh	; cffe
