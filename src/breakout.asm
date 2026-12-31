; ==========================================================================
; Break Out - ROM de 16 KB
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; Etiquetas que no caen en ninguna posicion emitida del listado
; (destinos fuera del binario o dentro de una instruccion).
; ----------------------------------------------------------------------
L_AF0D:	equ 0x0af0d
cuanto_espera_en_la_demo:	equ 0x0afbb
L_B5CF:	equ 0x0b5cf
L_B7BE:	equ 0x0b7be

; ----------------------------------------------------------------------
; DATOS cabecera: "AB", sin INIT ni nada mas que la direccion del programa en
;   BASIC, 0x8012
;   0x8000..0x8010  (16 bytes)
DATA_cabecera:
	defb 041h,042h,000h,000h,000h,000h,000h,000h,012h,080h,000h,000h,000h,000h,000h,000h	; 8000  AB..............

; ----------------------------------------------------------------------
; DATOS donde_la_firma: 0xAE20: donde esta la marca "ASCII-MSX". No lo lee
;   nadie
;   0x8010..0x8012  (2 bytes)
DATA_donde_la_firma:
	defb 020h,0aeh	; 8010

; ----------------------------------------------------------------------
; DATOS cero_del_basic: El cero que el BASIC exige delante del programa
;   0x8012..0x8013  (1 bytes)
DATA_cero_del_basic:
	defb 000h	; 8012

; ===== EL PROGRAMA EN BASIC: 114 lineas. En texto, src/breakout.bas =====
; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0
;
; LAS VARIABLES
;   A    para todo un poco; lo que devuelven las USR
;   A$   lo que se ha escrito
;   AD   donde se apunta la siguiente tabla de la pantalla
;   B$   una tecla
;   BA   pelotas que quedan
;   DA   los ladrillos del cuadro que se edita
;   F    el boton que saca: 0 espacio, 1 y 2 joysticks
;   F0   con que se juega: 0 teclado, 1 y 2 joysticks, 3 y 4 paddles
;   F1   cuenta para no ir deprisa, y para no esperar siempre
;   F2   si ya se ha preguntado con que se juega
;   F9   si el paddle ya ha estado a la izquierda
;   FP   si se ha dado la contrasena
;   H    el record que venia en la cinta
;   HI   el record
;   I    contador
;   J    contador
;   K    una fila de ladrillos
;   L    la velocidad; tambien, cuantas casillas borrar
;   N    cuantos ladrillos tiene el cuadro
;   P1$  la tercera voz de la musica del final
;   PA   el cuadro, empezando en cero
;   PD   donde estan los ladrillos del cuadro
;   SC   los puntos
;   X    columna
;   XP   columna de la raqueta con el paddle
;   Y    fila

programa:

; ===== EL ARRANQUE Y LA PORTADA =====
; Reserva la memoria del codigo maquina, y si algo falla (una cinta), a la linea 1130
l10:
	defw l10_fin,10		;8013   10
	defb 092h,020h,00fh,0c8h,02ch,00ch,0ffh,0efh,03ah	;8017   CLEAR 200,&HEFFF:
	defb 095h,020h,0a6h,020h,089h,020h,00eh,06ah,004h	;8020   ON ERROR GOTO 1130
	defb 000h	;8029
l10_fin:
; Copia los diez primeros cuadros de la ROM a la memoria, a E770: son los que se pueden cambiar con el editor
l20:
	defw l20_fin,20		;802a   20
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,08bh,03ah	;802e   FOR I=0 TO 139:
	defb 098h,020h,00ch,070h,0e7h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0b9h,0f1h,050h,041h,0f3h,00fh,00eh,0f1h,049h,029h,03ah	;8039   POKE &HE770+I,PEEK(&HB900+PA*14+I):
	defb 083h	;8051   NEXT
	defb 000h	;8052
l20_fin:
; Pantalla de textos, sprites dobles. Aun no se ha preguntado con que se juega
l30:
	defw l30_fin,30		;8053   30
	defb 046h,032h,0efh,011h,03ah	;8057   F2=0:
	defb 0c5h,020h,012h,02ch,011h,02ch,011h,02ch,013h,03ah	;805c   SCREEN 1,0,0,2:
	defb 0a0h,020h,00fh,01eh,03ah	;8066   WIDTH 30:
	defb 050h,041h,0efh,011h	;806b   PA=0
	defb 000h	;806f
l30_fin:
; Blanco sobre azul
l40:
	defw l40_fin,40		;8070   40
	defb 0bdh,020h,00fh,00fh,02ch,015h,02ch,015h,03ah	;8074   COLOR 15,4,4:
	defb 0cch,020h,0ebh,03ah	;807d   KEY OFF:
	defb 09fh	;8081   CLS
	defb 000h	;8082
l40_fin:
; Los dos sprites: la pelota y la flecha
l50:
	defw l50_fin,50		;8083   50
	defb 0c7h,024h,028h,011h,029h,0efh,0ffh,096h,028h,00ch,060h,000h,029h,0f1h,0ffh,096h,028h,00ch,0f0h,000h,029h,0f1h,0ffh,096h	;8087   SPRITE$(0)=CHR$(&H60)+CHR$(&HF0)+CHR$(&HF0)+CHR$(&H60)+STRING$(4,0):
	defb 028h,00ch,0f0h,000h,029h,0f1h,0ffh,096h,028h,00ch,060h,000h,029h,0f1h,0e3h,028h,015h,02ch,011h,029h,03ah	;809f
	defb 0c7h,024h,028h,012h,029h,0efh,0ffh,096h,028h,012h,029h,0f1h,0ffh,096h,028h,014h,029h,0f1h,0ffh,096h,028h,018h,029h,0f1h	;80b4   SPRITE$(1)=CHR$(1)+CHR$(3)+CHR$(7)+CHR$(15)+CHR$(31)+STRING$(3,3)
	defb 0ffh,096h,028h,00fh,00fh,029h,0f1h,0ffh,096h,028h,00fh,01fh,029h,0f1h,0e3h,028h,014h,02ch,014h,029h	;80cc
	defb 000h	;80e0
l50_fin:
; La portada, renglon a renglon: producido por Mazda, disenado por Oshima y programado por Senmaru
l60:
	defw l60_fin,60		;80e1   60
	defb 0d8h,020h,019h,02ch,016h,03ah	;80e5   LOCATE 8,5:
	defb 091h,022h,04dh,053h,058h,020h,020h,042h,052h,045h,041h,04bh,020h,04fh,055h,054h,022h,03ah	;80eb   PRINT"MSX  BREAK OUT":
	defb 08dh,020h,00dh,0f9h,099h,03ah	;80fd   GOSUB 1120:
	defb 0d8h,020h,013h,02ch,019h,03ah	;8103   LOCATE 2,8:
	defb 091h,022h,043h,06fh,070h,079h,072h,069h,067h,068h,074h,020h,031h,039h,038h,033h,020h,041h,053h,043h,049h,049h,020h,043h	;8109   PRINT"Copyright 1983 ASCII Corp.":
	defb 06fh,072h,070h,02eh,022h,03ah	;8121
	defb 08dh,020h,00dh,0f9h,099h,03ah	;8127   GOSUB 1120:
	defb 0d8h,020h,017h,02ch,00fh,00dh,03ah	;812d   LOCATE 6,13:
	defb 091h,022h,050h,072h,06fh,064h,075h,063h,065h,064h,020h,020h,020h,062h,079h,020h,04dh,061h,07ah,064h,061h,022h,03ah	;8134   PRINT"Produced   by Mazda":
	defb 08dh,020h,00dh,0f9h,099h,03ah	;814b   GOSUB 1120:
	defb 0d8h,020h,017h,02ch,00fh,00fh,03ah	;8151   LOCATE 6,15:
	defb 091h,022h,044h,065h,073h,069h,067h,06eh,065h,064h,020h,020h,020h,062h,079h,020h,04fh,073h,068h,069h,06dh,061h,022h,03ah	;8158   PRINT"Designed   by Oshima":
	defb 08dh,020h,00dh,0f9h,099h,03ah	;8170   GOSUB 1120:
	defb 0d8h,020h,013h,02ch,00fh,011h,03ah	;8176   LOCATE 2,17:
	defb 091h,022h,061h,06eh,064h,020h,050h,072h,06fh,067h,072h,061h,06dh,06dh,065h,064h,020h,062h,079h,020h,053h,065h,06eh,06dh	;817d   PRINT"and Programmed by Senmaru"
	defb 061h,072h,075h,022h	;8195
	defb 000h	;8199
l60_fin:
; Una espera
l70:
	defw l70_fin,70		;819a   70
	defb 08dh,020h,00dh,0f9h,099h	;819e   GOSUB 1120
	defb 000h	;81a3
l70_fin:
; Mandos 3: en la demostracion no juega nadie
l80:
	defw l80_fin,80		;81a4   80
	defb 098h,020h,00ch,000h,0e8h,02ch,014h,03ah	;81a8   POKE &HE800,3:
	defb 04ch,0efh,014h	;81b0   L=3
	defb 000h	;81b3
l80_fin:
; La velocidad: la espera entre vueltas y cada cuanto se tuerce un rebote
l90:
	defw l90_fin,90		;81b4   90
	defb 098h,020h,00ch,022h,0e8h,02ch,00fh,074h,0f1h,04ch,0f3h,00fh,00ch,03ah	;81b8   POKE &HE822,116+L*12:
	defb 04ch,0efh,00fh,015h,0f1h,04ch,0f3h,00fh,012h,03ah	;81c6   L=21+L*18:
	defb 098h,020h,00ch,020h,0e8h,02ch,04ch,0f2h,028h,04ch,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;81d0   POKE &HE820,L-(L\256)*256:
	defb 098h,020h,00ch,021h,0e8h,02ch,04ch,0fch,01ch,000h,001h	;81e4   POKE &HE821,L\256
	defb 000h	;81ef
l90_fin:
; Donde tiene el BASIC las tablas de la pantalla, para el codigo maquina
l100:
	defw l100_fin,100		;81f0   100
	defb 041h,044h,0efh,00ch,008h,0e8h,03ah	;81f4   AD=&HE808:
	defb 049h,0efh,016h,03ah	;81fb   I=5:
	defb 08dh,020h,00dh,002h,095h,03ah	;81ff   GOSUB 970:
	defb 049h,0efh,018h,03ah	;8205   I=7:
	defb 08dh,020h,00dh,002h,095h,03ah	;8209   GOSUB 970:
	defb 049h,0efh,017h,03ah	;820f   I=6:
	defb 08dh,020h,00dh,002h,095h,03ah	;8213   GOSUB 970:
	defb 049h,0efh,019h,03ah	;8219   I=8:
	defb 08dh,020h,00dh,002h,095h	;821d   GOSUB 970
	defb 000h	;8222
l100_fin:
; Carga las letras y los colores
l110:
	defw l110_fin,110		;8223   110
	defb 097h,0ddh,011h,0efh,00ch,000h,0b0h,03ah	;8227   DEFUSR0=&HB000:
	defb 041h,0efh,0ddh,011h,028h,011h,029h	;822f   A=USR0(0)
	defb 000h	;8236
l110_fin:
; Las demas rutinas en codigo maquina
l120:
	defw l120_fin,120		;8237   120
	defb 097h,0ddh,012h,0efh,00ch,09ch,0b5h,03ah	;823b   DEFUSR1=&HB59C:
	defb 097h,0ddh,013h,0efh,00ch,08ch,0b8h,03ah	;8243   DEFUSR2=&HB88C:
	defb 097h,0ddh,014h,0efh,00ch,078h,0b8h,03ah	;824b   DEFUSR3=&HB878:
	defb 097h,0ddh,015h,0efh,00ch,0afh,0b6h,03ah	;8253   DEFUSR4=&HB6AF:
	defb 097h,0ddh,016h,0efh,00ch,0a3h,0b6h,03ah	;825b   DEFUSR5=&HB6A3:
	defb 097h,0ddh,017h,0efh,00ch,0b7h,0b6h,03ah	;8263   DEFUSR6=&HB6B7:
	defb 097h,0ddh,018h,0efh,00ch,09bh,0b6h,03ah	;826b   DEFUSR7=&HB69B:
	defb 097h,0ddh,019h,0efh,00ch,05ah,0b8h,03ah	;8273   DEFUSR8=&HB85A:
	defb 097h,0ddh,01ah,0efh,00ch,06eh,0afh	;827b   DEFUSR9=&HAF6E
	defb 000h	;8282
l120_fin:

; ===== LA DEMOSTRACION =====
; El record
l130:
	defw l130_fin,130		;8283   130
	defb 098h,020h,00ch,006h,0e8h,02ch,048h,049h,0f2h,0ffh,085h,028h,048h,049h,0f4h,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;8287   POKE &HE806,HI-INT(HI/256)*256:
	defb 098h,020h,00ch,007h,0e8h,02ch,048h,049h,0f4h,01ch,000h,001h,03ah	;829f   POKE &HE807,HI/256:
	defb 041h,0efh,0ddh,015h,028h,011h,029h	;82ac   A=USR4(0)
	defb 000h	;82b3
l130_fin:
; El primer cuadro, los puntos a cero y las pelotas que quedan
l140:
	defw l140_fin,140		;82b4   140
	defb 050h,041h,0efh,011h,03ah	;82b8   PA=0:
	defb 058h,0efh,014h,03ah	;82bd   X=3:
	defb 04ch,0efh,00fh,00eh,03ah	;82c1   L=14:
	defb 082h,020h,059h,0efh,012h,020h,0d9h,020h,00fh,00dh,03ah	;82c6   FOR Y=1 TO 13:
	defb 08dh,020h,00dh,039h,095h,03ah	;82d1   GOSUB 980:
	defb 083h,03ah	;82d7   NEXT:
	defb 098h,020h,00ch,012h,0e8h,02ch,019h,03ah	;82d9   POKE &HE812,8:
	defb 098h,020h,00ch,006h,0e8h,02ch,011h,03ah	;82e1   POKE &HE806,0:
	defb 098h,020h,00ch,007h,0e8h,02ch,011h,03ah	;82e9   POKE &HE807,0:
	defb 041h,0efh,0ddh,018h,028h,011h,029h,03ah	;82f1   A=USR7(0):
	defb 042h,041h,0efh,015h,03ah	;82f9   BA=4:
	defb 098h,020h,00ch,015h,0e8h,02ch,00fh,00fh,03ah	;82fe   POKE &HE815,15:
	defb 098h,020h,00ch,017h,0e8h,02ch,00fh,00ah,03ah	;8307   POKE &HE817,10:
	defb 082h,020h,049h,0efh,00fh,013h,020h,0d9h,020h,00fh,019h,020h,0dch,020h,013h,03ah	;8310   FOR I=19 TO 25 STEP 2:
	defb 098h,020h,00ch,016h,0e8h,02ch,049h,03ah	;8320   POKE &HE816,I:
	defb 041h,0efh,0ddh,017h,028h,011h,029h,03ah	;8328   A=USR6(0):
	defb 083h	;8330   NEXT
	defb 000h	;8331
l140_fin:
; El numero del cuadro, y lo dibuja
l150:
	defw l150_fin,150		;8332   150
	defb 098h,020h,00ch,017h,0e8h,02ch,050h,041h,0f1h,012h,03ah	;8336   POKE &HE817,PA+1:
	defb 050h,044h,0efh,050h,041h,0f3h,00fh,00eh,0f1h,00ch,070h,000h,03ah	;8341   PD=PA*14+&H70:
	defb 098h,020h,00ch,01ah,0e8h,02ch,050h,044h,0f2h,028h,050h,044h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;834e   POKE &HE81A,PD-(PD\256)*256:
	defb 098h,020h,00ch,01bh,0e8h,02ch,050h,044h,0fch,01ch,000h,001h,0f1h,00ch,0e7h,000h,03ah	;8364   POKE &HE81B,PD\256+&HE7:
	defb 041h,0efh,0ddh,016h,028h,011h,029h,0f1h,0ddh,012h,028h,011h,029h	;8375   A=USR5(0)+USR1(0)
	defb 000h	;8382
l150_fin:
; Siembra el azar y pone los letreros
l160:
	defw l160_fin,160		;8383   160
	defb 098h,020h,00ch,018h,0e8h,02ch,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,03ah	;8387   POKE &HE818,RND(1)*256:
	defb 098h,020h,00ch,019h,0e8h,02ch,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,03ah	;8397   POKE &HE819,RND(1)*256:
	defb 0d8h,020h,015h,02ch,00fh,00fh,03ah	;83a7   LOCATE 4,15:
	defb 091h,022h,042h,052h,045h,041h,04bh,020h,04fh,055h,054h,022h,03bh,03ah	;83ae   PRINT"BREAK OUT";:
	defb 0d8h,013h,02ch,00fh,011h,03ah	;83bc   LOCATE2,17:
	defb 091h,022h,028h,043h,029h,020h,031h,039h,038h,033h,020h,041h,053h,043h,049h,049h,022h,03bh,03ah	;83c2   PRINT"(C) 1983 ASCII";:
	defb 0d8h,020h,015h,02ch,00fh,013h,03ah	;83d5   LOCATE 4,19:
	defb 091h,022h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,022h,03bh,03ah	;83dc   PRINT"PUSH SPACE";:
	defb 08bh,020h,046h,032h,0efh,012h,0f6h,046h,030h,0efh,011h,020h,0dah	;83eb   IF F2=1ANDF0=0 THEN
	defb 020h,0d8h,020h,016h,02ch,00fh,015h,03ah	;83f8    LOCATE 5,21:
	defb 091h,022h,04fh,052h,020h,042h,055h,054h,054h,04fh,04eh,022h,03bh	;8400   PRINT"OR BUTTON";
	defb 000h	;840d
l160_fin:
; Quita una pelota de las que quedan
l170:
	defw l170_fin,170		;840e   170
	defb 098h,020h,00ch,015h,0e8h,02ch,00fh,00fh,03ah	;8412   POKE &HE815,15:
	defb 098h,020h,00ch,016h,0e8h,02ch,042h,041h,0f3h,013h,0f1h,00fh,011h,03ah	;841b   POKE &HE816,BA*2+17:
	defb 098h,020h,00ch,017h,0e8h,02ch,00fh,00bh,03ah	;8429   POKE &HE817,11:
	defb 041h,0efh,0ddh,017h,028h,011h,029h,03ah	;8432   A=USR6(0):
	defb 08bh,020h,0ffh,097h,028h,00ch,012h,0e8h,029h,0eeh,00fh,00eh,020h,0dah	;843a   IF PEEK(&HE812)>14 THEN
	defb 020h,098h,020h,00ch,012h,0e8h,02ch,00fh,00eh	;8448    POKE &HE812,14
	defb 000h	;8451
l170_fin:
; La pelota, abajo hacia un lado al azar, y a jugar solo hasta que pase algo
l180:
	defw l180_fin,180		;8452   180
	defb 098h,020h,00ch,001h,0e8h,02ch,015h,03ah	;8456   POKE &HE801,4:
	defb 098h,020h,00ch,01dh,0e8h,02ch,012h,03ah	;845e   POKE &HE81D,1:
	defb 098h,020h,00ch,010h,0e8h,02ch,019h,03ah	;8466   POKE &HE810,8:
	defb 098h,020h,00ch,011h,0e8h,02ch,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00eh,0f1h,014h,029h,0f3h,019h,03ah	;846e   POKE &HE811,INT(RND(1)*14+3)*8:
	defb 098h,020h,00ch,002h,0e8h,02ch,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,0f3h,013h,0f1h,012h,03ah	;8485   POKE &HE802,INT(RND(1)*2)*2+1:
	defb 098h,020h,00ch,014h,0e8h,02ch,014h,03ah	;849b   POKE &HE814,3:
	defb 098h,020h,00ch,003h,0e8h,02ch,00fh,00ch,03ah	;84a3   POKE &HE803,12:
	defb 098h,020h,00ch,004h,0e8h,02ch,012h,03ah	;84ac   POKE &HE804,1:
	defb 098h,020h,00ch,005h,0e8h,02ch,012h,03ah	;84b4   POKE &HE805,1:
	defb 041h,0efh,0ddh,019h,028h,011h,029h,0f1h,0ddh,01ah,028h,011h,029h,03ah	;84bc   A=USR8(0)+USR9(0):
	defb 041h,0efh,0ffh,088h,028h,0f2h,0cbh,029h	;84ca   A=RND(-TIME)
	defb 000h	;84d2
l180_fin:
; Se ha perdido la pelota: otra, o se acabo
l190:
	defw l190_fin,190		;84d3   190
	defb 049h,0efh,0ffh,097h,028h,00ch,001h,0e8h,029h,03ah	;84d7   I=PEEK(&HE801):
	defb 08bh,020h,049h,0efh,011h,020h,0dah	;84e1   IF I=0 THEN
	defb 020h,042h,041h,0efh,042h,041h,0f2h,012h,03ah	;84e8    BA=BA-1:
	defb 08bh,020h,042h,041h,020h,0dah	;84f1   IF BA THEN
	defb 020h,00eh,0aah,000h,020h	;84f7    170 
	defb 03ah,0a1h,020h,00eh,08ch,000h	;84fc   ELSE 140
	defb 000h	;8502
l190_fin:
; Se ha limpiado el cuadro: el siguiente, hasta el 10
l200:
	defw l200_fin,200		;8503   200
	defb 08bh,020h,049h,0efh,00fh,0ffh,020h,0dah	;8507   IF I=255 THEN
	defb 020h,050h,041h,0efh,050h,041h,0f1h,012h,03ah	;850f    PA=PA+1:
	defb 08bh,020h,050h,041h,0efh,00fh,00ah,020h,0dah	;8518   IF PA=10 THEN
	defb 020h,00eh,08ch,000h,020h	;8521    140 
	defb 03ah,0a1h,020h,00eh,096h,000h	;8526   ELSE 150
	defb 000h	;852c
l200_fin:

; ===== LAS PREGUNTAS =====
; Alguien ha pulsado. Se queda con que mando ha sido
l210:
	defw l210_fin,210		;852d   210
	defb 046h,0efh,049h,0f2h,012h,03ah	;8531   F=I-1:
	defb 050h,041h,0efh,011h,03ah	;8537   PA=0:
	defb 08bh,020h,046h,030h,0efh,011h,020h,0dah	;853c   IF F0=0 THEN
	defb 020h,098h,020h,00ch,000h,0e8h,02ch,046h	;8544    POKE &HE800,F
	defb 000h	;854c
l210_fin:
; Borra el campo. Si ya se pregunto con que se juega, no lo repite
l220:
	defw l220_fin,220		;854d   220
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d1h,029h,03ah	;8551   PUTSPRITE 0,(0,209):
	defb 058h,0efh,014h,03ah	;855d   X=3:
	defb 04ch,0efh,00fh,00eh,03ah	;8561   L=14:
	defb 082h,020h,059h,0efh,012h,020h,0d9h,020h,00fh,015h,03ah	;8566   FOR Y=1 TO 21:
	defb 08dh,020h,00dh,039h,095h,03ah	;8571   GOSUB 980:
	defb 083h,03ah	;8577   NEXT:
	defb 08bh,020h,046h,032h,020h,0dah	;8579   IF F2 THEN
	defb 020h,00eh,04ah,001h	;857f    330
	defb 000h	;8583
l220_fin:
; Teclado, dos joysticks o dos paddles
l230:
	defw l230_fin,230		;8584   230
	defb 046h,032h,0efh,012h,03ah	;8588   F2=1:
	defb 0d8h,020h,015h,02ch,017h,03ah	;858d   LOCATE 4,6:
	defb 091h,022h,04bh,045h,059h,042h,04fh,041h,052h,044h,022h,03bh,03ah	;8593   PRINT"KEYBOARD";:
	defb 0d8h,020h,015h,02ch,019h,03ah	;85a0   LOCATE 4,8:
	defb 091h,022h,04ah,04fh,059h,02dh,053h,054h,049h,043h,04bh,02dh,031h,022h,03bh,03ah	;85a6   PRINT"JOY-STICK-1";:
	defb 0d8h,020h,015h,02ch,00fh,00ah,03ah	;85b6   LOCATE 4,10:
	defb 091h,022h,04ah,04fh,059h,02dh,053h,054h,049h,043h,04bh,02dh,032h,022h,03bh,03ah	;85bd   PRINT"JOY-STICK-2";:
	defb 0d8h,020h,015h,02ch,00fh,00ch,03ah	;85cd   LOCATE 4,12:
	defb 091h,022h,050h,041h,044h,044h,04ch,045h,02dh,031h,022h,03bh,03ah	;85d4   PRINT"PADDLE-1";:
	defb 0d8h,020h,015h,02ch,00fh,00eh,03ah	;85e1   LOCATE 4,14:
	defb 091h,022h,050h,041h,044h,044h,04ch,045h,02dh,032h,022h,03bh,03ah	;85e8   PRINT"PADDLE-2";:
	defb 059h,0efh,011h	;85f5   Y=0
	defb 000h	;85f8
l230_fin:
; Espera a que suelte el espacio
l240:
	defw l240_fin,240		;85f9   240
	defb 046h,031h,0efh,011h,03ah	;85fd   F1=0:
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;8602   IF STRIG(0) THEN
	defb 020h,00eh,0f0h,000h	;860b    240
	defb 000h	;860f
l240_fin:
; La flecha sube y baja con los cursores
l250:
	defw l250_fin,250		;8610   250
	defb 0b3h,0c7h,020h,012h,02ch,028h,00fh,024h,02ch,00fh,038h,0f1h,059h,0f3h,00fh,010h,029h,02ch,00fh,00fh,03ah	;8614   PUTSPRITE 1,(36,56+Y*16),15:
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0dah	;8629   IF STICK(0) THEN
	defb 020h,046h,031h,0efh,046h,031h,0f1h,012h,03ah	;8632    F1=F1+1:
	defb 08bh,020h,046h,031h,0efh,014h,020h,0dah	;863b   IF F1=3 THEN
	defb 020h,046h,031h,0efh,011h,03ah	;8643    F1=0:
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,0efh,012h,0f6h,059h,0eeh,011h,020h,0dah	;8649   IF STICK(0)=1ANDY>0 THEN
	defb 020h,059h,0efh,059h,0f2h,012h,020h	;8658    Y=Y-1 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a2h,028h,011h,029h,0efh,016h,0f6h,059h,0f0h,015h,020h,0dah	;865f   ELSE IF STICK(0)=5ANDY<4 THEN
	defb 020h,059h,0efh,059h,0f1h,012h	;8671    Y=Y+1
	defb 000h	;8677
l250_fin:
; hasta el espacio
l260:
	defw l260_fin,260		;8678   260
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,0efh,011h,020h,0dah	;867c   IF STRIG(0)=0 THEN
	defb 020h,00dh,00fh,086h	;8687    250
	defb 000h	;868b
l260_fin:
; La velocidad, del 1 (rapido) al 5 (lento)
l270:
	defw l270_fin,270		;868c   270
	defb 046h,030h,0efh,059h,03ah	;8690   F0=Y:
	defb 058h,0efh,014h,03ah	;8695   X=3:
	defb 04ch,0efh,00fh,00eh,03ah	;8699   L=14:
	defb 082h,020h,059h,0efh,017h,020h,0d9h,020h,00fh,00eh,020h,0dch,013h,03ah	;869e   FOR Y=6 TO 14 STEP2:
	defb 08dh,020h,00dh,039h,095h,03ah	;86ac   GOSUB 980:
	defb 083h,03ah	;86b2   NEXT:
	defb 0d8h,020h,016h,02ch,00fh,00ah,03ah	;86b4   LOCATE 5,10:
	defb 091h,022h,053h,050h,045h,045h,044h,03fh,022h,03bh,03ah	;86bb   PRINT"SPEED?";:
	defb 0d8h,020h,013h,02ch,00fh,00ch,03ah	;86c6   LOCATE 2,12:
	defb 091h,022h,046h,041h,053h,054h,03ch,02dh,020h,020h,02dh,03eh,053h,04ch,04fh,057h,022h,03bh,03ah	;86cd   PRINT"FAST<-  ->SLOW";:
	defb 0d8h,020h,014h,02ch,00fh,00dh,03ah	;86e0   LOCATE 3,13:
	defb 091h,022h,028h,031h,020h,032h,020h,033h,020h,034h,020h,035h,029h,022h,03bh,03ah	;86e7   PRINT"(1 2 3 4 5)";:
	defb 04ch,0efh,012h,03ah	;86f7   L=1:
	defb 046h,031h,0efh,011h	;86fb   F1=0
	defb 000h	;86ff
l270_fin:
; Espera a que suelte el espacio
l280:
	defw l280_fin,280		;8700   280
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;8704   IF STRIG(0) THEN
	defb 020h,00dh,0ffh,086h	;870d    280
	defb 000h	;8711
l280_fin:
; La flecha, a los lados
l290:
	defw l290_fin,290		;8712   290
	defb 0b3h,0c7h,020h,012h,02ch,028h,04ch,0f3h,00fh,010h,0f1h,00fh,014h,02ch,00fh,070h,029h,02ch,00fh,00fh,03ah	;8716   PUTSPRITE 1,(L*16+20,112),15:
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,020h,0dah	;872b   IF STICK(0) THEN
	defb 020h,046h,031h,0efh,046h,031h,0f1h,012h,03ah	;8734    F1=F1+1:
	defb 08bh,020h,046h,031h,0efh,014h,020h,0dah	;873d   IF F1=3 THEN
	defb 020h,046h,031h,0efh,011h,03ah	;8745    F1=0:
	defb 08bh,020h,0ffh,0a2h,028h,011h,029h,0efh,014h,0f6h,04ch,0f0h,016h,020h,0dah	;874b   IF STICK(0)=3ANDL<5 THEN
	defb 020h,04ch,0efh,04ch,0f1h,012h,020h	;875a    L=L+1 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a2h,028h,011h,029h,0efh,018h,0f6h,04ch,0eeh,012h,020h,0dah	;8761   ELSE IF STICK(0)=7ANDL>1 THEN
	defb 020h,04ch,0efh,04ch,0f2h,012h	;8773    L=L-1
	defb 000h	;8779
l290_fin:
; hasta el espacio
l300:
	defw l300_fin,300		;877a   300
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,0efh,011h,020h,0dah	;877e   IF STRIG(0)=0 THEN
	defb 020h,00dh,011h,087h	;8789    290
	defb 000h	;878d
l300_fin:
; La espera entre vueltas, y cada cuanto se tuerce un rebote
l310:
	defw l310_fin,310		;878e   310
	defb 098h,020h,00ch,022h,0e8h,02ch,00fh,074h,0f1h,04ch,0f3h,00fh,00ch,03ah	;8792   POKE &HE822,116+L*12:
	defb 04ch,0efh,00fh,015h,0f1h,04ch,0f3h,00fh,012h,03ah	;87a0   L=21+L*18:
	defb 098h,020h,00ch,020h,0e8h,02ch,04ch,0fbh,01ch,000h,001h,03ah	;87aa   POKE &HE820,LMOD256:
	defb 098h,020h,00ch,021h,0e8h,02ch,04ch,0fch,01ch,000h,001h,03ah	;87b6   POKE &HE821,L\256:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d1h,029h,03ah	;87c2   PUTSPRITE 1,(0,209):
	defb 098h,020h,00ch,000h,0e8h,02ch,046h,030h,03ah	;87ce   POKE &HE800,F0:
	defb 08bh,020h,046h,030h,0eeh,013h,020h,0dah	;87d7   IF F0>2 THEN
	defb 020h,046h,0efh,011h,020h	;87df    F=0 
	defb 03ah,0a1h,020h,046h,0efh,046h,030h,03ah	;87e4   ELSE F=F0:
	defb 046h,030h,0efh,011h	;87ec   F0=0
	defb 000h	;87f0
l310_fin:
; Borra las preguntas
l320:
	defw l320_fin,320		;87f1   320
	defb 04ch,0efh,00fh,00eh,03ah	;87f5   L=14:
	defb 058h,0efh,014h,03ah	;87fa   X=3:
	defb 082h,020h,059h,0efh,00fh,00ah,020h,0d9h,020h,00fh,00dh,03ah	;87fe   FOR Y=10 TO 13:
	defb 08dh,00dh,039h,095h,03ah	;880a   GOSUB980:
	defb 083h	;880f   NEXT
	defb 000h	;8810
l320_fin:

; ===== LA PARTIDA =====
; El ancho de la raqueta, los puntos a cero y las pelotas que quedan
l330:
	defw l330_fin,330		;8811   330
	defb 098h,020h,00ch,012h,0e8h,02ch,019h,03ah	;8815   POKE &HE812,8:
	defb 098h,020h,00ch,006h,0e8h,02ch,011h,03ah	;881d   POKE &HE806,0:
	defb 098h,020h,00ch,007h,0e8h,02ch,011h,03ah	;8825   POKE &HE807,0:
	defb 041h,0efh,0ddh,018h,028h,011h,029h,03ah	;882d   A=USR7(0):
	defb 042h,041h,0efh,015h,03ah	;8835   BA=4:
	defb 098h,020h,00ch,015h,0e8h,02ch,00fh,00fh,03ah	;883a   POKE &HE815,15:
	defb 098h,020h,00ch,017h,0e8h,02ch,00fh,00ah,03ah	;8843   POKE &HE817,10:
	defb 082h,020h,049h,0efh,00fh,013h,020h,0d9h,020h,00fh,019h,020h,0dch,020h,013h,03ah	;884c   FOR I=19 TO 25 STEP 2:
	defb 098h,020h,00ch,016h,0e8h,02ch,049h,03ah	;885c   POKE &HE816,I:
	defb 041h,0efh,0ddh,017h,028h,011h,029h,03ah	;8864   A=USR6(0):
	defb 083h	;886c   NEXT
	defb 000h	;886d
l330_fin:
; Donde estan los ladrillos del cuadro: los diez primeros, en la memoria; los demas, en la ROM
l340:
	defw l340_fin,340		;886e   340
	defb 098h,020h,00ch,017h,0e8h,02ch,050h,041h,0f1h,012h,03ah	;8872   POKE &HE817,PA+1:
	defb 08bh,020h,050h,041h,0eeh,01ah,020h,0dah	;887d   IF PA>9 THEN
	defb 020h,050h,044h,0efh,050h,041h,0f3h,00fh,00eh,03ah	;8885    PD=PA*14:
	defb 098h,020h,00ch,01ah,0e8h,02ch,050h,044h,0f2h,028h,050h,044h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;888f   POKE &HE81A,PD-(PD\256)*256:
	defb 098h,020h,00ch,01bh,0e8h,02ch,050h,044h,0fch,01ch,000h,001h,0f1h,00ch,0b9h,000h,020h	;88a5   POKE &HE81B,PD\256+&HB9 
	defb 03ah,0a1h,020h,050h,044h,0efh,050h,041h,0f3h,00fh,00eh,0f1h,00ch,070h,000h,03ah	;88b6   ELSE PD=PA*14+&H70:
	defb 098h,020h,00ch,01ah,0e8h,02ch,050h,044h,0f2h,028h,050h,044h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;88c6   POKE &HE81A,PD-(PD\256)*256:
	defb 098h,020h,00ch,01bh,0e8h,02ch,050h,044h,0fch,01ch,000h,001h,0f1h,00ch,0e7h,000h	;88dc   POKE &HE81B,PD\256+&HE7
	defb 000h	;88ec
l340_fin:
; El numero del cuadro, y lo dibuja
l350:
	defw l350_fin,350		;88ed   350
	defb 041h,0efh,0ddh,016h,028h,011h,029h,0f1h,0ddh,012h,028h,011h,029h	;88f1   A=USR5(0)+USR1(0)
	defb 000h	;88fe
l350_fin:
; Siembra el azar y toca la musica
l360:
	defw l360_fin,360		;88ff   360
	defb 098h,020h,00ch,018h,0e8h,02ch,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,03ah	;8903   POKE &HE818,RND(1)*256:
	defb 098h,020h,00ch,019h,0e8h,02ch,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,03ah	;8913   POKE &HE819,RND(1)*256:
	defb 08dh,020h,00dh,0c2h,098h,03ah	;8923   GOSUB 1070:
	defb 089h,020h,00dh,012h,08bh	;8929   GOTO 460
	defb 000h	;892e
l360_fin:
; Un cuadro nuevo a media partida: lo mismo
l370:
	defw l370_fin,370		;892f   370
	defb 098h,020h,00ch,017h,0e8h,02ch,050h,041h,0f1h,012h,03ah	;8933   POKE &HE817,PA+1:
	defb 08bh,020h,050h,041h,0eeh,01ah,020h,0dah	;893e   IF PA>9 THEN
	defb 020h,050h,044h,0efh,050h,041h,0f3h,00fh,00eh,03ah	;8946    PD=PA*14:
	defb 098h,020h,00ch,01ah,0e8h,02ch,050h,044h,0f2h,028h,050h,044h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;8950   POKE &HE81A,PD-(PD\256)*256:
	defb 098h,020h,00ch,01bh,0e8h,02ch,050h,044h,0fch,01ch,000h,001h,0f1h,00ch,0b9h,000h,020h	;8966   POKE &HE81B,PD\256+&HB9 
	defb 03ah,0a1h,020h,050h,044h,0efh,050h,041h,0f3h,00fh,00eh,0f1h,00ch,070h,000h,03ah	;8977   ELSE PD=PA*14+&H70:
	defb 098h,020h,00ch,01ah,0e8h,02ch,050h,044h,0f2h,028h,050h,044h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;8987   POKE &HE81A,PD-(PD\256)*256:
	defb 098h,020h,00ch,01bh,0e8h,02ch,050h,044h,0fch,01ch,000h,001h,0f1h,00ch,0e7h,000h	;899d   POKE &HE81B,PD\256+&HE7
	defb 000h	;89ad
l370_fin:
; Un cuadro nuevo a media partida: lo mismo
l380:
	defw l380_fin,380		;89ae   380
	defb 041h,0efh,0ddh,016h,028h,011h,029h,0f1h,0ddh,012h,028h,011h,029h	;89b2   A=USR5(0)+USR1(0)
	defb 000h	;89bf
l380_fin:
; Siembra el azar
l390:
	defw l390_fin,390		;89c0   390
	defb 098h,020h,00ch,018h,0e8h,02ch,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h,03ah	;89c4   POKE &HE818,RND(1)*256:
	defb 098h,020h,00ch,019h,0e8h,02ch,0ffh,088h,028h,012h,029h,0f3h,01ch,000h,001h	;89d4   POKE &HE819,RND(1)*256
	defb 000h	;89e3
l390_fin:
; "SAQUE. Pulsa el boton" o "pulsa el espacio"
l400:
	defw l400_fin,400		;89e4   400
	defb 0d8h,020h,018h,02ch,00fh,00fh,03ah	;89e8   LOCATE 7,15:
	defb 091h,022h,053h,045h,052h,056h,045h,022h,03bh,03ah	;89ef   PRINT"SERVE";:
	defb 08bh,020h,046h,030h,020h,0dah	;89f9   IF F0 THEN
	defb 020h,00dh,057h,08ah,020h	;89ff    420 
	defb 03ah,0a1h,020h,08bh,020h,046h,020h,0dah	;8a04   ELSE IF F THEN
	defb 020h,0d8h,020h,015h,02ch,00fh,011h,03ah	;8a0c    LOCATE 4,17:
	defb 091h,022h,050h,055h,053h,048h,020h,042h,055h,054h,054h,04fh,04eh,022h,03bh,020h	;8a14   PRINT"PUSH BUTTON"; 
	defb 03ah,0a1h,020h,0d8h,020h,015h,02ch,00fh,011h,03ah	;8a24   ELSE LOCATE 4,17:
	defb 091h,022h,050h,055h,053h,048h,020h,053h,050h,041h,043h,045h,022h,03bh	;8a2e   PRINT"PUSH SPACE";
	defb 000h	;8a3c
l400_fin:
; Espera el saque
l410:
	defw l410_fin,410		;8a3d   410
	defb 08bh,020h,0ffh,0a3h,028h,046h,029h,0efh,011h,020h,0dah	;8a41   IF STRIG(F)=0 THEN
	defb 020h,00dh,03ch,08ah,020h	;8a4c    410 
	defb 03ah,0a1h,020h,00dh,012h,08bh	;8a51   ELSE 460
	defb 000h	;8a57
l410_fin:
; Con un paddle se saca girandolo de izquierda a derecha
l420:
	defw l420_fin,420		;8a58   420
	defb 0d8h,020h,015h,02ch,00fh,011h,03ah	;8a5c   LOCATE 4,17:
	defb 091h,022h,054h,055h,052h,04eh,020h,050h,041h,044h,044h,04ch,045h,022h,03bh,03ah	;8a63   PRINT"TURN PADDLE";:
	defb 0d8h,020h,014h,02ch,00fh,013h,03ah	;8a73   LOCATE 3,19:
	defb 091h,022h,04ch,045h,046h,054h,020h,054h,04fh,020h,052h,049h,047h,048h,054h,022h,03bh,03ah	;8a7a   PRINT"LEFT TO RIGHT";:
	defb 046h,039h,0efh,011h,03ah	;8a8c   F9=0:
	defb 058h,0efh,014h,03ah	;8a91   X=3:
	defb 059h,0efh,00fh,017h,03ah	;8a95   Y=23:
	defb 04ch,0efh,00fh,00eh	;8a9a   L=14
	defb 000h	;8a9e
l420_fin:
; Donde esta el paddle
l430:
	defw l430_fin,430		;8a9f   430
	defb 058h,050h,0efh,0ffh,085h,028h,0ffh,0a4h,028h,046h,030h,0f2h,013h,029h,0f4h,00fh,012h,0f1h,013h,029h,03ah	;8aa3   XP=INT(PDL(F0-2)/18+2):
	defb 08bh,020h,058h,050h,0eeh,00fh,00dh,020h,0dah	;8ab8   IF XP>13 THEN
	defb 020h,058h,050h,0efh,00fh,00dh	;8ac1    XP=13
	defb 000h	;8ac7
l430_fin:
; Dibuja la raqueta; hay que llevarla a un lado y luego al otro
l440:
	defw l440_fin,440		;8ac8   440
	defb 08dh,020h,00dh,039h,095h,03ah	;8acc   GOSUB 980:
	defb 0d8h,020h,058h,050h,02ch,00fh,017h,03ah	;8ad2   LOCATE XP,23:
	defb 091h,020h,0e3h,028h,014h,02ch,00fh,076h,029h,03bh,03ah	;8ada   PRINT STRING$(3,118);:
	defb 08bh,020h,058h,050h,0efh,013h,020h,0dah	;8ae5   IF XP=2 THEN
	defb 020h,046h,039h,0efh,012h,020h	;8aed    F9=1 
	defb 03ah,0a1h,020h,08bh,020h,058h,050h,0efh,00fh,00dh,0f6h,046h,039h,0efh,012h,020h,0dah	;8af3   ELSE IF XP=13ANDF9=1 THEN
	defb 020h,00dh,012h,08bh	;8b04    460
	defb 000h	;8b08
l440_fin:
; Hasta que lo haga
l450:
	defw l450_fin,450		;8b09   450
	defb 089h,020h,00dh,09eh,08ah	;8b0d   GOTO 430
	defb 000h	;8b12
l450_fin:
; Borra los letreros y quita una pelota de las que quedan
l460:
	defw l460_fin,460		;8b13   460
	defb 058h,0efh,014h,03ah	;8b17   X=3:
	defb 04ch,0efh,00fh,00eh,03ah	;8b1b   L=14:
	defb 082h,020h,059h,0efh,00fh,00fh,020h,0d9h,020h,00fh,013h,020h,0dch,020h,013h,03ah	;8b20   FOR Y=15 TO 19 STEP 2:
	defb 08dh,020h,00dh,039h,095h,03ah	;8b30   GOSUB 980:
	defb 083h,03ah	;8b36   NEXT:
	defb 098h,020h,00ch,015h,0e8h,02ch,00fh,00fh,03ah	;8b38   POKE &HE815,15:
	defb 098h,020h,00ch,016h,0e8h,02ch,042h,041h,0f3h,013h,0f1h,00fh,011h,03ah	;8b41   POKE &HE816,BA*2+17:
	defb 098h,020h,00ch,017h,0e8h,02ch,00fh,00bh,03ah	;8b4f   POKE &HE817,11:
	defb 041h,0efh,0ddh,017h,028h,011h,029h	;8b58   A=USR6(0)
	defb 000h	;8b5f
l460_fin:
; Que la raqueta no se salga
l470:
	defw l470_fin,470		;8b60   470
	defb 08bh,020h,0ffh,097h,028h,00ch,012h,0e8h,029h,0eeh,00fh,00eh,020h,0dah	;8b64   IF PEEK(&HE812)>14 THEN
	defb 020h,098h,020h,00ch,012h,0e8h,02ch,00fh,00eh	;8b72    POKE &HE812,14
	defb 000h	;8b7b
l470_fin:
; La pelota, abajo hacia un lado al azar; la raqueta otra vez ancha y la pelota lenta. A jugar
l480:
	defw l480_fin,480		;8b7c   480
	defb 098h,00ch,001h,0e8h,02ch,012h,03ah	;8b80   POKE&HE801,1:
	defb 098h,020h,00ch,01dh,0e8h,02ch,012h,03ah	;8b87   POKE &HE81D,1:
	defb 098h,020h,00ch,010h,0e8h,02ch,019h,03ah	;8b8f   POKE &HE810,8:
	defb 098h,020h,00ch,011h,0e8h,02ch,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,00eh,0f1h,014h,029h,0f3h,019h,03ah	;8b97   POKE &HE811,INT(RND(1)*14+3)*8:
	defb 098h,020h,00ch,002h,0e8h,02ch,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,013h,029h,0f3h,013h,0f1h,012h,03ah	;8bae   POKE &HE802,INT(RND(1)*2)*2+1:
	defb 098h,020h,00ch,014h,0e8h,02ch,014h,03ah	;8bc4   POKE &HE814,3:
	defb 098h,020h,00ch,003h,0e8h,02ch,00fh,00ch,03ah	;8bcc   POKE &HE803,12:
	defb 098h,020h,00ch,004h,0e8h,02ch,012h,03ah	;8bd5   POKE &HE804,1:
	defb 098h,020h,00ch,005h,0e8h,02ch,012h,03ah	;8bdd   POKE &HE805,1:
	defb 041h,0efh,0ddh,019h,028h,011h,029h,0f1h,0ddh,013h,028h,011h,029h	;8be5   A=USR8(0)+USR2(0)
	defb 000h	;8bf2
l480_fin:
; Cuadro limpio
l490:
	defw l490_fin,490		;8bf3   490
	defb 08bh,020h,0ffh,097h,028h,00ch,001h,0e8h,029h,020h,0dah	;8bf7   IF PEEK(&HE801) THEN
	defb 020h,00eh,07ah,003h	;8c02    890
	defb 000h	;8c06
l490_fin:
; Pelota perdida: si quedan, otro saque
l500:
	defw l500_fin,500		;8c07   500
	defb 042h,041h,0efh,042h,041h,0f2h,012h,03ah	;8c0b   BA=BA-1:
	defb 08bh,020h,042h,041h,020h,0dah	;8c13   IF BA THEN
	defb 020h,08dh,020h,00dh,037h,098h,03ah	;8c19    GOSUB 1050:
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d1h,029h,03ah	;8c20   PUTSPRITE 0,(0,209):
	defb 089h,020h,00dh,0e3h,089h	;8c2c   GOTO 400
	defb 000h	;8c31
l500_fin:
; "FIN DE LA PARTIDA"
l510:
	defw l510_fin,510		;8c32   510
	defb 0d8h,020h,015h,02ch,00fh,00bh,03ah	;8c36   LOCATE 4,11:
	defb 091h,022h,047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h,022h	;8c3d   PRINT"GAME  OVER"
	defb 000h	;8c4a
l510_fin:
; Los puntos. Si es record, lo pone y toca otra musica
l520:
	defw l520_fin,520		;8c4b   520
	defb 053h,043h,0efh,0ffh,097h,028h,00ch,006h,0e8h,029h,0f1h,0ffh,097h,028h,00ch,007h,0e8h,029h,0f3h,01ch,000h,001h,03ah	;8c4f   SC=PEEK(&HE806)+PEEK(&HE807)*256:
	defb 08bh,020h,048h,049h,0f0h,053h,043h,020h,0dah	;8c66   IF HI<SC THEN
	defb 020h,048h,049h,0efh,053h,043h,03ah	;8c6f    HI=SC:
	defb 041h,0efh,0ddh,015h,028h,011h,029h,03ah	;8c76   A=USR4(0):
	defb 08dh,020h,00dh,0aeh,097h,020h	;8c7e   GOSUB 1040 
	defb 03ah,0a1h,020h,08dh,020h,00dh,083h,096h	;8c84   ELSE GOSUB 1020
	defb 000h	;8c8c
l520_fin:
; Borra el letrero
l530:
	defw l530_fin,530		;8c8d   530
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d1h,029h,03ah	;8c91   PUTSPRITE 0,(0,209):
	defb 058h,0efh,016h,03ah	;8c9d   X=5:
	defb 059h,0efh,00fh,00bh,03ah	;8ca1   Y=11:
	defb 04ch,0efh,01ah,03ah	;8ca6   L=9:
	defb 08dh,00dh,039h,095h	;8caa   GOSUB980
	defb 000h	;8cae
l530_fin:
; "¿Otra vez?"
l540:
	defw l540_fin,540		;8caf   540
	defb 0d8h,020h,015h,02ch,00fh,00bh,03ah	;8cb3   LOCATE 4,11:
	defb 091h,022h,050h,04ch,041h,059h,020h,041h,047h,041h,049h,04eh,03fh,022h,03bh,03ah	;8cba   PRINT"PLAY AGAIN?";:
	defb 058h,0efh,016h,03ah	;8cca   X=5:
	defb 059h,0efh,00fh,00bh,03ah	;8cce   Y=11:
	defb 04ch,0efh,00fh,00bh,03ah	;8cd3   L=11:
	defb 046h,031h,0efh,011h	;8cd8   F1=0
	defb 000h	;8cdc
l540_fin:
; Se come las teclas pendientes
l550:
	defw l550_fin,550		;8cdd   550
	defb 08bh,020h,0ech,0f0h,0eeh,022h,022h,020h,0dah	;8ce1   IF INKEY$<>"" THEN
	defb 020h,00dh,0dch,08ch	;8cea    550
	defb 000h	;8cee
l550_fin:
; N, a la portada. CTRL+E (el caracter 5), al EDITOR ESCONDIDO. Un boton, otra partida. Si no, espera un rato y a la demostracion
l560:
	defw l560_fin,560		;8cef   560
	defb 046h,031h,0efh,046h,031h,0f1h,012h,03ah	;8cf3   F1=F1+1:
	defb 041h,024h,0efh,0ech,03ah	;8cfb   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,022h,06eh,022h,0f7h,041h,024h,0efh,022h,04eh,022h,020h,0dah	;8d00   IF A$="n"ORA$="N" THEN
	defb 020h,00dh,052h,080h,020h	;8d11    30 
	defb 03ah,0a1h,020h,08bh,020h,041h,024h,0efh,0ffh,096h,028h,016h,029h,020h,0dah	;8d16   ELSE IF A$=CHR$(5) THEN
	defb 020h,00dh,0bfh,08dh,020h	;8d25    580 
	defb 03ah,0a1h,020h,08bh,020h,046h,030h,0efh,011h,020h,0dah	;8d2a   ELSE IF F0=0 THEN
	defb 020h,082h,020h,049h,0efh,011h,020h,0d9h,020h,013h,03ah	;8d35    FOR I=0 TO 2:
	defb 08bh,020h,0ffh,0a3h,028h,049h,029h,020h,0dah	;8d40   IF STRIG(I) THEN
	defb 020h,046h,0efh,049h,03ah	;8d49    F=I:
	defb 049h,0efh,014h,03ah	;8d4e   I=3:
	defb 083h,03ah	;8d52   NEXT:
	defb 098h,020h,00ch,000h,0e8h,02ch,046h,03ah	;8d54   POKE &HE800,F:
	defb 08dh,020h,00eh,0d4h,003h,03ah	;8d5c   GOSUB 980:
	defb 050h,041h,0efh,011h,03ah	;8d62   PA=0:
	defb 089h,020h,00eh,0dch,000h,020h	;8d67   GOTO 220 
	defb 03ah,0a1h,020h,083h,03ah	;8d6d   ELSE NEXT:
	defb 08bh,020h,046h,031h,0f0h,01ch,0f4h,001h,020h,0dah	;8d72   IF F1<500 THEN
	defb 020h,00eh,030h,002h,020h	;8d7c    560 
	defb 03ah,0a1h,020h,00eh,08ch,000h	;8d81   ELSE 140
	defb 000h	;8d87
l560_fin:
; Con paddle, solo vale el espacio
l570:
	defw l570_fin,570		;8d88   570
	defb 08bh,020h,0ffh,0a3h,028h,011h,029h,020h,0dah	;8d8c   IF STRIG(0) THEN
	defb 020h,050h,041h,0efh,011h,03ah	;8d95    PA=0:
	defb 08dh,020h,00eh,0d4h,003h,03ah	;8d9b   GOSUB 980:
	defb 089h,020h,00eh,0dch,000h,020h	;8da1   GOTO 220 
	defb 03ah,0a1h,020h,08bh,020h,046h,031h,0f0h,01ch,0f4h,001h,020h,0dah	;8da7   ELSE IF F1<500 THEN
	defb 020h,00dh,0eeh,08ch,020h	;8db4    560 
	defb 03ah,0a1h,020h,00eh,08ch,000h	;8db9   ELSE 140
	defb 000h	;8dbf
l570_fin:

; ===== EL EDITOR ESCONDIDO =====
; Pantalla limpia
l580:
	defw l580_fin,580		;8dc0   580
	defb 0c5h,012h	;8dc4   SCREEN1
	defb 000h	;8dc6
l580_fin:
; Las ordenes: editar, guardar, cargar y jugar. Con la contrasena, ademas, ir a un cuadro, seguir y pasar al siguiente
l590:
	defw l590_fin,590		;8dc7   590
	defb 091h,022h,045h,029h,064h,069h,074h,06fh,072h,020h,053h,029h,061h,076h,065h,020h,04ch,029h,06fh,061h,064h,020h,047h,029h	;8dcb   PRINT"E)ditor S)ave L)oad G)ame":
	defb 061h,06dh,065h,022h,03ah	;8de3
	defb 08bh,020h,046h,050h,020h,0dah	;8de8   IF FP THEN
	defb 020h,091h,022h,050h,029h,061h,074h,074h,065h,072h,06eh,020h,043h,029h,06fh,06eh,074h,069h,06eh,075h,065h,020h,04eh,029h	;8dee    PRINT"P)attern C)ontinue N)ext"
	defb 065h,078h,074h,022h	;8e06
	defb 000h	;8e0a
l590_fin:
; C: seguir en el cuadro en que se estaba
l600:
	defw l600_fin,600		;8e0b   600
	defb 091h,022h,043h,04fh,04dh,04dh,041h,04eh,044h,03eh,022h,03bh,03ah	;8e0f   PRINT"COMMAND>";:
	defb 08dh,020h,00dh,044h,099h,03ah	;8e1c   GOSUB 1090:
	defb 08bh,020h,046h,050h,0eeh,011h,0f6h,028h,041h,024h,0efh,022h,043h,022h,0f7h,041h,024h,0efh,022h,063h,022h,029h,020h,0dah	;8e22   IF FP>0AND(A$="C"ORA$="c") THEN
	defb 020h,08dh,020h,00eh,0deh,003h,03ah	;8e3a    GOSUB 990:
	defb 089h,020h,00eh,04ah,001h	;8e41   GOTO 330
	defb 000h	;8e46
l600_fin:
; P: ir a cualquier cuadro, del 1 al 120
l610:
	defw l610_fin,610		;8e47   610
	defb 08bh,020h,046h,050h,0eeh,011h,0f6h,028h,041h,024h,0efh,022h,050h,022h,0f7h,041h,024h,0efh,022h,070h,022h,029h,020h,0dah	;8e4b   IF FP>0AND(A$="P"ORA$="p") THEN
	defb 020h,091h,022h,053h,043h,045h,04eh,045h,03eh,022h,03bh,03ah	;8e63    PRINT"SCENE>";:
	defb 08dh,020h,00eh,042h,004h,03ah	;8e6f   GOSUB 1090:
	defb 050h,041h,0efh,0ffh,094h,028h,041h,024h,029h,0f2h,012h,03ah	;8e75   PA=VAL(A$)-1:
	defb 08bh,020h,050h,041h,0f0h,011h,020h,0f7h,020h,050h,041h,0eeh,00fh,077h,020h,0dah	;8e81   IF PA<0 OR PA>119 THEN
	defb 020h,00eh,044h,002h,020h	;8e91    580 
	defb 03ah,0a1h,020h,08dh,020h,00eh,0deh,003h,03ah	;8e96   ELSE GOSUB 990:
	defb 089h,020h,00eh,04ah,001h	;8e9f   GOTO 330
	defb 000h	;8ea4
l610_fin:
; N: pasar al siguiente
l620:
	defw l620_fin,620		;8ea5   620
	defb 08bh,020h,046h,050h,0eeh,011h,0f6h,028h,041h,024h,0efh,022h,04eh,022h,0f7h,041h,024h,0efh,022h,06eh,022h,029h,020h,0dah	;8ea9   IF FP>0AND(A$="N"ORA$="n") THEN
	defb 020h,050h,041h,0efh,050h,041h,0f1h,012h,03ah	;8ec1    PA=PA+1:
	defb 08bh,020h,050h,041h,0efh,00fh,078h,020h,0dah	;8eca   IF PA=120 THEN
	defb 020h,050h,041h,0efh,011h,03ah	;8ed3    PA=0:
	defb 08dh,020h,00eh,0deh,003h,03ah	;8ed9   GOSUB 990:
	defb 089h,020h,00eh,04ah,001h,020h	;8edf   GOTO 330 
	defb 03ah,0a1h,020h,08dh,020h,00eh,0deh,003h,03ah	;8ee5   ELSE GOSUB 990:
	defb 089h,020h,00eh,04ah,001h	;8eee   GOTO 330
	defb 000h	;8ef3
l620_fin:
; L: cargar de cinta
l630:
	defw l630_fin,630		;8ef4   630
	defb 08bh,020h,041h,024h,0efh,022h,04ch,022h,0f7h,041h,024h,0efh,022h,06ch,022h,020h,0dah	;8ef8   IF A$="L"ORA$="l" THEN
	defb 020h,00eh,098h,003h	;8f09    920
	defb 000h	;8f0d
l630_fin:
; S: guardar en cinta
l640:
	defw l640_fin,640		;8f0e   640
	defb 08bh,020h,041h,024h,0efh,022h,053h,022h,0f7h,041h,024h,0efh,022h,073h,022h,020h,0dah	;8f12   IF A$="S"ORA$="s" THEN
	defb 020h,00eh,0b6h,003h	;8f23    950
	defb 000h	;8f27
l640_fin:
; G: jugar desde el primero
l650:
	defw l650_fin,650		;8f28   650
	defb 08bh,020h,041h,024h,0efh,022h,047h,022h,0f7h,041h,024h,0efh,022h,067h,022h,020h,0dah	;8f2c   IF A$="G"ORA$="g" THEN
	defb 020h,050h,041h,0efh,011h,03ah	;8f3d    PA=0:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d1h,029h,03ah	;8f43   PUTSPRITE 1,(0,209):
	defb 08dh,020h,00dh,05fh,095h,03ah	;8f4f   GOSUB 990:
	defb 089h,020h,00dh,010h,088h	;8f55   GOTO 330
	defb 000h	;8f5a
l650_fin:
; La contrasena, MSX.PASS, en mayusculas. Ensena las tres ordenes de mas
l660:
	defw l660_fin,660		;8f5b   660
	defb 08bh,020h,041h,024h,0efh,022h,04dh,053h,058h,02eh,050h,041h,053h,053h,022h,020h,0dah	;8f5f   IF A$="MSX.PASS" THEN
	defb 020h,046h,050h,0efh,012h,03ah	;8f70    FP=1:
	defb 089h,020h,00eh,04eh,002h	;8f76   GOTO 590
	defb 000h	;8f7b
l660_fin:
; MASK las vuelve a esconder
l670:
	defw l670_fin,670		;8f7c   670
	defb 08bh,020h,046h,050h,0eeh,011h,0f6h,041h,024h,0efh,022h,04dh,041h,053h,04bh,022h,020h,0dah	;8f80   IF FP>0ANDA$="MASK" THEN
	defb 020h,046h,050h,0efh,011h,03ah	;8f92    FP=0:
	defb 089h,020h,00eh,04eh,002h	;8f98   GOTO 590
	defb 000h	;8f9d
l670_fin:
; E: editar. Otra cosa: "??"
l680:
	defw l680_fin,680		;8f9e   680
	defb 08bh,020h,041h,024h,0f0h,0eeh,022h,045h,022h,0f6h,041h,024h,0f0h,0eeh,022h,065h,022h,020h,0dah	;8fa2   IF A$<>"E"ANDA$<>"e" THEN
	defb 020h,091h,022h,03fh,03fh,022h,03ah	;8fb5    PRINT"??":
	defb 089h,020h,00eh,04eh,002h	;8fbc   GOTO 590
	defb 000h	;8fc1
l680_fin:
; Que cuadro, del 1 al 10
l690:
	defw l690_fin,690		;8fc2   690
	defb 091h,022h,053h,043h,045h,04eh,045h,03eh,022h,03bh,03ah	;8fc6   PRINT"SCENE>";:
	defb 08dh,020h,00dh,044h,099h,03ah	;8fd1   GOSUB 1090:
	defb 050h,041h,0efh,0ffh,094h,028h,041h,024h,029h,0f2h,012h,03ah	;8fd7   PA=VAL(A$)-1:
	defb 08bh,020h,050h,041h,0f0h,011h,020h,0f7h,020h,050h,041h,0eeh,01ah,020h,0dah	;8fe3   IF PA<0 OR PA>9 THEN
	defb 020h,00eh,08ah,002h	;8ff2    650
	defb 000h	;8ff6
l690_fin:
; Lo dibuja y pasa sus ladrillos a una lista
l700:
	defw l700_fin,700		;8ff7   700
	defb 08dh,020h,00dh,05fh,095h,03ah	;8ffb   GOSUB 990:
	defb 058h,0efh,011h,03ah	;9001   X=0:
	defb 059h,0efh,011h,03ah	;9005   Y=0:
	defb 086h,020h,044h,041h,028h,017h,02ch,00fh,00ch,029h,03ah	;9009   DIM DA(6,12):
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ch,03ah	;9014   FOR I=0 TO 12:
	defb 04bh,0efh,0ffh,097h,028h,00ch,001h,0b9h,0f1h,050h,041h,0f3h,00fh,00eh,0f1h,049h,029h,03ah	;901f   K=PEEK(&HB901+PA*14+I):
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,017h,03ah	;9031   FOR J=0 TO 6:
	defb 044h,041h,028h,04ah,02ch,049h,029h,0efh,0f2h,028h,028h,04bh,0f6h,028h,013h,0f5h,04ah,029h,029h,0eeh,011h,029h,03ah	;903b   DA(J,I)=-((KAND(2^J))>0):
	defb 083h,020h,04ah,02ch,049h	;9052   NEXT J,I
	defb 000h	;9057
l700_fin:
; Mueve la flecha con lo que se juegue, en ocho direcciones
l710:
	defw l710_fin,710		;9058   710
	defb 0b3h,0c7h,020h,012h,02ch,028h,058h,0f3h,00fh,010h,0f1h,00fh,018h,02ch,059h,0f3h,019h,0f1h,00fh,010h,029h,02ch,00fh,00fh	;905c   PUTSPRITE 1,(X*16+24,Y*8+16),15:
	defb 03ah	;9074
	defb 08bh,020h,0ffh,0a2h,028h,046h,029h,020h,0dah	;9075   IF STICK(F) THEN
	defb 020h,046h,031h,0efh,046h,031h,0f1h,012h,03ah	;907e    F1=F1+1:
	defb 08bh,020h,046h,031h,0f0h,014h,020h,0dah	;9087   IF F1<3 THEN
	defb 020h,00dh,057h,090h,020h	;908f    710 
	defb 03ah,0a1h,020h,046h,031h,0efh,011h,03ah	;9094   ELSE F1=0:
	defb 095h,020h,0ffh,0a2h,028h,046h,029h,020h,089h,020h,00dh,022h,092h,02ch,00eh,00ch,003h,02ch,00dh,048h,092h,02ch,00eh,020h	;909c   ON STICK(F) GOTO 770,780,790,800,810,820,830,840
	defb 003h,02ch,00dh,06eh,092h,02ch,00eh,034h,003h,02ch,00dh,094h,092h,02ch,00eh,048h,003h	;90b4
	defb 000h	;90c5
l710_fin:
; El boton pone o quita un ladrillo
l720:
	defw l720_fin,720		;90c6   720
	defb 08bh,020h,0ffh,0a3h,028h,046h,029h,0efh,011h,020h,0dah	;90ca   IF STRIG(F)=0 THEN
	defb 020h,00dh,04ah,091h,020h	;90d5    740 
	defb 03ah,0a1h,020h,044h,041h,028h,058h,02ch,059h,029h,0efh,012h,0f2h,044h,041h,028h,058h,02ch,059h,029h,03ah	;90da   ELSE DA(X,Y)=1-DA(X,Y):
	defb 0d8h,020h,058h,0f3h,013h,0f1h,013h,02ch,059h,0f1h,012h,03ah	;90ef   LOCATE X*2+2,Y+1:
	defb 08bh,020h,044h,041h,028h,058h,02ch,059h,029h,020h,0dah	;90fb   IF DA(X,Y) THEN
	defb 020h,091h,0ffh,096h,028h,00fh,0c0h,0f1h,028h,028h,059h,0f1h,012h,029h,0fch,013h,029h,0f3h,019h,029h,03bh,0ffh,096h,028h	;9106    PRINTCHR$(192+((Y+1)\2)*8);CHR$(193+((Y+1)\2)*8); 
	defb 00fh,0c1h,0f1h,028h,028h,059h,0f1h,012h,029h,0fch,013h,029h,0f3h,019h,029h,03bh,020h	;911e
	defb 03ah,0a1h,020h,091h,022h,020h,020h,022h,03bh	;912f   ELSE PRINT"  ";
	defb 000h	;9138
l720_fin:
; Espera a que se suelte
l730:
	defw l730_fin,730		;9139   730
	defb 08bh,020h,0ffh,0a3h,028h,046h,029h,020h,0dah	;913d   IF STRIG(F) THEN
	defb 020h,00dh,038h,091h	;9146    730
	defb 000h	;914a
l730_fin:
; E o N acaban: cuenta los ladrillos y guarda el cuadro en la memoria
l740:
	defw l740_fin,740		;914b   740
	defb 041h,024h,0efh,0ech,03ah	;914f   A$=INKEY$:
	defb 08bh,020h,041h,024h,0f0h,0eeh,022h,065h,022h,0f6h,041h,024h,0f0h,0eeh,022h,045h,022h,0f6h,041h,024h,0f0h,0eeh,022h,04eh	;9154   IF A$<>"e"ANDA$<>"E"ANDA$<>"N"ANDA$<>"n" THEN
	defb 022h,0f6h,041h,024h,0f0h,0eeh,022h,06eh,022h,020h,0dah	;916c
	defb 020h,00dh,057h,090h,020h	;9177    710 
	defb 03ah,0a1h,020h,04eh,0efh,011h,03ah	;917c   ELSE N=0:
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,00ch,03ah	;9183   FOR I=0 TO 12:
	defb 04bh,0efh,011h,03ah	;918e   K=0:
	defb 082h,020h,04ah,0efh,011h,020h,0d9h,020h,017h,03ah	;9192   FOR J=0 TO 6:
	defb 04bh,0efh,04bh,0f1h,044h,041h,028h,04ah,02ch,049h,029h,0f3h,013h,0f5h,04ah,03ah	;919c   K=K+DA(J,I)*2^J:
	defb 04eh,0efh,04eh,0f1h,044h,041h,028h,04ah,02ch,049h,029h,03ah	;91ac   N=N+DA(J,I):
	defb 083h,03ah	;91b8   NEXT:
	defb 098h,020h,00ch,071h,0e7h,0f1h,050h,041h,0f3h,00fh,00eh,0f1h,049h,02ch,04bh,03ah	;91ba   POKE &HE771+PA*14+I,K:
	defb 083h,03ah	;91ca   NEXT:
	defb 098h,020h,00ch,070h,0e7h,0f1h,050h,041h,0f3h,00fh,00eh,02ch,04eh	;91cc   POKE &HE770+PA*14,N
	defb 000h	;91d9
l740_fin:
; N pasa al cuadro siguiente
l750:
	defw l750_fin,750		;91da   750
	defb 0a5h,020h,044h,041h,03ah	;91de   ERASE DA:
	defb 08bh,020h,041h,024h,0efh,022h,04eh,022h,0f7h,041h,024h,0efh,022h,06eh,022h,020h,0dah	;91e3   IF A$="N"ORA$="n" THEN
	defb 020h,050h,041h,0efh,050h,041h,0f1h,012h,03ah	;91f4    PA=PA+1:
	defb 08bh,020h,050h,041h,0f0h,00fh,00ah,020h,0dah	;91fd   IF PA<10 THEN
	defb 020h,00eh,0bch,002h	;9206    700
	defb 000h	;920a
l750_fin:
; Vuelve a las ordenes
l760:
	defw l760_fin,760		;920b   760
	defb 09fh,03ah	;920f   CLS:
	defb 0b3h,0c7h,020h,012h,02ch,028h,011h,02ch,00fh,0d1h,029h,03ah	;9211   PUTSPRITE 1,(0,209):
	defb 089h,020h,00dh,0bfh,08dh	;921d   GOTO 580
	defb 000h	;9222
l760_fin:
; Las ocho direcciones
l770:
	defw l770_fin,770		;9223   770
	defb 059h,0efh,059h,0f2h,012h,03ah	;9227   Y=Y-1:
	defb 089h,020h,00dh,0b4h,092h	;922d   GOTO 850
	defb 000h	;9232
l770_fin:
; Las ocho direcciones
l780:
	defw l780_fin,780		;9233   780
	defb 059h,0efh,059h,0f2h,012h,03ah	;9237   Y=Y-1:
	defb 058h,0efh,058h,0f1h,012h,03ah	;923d   X=X+1:
	defb 089h,020h,00eh,052h,003h	;9243   GOTO 850
	defb 000h	;9248
l780_fin:
; Las ocho direcciones
l790:
	defw l790_fin,790		;9249   790
	defb 058h,0efh,058h,0f1h,012h,03ah	;924d   X=X+1:
	defb 089h,020h,00dh,0b4h,092h	;9253   GOTO 850
	defb 000h	;9258
l790_fin:
; Las ocho direcciones
l800:
	defw l800_fin,800		;9259   800
	defb 058h,0efh,058h,0f1h,012h,03ah	;925d   X=X+1:
	defb 059h,0efh,059h,0f1h,012h,03ah	;9263   Y=Y+1:
	defb 089h,020h,00eh,052h,003h	;9269   GOTO 850
	defb 000h	;926e
l800_fin:
; Las ocho direcciones
l810:
	defw l810_fin,810		;926f   810
	defb 059h,0efh,059h,0f1h,012h,03ah	;9273   Y=Y+1:
	defb 089h,020h,00dh,0b4h,092h	;9279   GOTO 850
	defb 000h	;927e
l810_fin:
; Las ocho direcciones
l820:
	defw l820_fin,820		;927f   820
	defb 059h,0efh,059h,0f1h,012h,03ah	;9283   Y=Y+1:
	defb 058h,0efh,058h,0f2h,012h,03ah	;9289   X=X-1:
	defb 089h,020h,00eh,052h,003h	;928f   GOTO 850
	defb 000h	;9294
l820_fin:
; Las ocho direcciones
l830:
	defw l830_fin,830		;9295   830
	defb 058h,0efh,058h,0f2h,012h,03ah	;9299   X=X-1:
	defb 089h,020h,00dh,0b4h,092h	;929f   GOTO 850
	defb 000h	;92a4
l830_fin:
; Las ocho direcciones
l840:
	defw l840_fin,840		;92a5   840
	defb 058h,0efh,058h,0f2h,012h,03ah	;92a9   X=X-1:
	defb 059h,0efh,059h,0f2h,012h	;92af   Y=Y-1
	defb 000h	;92b4
l840_fin:
; Sin salirse del cuadro
l850:
	defw l850_fin,850		;92b5   850
	defb 08bh,020h,058h,0f0h,011h,020h,0dah	;92b9   IF X<0 THEN
	defb 020h,058h,0efh,011h,020h	;92c0    X=0 
	defb 03ah,0a1h,020h,08bh,020h,058h,0eeh,017h,020h,0dah	;92c5   ELSE IF X>6 THEN
	defb 020h,058h,0efh,017h	;92cf    X=6
	defb 000h	;92d3
l850_fin:
; Sin salirse del cuadro
l860:
	defw l860_fin,860		;92d4   860
	defb 08bh,020h,059h,0f0h,011h,020h,0dah	;92d8   IF Y<0 THEN
	defb 020h,059h,0efh,011h,020h	;92df    Y=0 
	defb 03ah,0a1h,020h,08bh,020h,059h,0eeh,00fh,00ch,020h,0dah	;92e4   ELSE IF Y>12 THEN
	defb 020h,059h,0efh,00fh,00ch	;92ef    Y=12
	defb 000h	;92f4
l860_fin:
; Una pausa entre paso y paso
l870:
	defw l870_fin,870		;92f5   870
	defb 08bh,020h,046h,031h,0eeh,012h,020h,0dah	;92f9   IF F1>1 THEN
	defb 020h,082h,020h,049h,0efh,011h,020h,0d9h,020h,00fh,01eh,03ah	;9301    FOR I=0 TO 30:
	defb 083h	;930d   NEXT
	defb 000h	;930e
l870_fin:
; Y sigue
l880:
	defw l880_fin,880		;930f   880
	defb 089h,020h,00dh,057h,090h	;9313   GOTO 710
	defb 000h	;9318
l880_fin:
; Cuadro limpio: el siguiente. Detras del 120 viene el 1
l890:
	defw l890_fin,890		;9319   890
	defb 0b3h,0c7h,020h,011h,02ch,028h,011h,02ch,00fh,0d1h,029h,03ah	;931d   PUTSPRITE 0,(0,209):
	defb 050h,041h,0efh,050h,041h,0f1h,012h,03ah	;9329   PA=PA+1:
	defb 08bh,020h,050h,041h,0efh,00fh,078h,020h,0dah	;9331   IF PA=120 THEN
	defb 020h,050h,041h,0efh,011h	;933a    PA=0
	defb 000h	;933f
l890_fin:
; Una pelota de regalo, si hay menos de seis
l900:
	defw l900_fin,900		;9340   900
	defb 098h,020h,00ch,015h,0e8h,02ch,00fh,00fh,03ah	;9344   POKE &HE815,15:
	defb 098h,020h,00ch,016h,0e8h,02ch,042h,041h,0f3h,013h,0f1h,00fh,011h,03ah	;934d   POKE &HE816,BA*2+17:
	defb 098h,020h,00ch,017h,0e8h,02ch,00fh,00ah,03ah	;935b   POKE &HE817,10:
	defb 041h,0efh,0ddh,017h,028h,011h,029h,03ah	;9364   A=USR6(0):
	defb 08dh,020h,00eh,024h,004h,03ah	;936c   GOSUB 1060:
	defb 08bh,020h,042h,041h,0f0h,017h,020h,0dah	;9372   IF BA<6 THEN
	defb 020h,042h,041h,0efh,042h,041h,0f1h,012h,03ah	;937a    BA=BA+1:
	defb 098h,020h,00ch,016h,0e8h,02ch,042h,041h,0f3h,013h,0f1h,00fh,011h,03ah	;9383   POKE &HE816,BA*2+17:
	defb 041h,0efh,0ddh,017h,028h,011h,029h	;9391   A=USR6(0)
	defb 000h	;9398
l900_fin:
; A por el cuadro
l910:
	defw l910_fin,910		;9399   910
	defb 089h,020h,00eh,072h,001h	;939d   GOTO 370
	defb 000h	;93a2
l910_fin:
; Cargar de cinta: espera a que se diga que si y carga "DATA"
l920:
	defw l920_fin,920		;93a3   920
	defb 091h,022h,053h,045h,054h,020h,054h,041h,050h,045h,02eh,022h,03ah	;93a7   PRINT"SET TAPE.":
	defb 091h,022h,04fh,06bh,03fh,022h	;93b4   PRINT"Ok?"
	defb 000h	;93ba
l920_fin:
; Cargar de cinta: espera a que se diga que si y carga "DATA"
l930:
	defw l930_fin,930		;93bb   930
	defb 041h,024h,0efh,0ech,03ah	;93bf   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,022h,04eh,022h,0f7h,041h,024h,0efh,022h,06eh,022h,020h,0dah	;93c4   IF A$="N"ORA$="n" THEN
	defb 020h,00eh,04eh,002h,020h	;93d5    590 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,046h,029h,0efh,011h,0f6h,041h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,00dh,029h,0f6h	;93da   ELSE IF STRIG(F)=0ANDA$<>CHR$(13)ANDA$<>"Y"ANDA$<>"y" THEN
	defb 041h,024h,0f0h,0eeh,022h,059h,022h,0f6h,041h,024h,0f0h,0eeh,022h,079h,022h,020h,0dah	;93f2
	defb 020h,00eh,0a2h,003h,020h	;9403    930 
	defb 03ah,0a1h,020h,098h,020h,00ch,0fch,0e7h,02ch,011h,03ah	;9408   ELSE POKE &HE7FC,0:
	defb 098h,020h,00ch,0fdh,0e7h,02ch,011h,03ah	;9413   POKE &HE7FD,0:
	defb 0cfh,022h,043h,041h,053h,03ah,044h,041h,054h,041h,022h	;941b   BLOAD"CAS:DATA"
	defb 000h	;9426
l930_fin:
; El record, si es mejor que el que habia
l940:
	defw l940_fin,940		;9427   940
	defb 048h,0efh,0ffh,097h,028h,00ch,0fch,0e7h,029h,0f1h,0ffh,097h,028h,00ch,0fdh,0e7h,029h,0f3h,01ch,000h,001h,03ah	;942b   H=PEEK(&HE7FC)+PEEK(&HE7FD)*256:
	defb 08bh,020h,048h,0eeh,048h,049h,020h,0dah	;9441   IF H>HI THEN
	defb 020h,048h,049h,0efh,048h,03ah	;9449    HI=H:
	defb 089h,020h,00eh,04eh,002h,020h	;944f   GOTO 590 
	defb 03ah,0a1h,020h,00eh,04eh,002h	;9455   ELSE 590
	defb 000h	;945b
l940_fin:
; Guardar en cinta los diez cuadros y el record
l950:
	defw l950_fin,950		;945c   950
	defb 091h,022h,053h,045h,054h,020h,054h,041h,050h,045h,02eh,022h,03ah	;9460   PRINT"SET TAPE.":
	defb 091h,022h,04fh,06bh,03fh,022h	;946d   PRINT"Ok?"
	defb 000h	;9473
l950_fin:
; Guardar en cinta los diez cuadros y el record
l960:
	defw l960_fin,960		;9474   960
	defb 041h,024h,0efh,0ech,03ah	;9478   A$=INKEY$:
	defb 08bh,020h,041h,024h,0efh,022h,04eh,022h,0f7h,041h,024h,0efh,022h,06eh,022h,020h,0dah	;947d   IF A$="N"ORA$="n" THEN
	defb 020h,00eh,04eh,002h,020h	;948e    590 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,0a3h,028h,046h,029h,0efh,011h,0f6h,041h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,00dh,029h,0f6h	;9493   ELSE IF STRIG(F)=0ANDA$<>CHR$(13)ANDA$<>"Y"ANDA$<>"y" THEN
	defb 041h,024h,0f0h,0eeh,022h,059h,022h,0f6h,041h,024h,0f0h,0eeh,022h,079h,022h,020h,0dah	;94ab
	defb 020h,00eh,0c0h,003h,020h	;94bc    960 
	defb 03ah,0a1h,020h,098h,020h,00ch,0fch,0e7h,02ch,048h,049h,0f2h,0ffh,085h,028h,048h,049h,0f4h,01ch,000h,001h,029h,0f3h,01ch	;94c1   ELSE POKE &HE7FC,HI-INT(HI/256)*256:
	defb 000h,001h,03ah	;94d9
	defb 098h,020h,00ch,0fdh,0e7h,02ch,048h,049h,0f4h,01ch,000h,001h,03ah	;94dc   POKE &HE7FD,HI/256:
	defb 0d0h,022h,043h,041h,053h,03ah,044h,041h,054h,041h,022h,02ch,00ch,070h,0e7h,02ch,00ch,0fdh,0e7h,03ah	;94e9   BSAVE"CAS:DATA",&HE770,&HE7FD:
	defb 089h,020h,00eh,04eh,002h	;94fd   GOTO 590
	defb 000h	;9502
l960_fin:

; ===== LAS SUBRUTINAS =====

apunta_una_tabla:
; Una direccion de la pantalla, para el codigo maquina
l970:
	defw l970_fin,970		;9503   970
	defb 098h,020h,041h,044h,02ch,0c9h,028h,049h,029h,0f2h,028h,0c9h,028h,049h,029h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h	;9507   POKE AD,BASE(I)-(BASE(I)\256)*256:
	defb 03ah	;951f
	defb 098h,020h,041h,044h,0f1h,012h,02ch,0c9h,028h,049h,029h,0fch,01ch,000h,001h,03ah	;9520   POKE AD+1,BASE(I)\256:
	defb 041h,044h,0efh,041h,044h,0f1h,013h,03ah	;9530   AD=AD+2:
	defb 08eh	;9538   RETURN
	defb 000h	;9539
l970_fin:

borra:
; Borra L casillas desde la columna X y la fila Y
l980:
	defw l980_fin,980		;953a   980
	defb 098h,020h,00ch,015h,0e8h,02ch,059h,03ah	;953e   POKE &HE815,Y:
	defb 098h,020h,00ch,016h,0e8h,02ch,058h,03ah	;9546   POKE &HE816,X:
	defb 098h,020h,00ch,017h,0e8h,02ch,04ch,03ah	;954e   POKE &HE817,L:
	defb 041h,0efh,0ddh,014h,028h,011h,029h,03ah	;9556   A=USR3(0):
	defb 08eh	;955e   RETURN
	defb 000h	;955f
l980_fin:

prepara_cuadro:
; El cuadro PA: su numero y donde estan sus ladrillos
l990:
	defw l990_fin,990		;9560   990
	defb 041h,0efh,0ddh,011h,028h,011h,029h,03ah	;9564   A=USR0(0):
	defb 098h,020h,00ch,017h,0e8h,02ch,050h,041h,0f1h,012h,03ah	;956c   POKE &HE817,PA+1:
	defb 08bh,020h,050h,041h,0eeh,01ah,020h,0dah	;9577   IF PA>9 THEN
	defb 020h,050h,044h,0efh,050h,041h,0f3h,00fh,00eh,03ah	;957f    PD=PA*14:
	defb 098h,020h,00ch,01ah,0e8h,02ch,050h,044h,0f2h,028h,050h,044h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;9589   POKE &HE81A,PD-(PD\256)*256:
	defb 098h,020h,00ch,01bh,0e8h,02ch,050h,044h,0fch,01ch,000h,001h,0f1h,00ch,0b9h,000h,020h	;959f   POKE &HE81B,PD\256+&HB9 
	defb 03ah,0a1h,020h,050h,044h,0efh,050h,041h,0f3h,00fh,00eh,0f1h,00ch,070h,000h,03ah	;95b0   ELSE PD=PA*14+&H70:
	defb 098h,020h,00ch,01ah,0e8h,02ch,050h,044h,0f2h,028h,050h,044h,0fch,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;95c0   POKE &HE81A,PD-(PD\256)*256:
	defb 098h,020h,00ch,01bh,0e8h,02ch,050h,044h,0fch,01ch,000h,001h,0f1h,00ch,0e7h,000h	;95d6   POKE &HE81B,PD\256+&HE7
	defb 000h	;95e6
l990_fin:
; El record, y lo dibuja todo
l1000:
	defw l1000_fin,1000		;95e7   1000
	defb 098h,020h,00ch,006h,0e8h,02ch,048h,049h,0f2h,0ffh,085h,028h,048h,049h,0f4h,01ch,000h,001h,029h,0f3h,01ch,000h,001h,03ah	;95eb   POKE &HE806,HI-INT(HI/256)*256:
	defb 098h,020h,00ch,007h,0e8h,02ch,048h,049h,0f4h,01ch,000h,001h,03ah	;9603   POKE &HE807,HI/256:
	defb 041h,0efh,0ddh,012h,028h,011h,029h,0f1h,0ddh,016h,028h,011h,029h,0f1h,0ddh,015h,028h,011h,029h	;9610   A=USR1(0)+USR5(0)+USR4(0)
	defb 000h	;9623
l1000_fin:
; Los dos sprites otra vez, que SCREEN los ha borrado
l1010:
	defw l1010_fin,1010		;9624   1010
	defb 0c7h,024h,028h,011h,029h,0efh,0ffh,096h,028h,00ch,060h,000h,029h,0f1h,0ffh,096h,028h,00ch,0f0h,000h,029h,0f1h,0ffh,096h	;9628   SPRITE$(0)=CHR$(&H60)+CHR$(&HF0)+CHR$(&HF0)+CHR$(&H60)+STRING$(4,0):
	defb 028h,00ch,0f0h,000h,029h,0f1h,0ffh,096h,028h,00ch,060h,000h,029h,0f1h,0e3h,028h,015h,02ch,011h,029h,03ah	;9640
	defb 0c7h,024h,028h,012h,029h,0efh,0ffh,096h,028h,012h,029h,0f1h,0ffh,096h,028h,014h,029h,0f1h,0ffh,096h,028h,018h,029h,0f1h	;9655   SPRITE$(1)=CHR$(1)+CHR$(3)+CHR$(7)+CHR$(15)+CHR$(31)+STRING$(3,3):
	defb 0ffh,096h,028h,00fh,00fh,029h,0f1h,0ffh,096h,028h,00fh,01fh,029h,0f1h,0e3h,028h,014h,02ch,014h,029h,03ah	;966d
	defb 08eh	;9682   RETURN
	defb 000h	;9683
l1010_fin:

musica_final:
; La del final de la partida, a tres voces
l1020:
	defw l1020_fin,1020		;9684   1020
	defb 050h,031h,024h,0efh,022h,074h,031h,031h,030h,06fh,033h,06ch,038h,073h,039h,06dh,031h,036h,030h,030h,030h,076h,031h,032h	;9688   P1$="t110o3l8s9m16000v12r4o2gbo3dgdo2bgbo2df+ao3do2af+df+o2gbo3dgdo2bgbo3cego4co3geceo2gbo3dgdo2bgbo2df+ao3do2af+eg o2cego3co2df+ao3do2bgdbg4"
	defb 072h,034h,06fh,032h,067h,062h,06fh,033h,064h,067h,064h,06fh,032h,062h,067h,062h,06fh,032h,064h,066h,02bh,061h,06fh,033h	;96a0
	defb 064h,06fh,032h,061h,066h,02bh,064h,066h,02bh,06fh,032h,067h,062h,06fh,033h,064h,067h,064h,06fh,032h,062h,067h,062h,06fh	;96b8
	defb 033h,063h,065h,067h,06fh,034h,063h,06fh,033h,067h,065h,063h,065h,06fh,032h,067h,062h,06fh,033h,064h,067h,064h,06fh,032h	;96d0
	defb 062h,067h,062h,06fh,032h,064h,066h,02bh,061h,06fh,033h,064h,06fh,032h,061h,066h,02bh,065h,067h,020h,06fh,032h,063h,065h	;96e8
	defb 067h,06fh,033h,063h,06fh,032h,064h,066h,02bh,061h,06fh,033h,064h,06fh,032h,062h,067h,064h,062h,067h,034h,022h	;9700
	defb 000h	;9716
l1020_fin:
; La del final de la partida, a tres voces
l1030:
	defw l1030_fin,1030		;9717   1030
	defb 0c1h,022h,074h,031h,031h,030h,06fh,034h,06ch,034h,073h,039h,06dh,038h,030h,030h,030h,064h,067h,02eh,067h,038h,067h,062h	;971b   PLAY"t110o4l4s9m8000dg.g8gba.g8abggbo5de2r4ed.o4b8bga.g8abg.e8edg2r4","t110o3l4s9m8000do3g.g8go3gd .d8d dgggbo4c2r4co3b.g8ggd.d8dec.c8cd4g2",P1$:
	defb 061h,02eh,067h,038h,061h,062h,067h,067h,062h,06fh,035h,064h,065h,032h,072h,034h,065h,064h,02eh,06fh,034h,062h,038h,062h	;9733
	defb 067h,061h,02eh,067h,038h,061h,062h,067h,02eh,065h,038h,065h,064h,067h,032h,072h,034h,022h,02ch,022h,074h,031h,031h,030h	;974b
	defb 06fh,033h,06ch,034h,073h,039h,06dh,038h,030h,030h,030h,064h,06fh,033h,067h,02eh,067h,038h,067h,06fh,033h,067h,064h,020h	;9763
	defb 02eh,064h,038h,064h,020h,064h,067h,067h,067h,062h,06fh,034h,063h,032h,072h,034h,063h,06fh,033h,062h,02eh,067h,038h,067h	;977b
	defb 067h,064h,02eh,064h,038h,064h,065h,063h,02eh,063h,038h,063h,064h,034h,067h,032h,022h,02ch,050h,031h,024h,03ah	;9793
	defb 089h,020h,00dh,02eh,099h	;97a9   GOTO 1080
	defb 000h	;97ae
l1030_fin:

musica_record:
; La del record
l1040:
	defw l1040_fin,1040		;97af   1040
	defb 0c1h,022h,076h,031h,033h,074h,031h,032h,030h,06fh,034h,06ch,038h,061h,061h,061h,023h,06fh,035h,063h,063h,06fh,034h,061h	;97b3   PLAY"v13t120o4l8aaa#o5cco4a#agffgaa.g16gr8aaa#o5cco4a#agffgag.f16fr8","v13t120o4l8ffgaagfeffeff.e16er8ffgaagfeffefe.f16fr8","v13":
	defb 023h,061h,067h,066h,066h,067h,061h,061h,02eh,067h,031h,036h,067h,072h,038h,061h,061h,061h,023h,06fh,035h,063h,063h,06fh	;97cb
	defb 034h,061h,023h,061h,067h,066h,066h,067h,061h,067h,02eh,066h,031h,036h,066h,072h,038h,022h,02ch,022h,076h,031h,033h,074h	;97e3
	defb 031h,032h,030h,06fh,034h,06ch,038h,066h,066h,067h,061h,061h,067h,066h,065h,066h,066h,065h,066h,066h,02eh,065h,031h,036h	;97fb
	defb 065h,072h,038h,066h,066h,067h,061h,061h,067h,066h,065h,066h,066h,065h,066h,065h,02eh,066h,031h,036h,066h,072h,038h,022h	;9813
	defb 02ch,022h,076h,031h,033h,022h,03ah	;982b
	defb 089h,020h,00dh,02eh,099h	;9832   GOTO 1080
	defb 000h	;9837
l1040_fin:

musica_pelota_perdida:
; Dos escalas hacia abajo, rapidisimas
l1050:
	defw l1050_fin,1050		;9838   1050
	defb 0c1h,020h,022h,074h,032h,035h,035h,06fh,036h,06ch,036h,034h,073h,031h,062h,061h,067h,066h,065h,064h,063h,06fh,035h,062h	;983c   PLAY "t255o6l64s1bagfedco5bagfedc":
	defb 061h,067h,066h,065h,064h,063h,022h,03ah	;9854
	defb 089h,020h,00dh,02eh,099h	;985c   GOTO 1080
	defb 000h	;9861
l1050_fin:

musica_cuadro_limpio:
; La del cuadro limpio
l1060:
	defw l1060_fin,1060		;9862   1060
	defb 0c1h,022h,074h,039h,030h,06fh,035h,06ch,031h,036h,073h,031h,063h,064h,065h,066h,067h,038h,067h,038h,06fh,036h,063h,034h	;9866   PLAY"t90o5l16s1cdefg8g8o6c4o5a4g4e4dcdec8r8","t90o5l16s1co4bo5cde8d8e4f4e4c4o4g8g8o5c8r8":
	defb 06fh,035h,061h,034h,067h,034h,065h,034h,064h,063h,064h,065h,063h,038h,072h,038h,022h,02ch,022h,074h,039h,030h,06fh,035h	;987e
	defb 06ch,031h,036h,073h,031h,063h,06fh,034h,062h,06fh,035h,063h,064h,065h,038h,064h,038h,065h,034h,066h,034h,065h,034h,063h	;9896
	defb 034h,06fh,034h,067h,038h,067h,038h,06fh,035h,063h,038h,072h,038h,022h,03ah	;98ae
	defb 089h,020h,00eh,038h,004h	;98bd   GOTO 1080
	defb 000h	;98c2
l1060_fin:

musica_empezar:
; La del principio
l1070:
	defw l1070_fin,1070		;98c3   1070
	defb 0c1h,020h,022h,074h,032h,030h,030h,06fh,034h,06ch,031h,036h,073h,039h,06dh,033h,030h,030h,030h,063h,038h,066h,034h,067h	;98c7   PLAY "t200o4l16s9m3000c8f4ga#ago5c8c8cdo4aa#g8g8ga#agfo5fedco4a#agf4ga#ago5c8c8cdo4aa#g8g8ga#agfo5co4gaf8"
	defb 061h,023h,061h,067h,06fh,035h,063h,038h,063h,038h,063h,064h,06fh,034h,061h,061h,023h,067h,038h,067h,038h,067h,061h,023h	;98df
	defb 061h,067h,066h,06fh,035h,066h,065h,064h,063h,06fh,034h,061h,023h,061h,067h,066h,034h,067h,061h,023h,061h,067h,06fh,035h	;98f7
	defb 063h,038h,063h,038h,063h,064h,06fh,034h,061h,061h,023h,067h,038h,067h,038h,067h,061h,023h,061h,067h,066h,06fh,035h,063h	;990f
	defb 06fh,034h,067h,061h,066h,038h,022h	;9927
	defb 000h	;992e
l1070_fin:
; Espera a que acabe la musica
l1080:
	defw l1080_fin,1080		;992f   1080
	defb 08bh,020h,0c1h,028h,011h,029h,020h,0dah	;9933   IF PLAY(0) THEN
	defb 020h,00dh,02eh,099h,020h	;993b    1080 
	defb 03ah,0a1h,020h,08eh	;9940   ELSE RETURN
	defb 000h	;9944
l1080_fin:

pide_orden:
; Lee lo que se escribe, letra a letra, hasta RETURN. Diez letras como mucho
l1090:
	defw l1090_fin,1090		;9945   1090
	defb 041h,024h,0efh,022h,022h	;9949   A$=""
	defb 000h	;994e
l1090_fin:
; Lee lo que se escribe, letra a letra, hasta RETURN. Diez letras como mucho
l1100:
	defw l1100_fin,1100		;994f   1100
	defb 042h,024h,0efh,0ech,03ah	;9953   B$=INKEY$:
	defb 08bh,020h,042h,024h,0efh,022h,022h,020h,0dah	;9958   IF B$="" THEN
	defb 020h,00dh,04eh,099h,020h	;9961    1100 
	defb 03ah,0a1h,020h,08bh,020h,042h,024h,0efh,0ffh,096h,028h,00fh,00dh,029h,020h,0dah	;9966   ELSE IF B$=CHR$(13) THEN
	defb 020h,091h,03ah	;9976    PRINT:
	defb 08eh,020h	;9979   RETURN 
	defb 03ah,0a1h,020h,08bh,020h,028h,042h,024h,0efh,0ffh,096h,028h,019h,029h,0f7h,042h,024h,0efh,0ffh,096h,028h,00fh,07fh,029h	;997b   ELSE IF (B$=CHR$(8)ORB$=CHR$(127))ANDLEN(A$)>0 THEN
	defb 029h,0f6h,0ffh,092h,028h,041h,024h,029h,0eeh,011h,020h,0dah	;9993
	defb 020h,041h,024h,0efh,0ffh,081h,028h,041h,024h,02ch,0ffh,092h,028h,041h,024h,029h,0f2h,012h,029h,03ah	;999f    A$=LEFT$(A$,LEN(A$)-1):
	defb 091h,0ffh,096h,028h,00fh,07fh,029h,03bh,020h	;99b3   PRINTCHR$(127); 
	defb 03ah,0a1h,020h,08bh,020h,0ffh,095h,028h,042h,024h,029h,0eeh,00fh,01fh,0f6h,042h,024h,0f0h,0eeh,0ffh,096h,028h,00fh,07fh	;99bc   ELSE IF ASC(B$)>31ANDB$<>CHR$(127)ANDLEN(A$)<10 THEN
	defb 029h,0f6h,0ffh,092h,028h,041h,024h,029h,0f0h,00fh,00ah,020h,0dah	;99d4
	defb 020h,041h,024h,0efh,041h,024h,0f1h,042h,024h,03ah	;99e1    A$=A$+B$:
	defb 091h,042h,024h,03bh	;99eb   PRINTB$;
	defb 000h	;99ef
l1100_fin:
; Lee lo que se escribe, letra a letra, hasta RETURN. Diez letras como mucho
l1110:
	defw l1110_fin,1110		;99f0   1110
	defb 089h,020h,00dh,04eh,099h	;99f4   GOTO 1100
	defb 000h	;99f9
l1110_fin:

una_espera:
; Un rato
l1120:
	defw l1120_fin,1120		;99fa   1120
	defb 082h,020h,049h,0efh,011h,020h,0d9h,020h,01ch,0eeh,002h,03ah	;99fe   FOR I=0 TO 750:
	defb 083h,03ah	;9a0a   NEXT:
	defb 08eh	;9a0c   RETURN
	defb 000h	;9a0d
l1120_fin:
; Si falla la cinta, "Load miss" y sigue
l1130:
	defw l1130_fin,1130		;9a0e   1130
	defb 08bh,020h,0e2h,0efh,00fh,013h,020h,0f6h,020h,0e1h,0efh,00eh,0a2h,003h,020h,0dah	;9a12   IF ERR=19 AND ERL=930 THEN
	defb 020h,091h,022h,04ch,06fh,061h,064h,020h,06dh,069h,073h,073h,022h,03ah	;9a22    PRINT"Load miss":
	defb 0a7h,083h	;9a30   RESUMENEXT
	defb 000h	;9a32
l1130_fin:
; Si falla otra cosa, lo intenta otra vez
l1140:
	defw l1140_fin,1140		;9a33   1140
	defb 0a7h	;9a37   RESUME
	defb 000h	;9a38
l1140_fin:

; No hay mas lineas
	defw 00000h		;9a39

; ----------------------------------------------------------------------
; DATOS hueco_1: Restos de memoria y relleno. No lo lee nadie
;   0x9a3b..0xae20  (5093 bytes)
DATA_hueco_1:
	defb 000h,008h,049h,000h,042h,027h,000h,000h,000h,000h,000h,000h,008h,046h,032h,041h	; 9a3b  ..I.B'.......F2A
	defb 010h,000h,000h,000h,000h,000h,000h,008h,050h,041h,000h,000h,000h,000h,000h,000h	; 9a4b  ........PA......
	defb 000h,000h,008h,04ch,000h,042h,014h,000h,000h,000h,000h,000h,000h,008h,041h,044h	; 9a5b  ...L.B........AD
	defb 0c4h,061h,028h,000h,000h,000h,000h,000h,008h,041h,000h,000h,000h,000h,000h,000h	; 9a6b  .a(......A......
	defb 000h,000h,000h,008h,058h,000h,041h,030h,000h,000h,000h,000h,000h,000h,008h,059h	; 9a7b  ....X.A0.......Y
	defb 000h,042h,021h,000h,000h,000h,000h,000h,000h,008h,042h,041h,041h,020h,000h,000h	; 9a8b  .B!.......BAA ..
	defb 000h,000h,000h,000h,008h,050h,044h,043h,011h,020h,000h,000h,000h,000h,000h,008h	; 9a9b  .....PDC. ......
	defb 046h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,046h,031h,041h,020h,000h	; 9aab  F..........F1A .
	defb 000h,000h,000h,000h,000h,008h,046h,030h,000h,000h,000h,000h,000h,000h,000h,000h	; 9abb  ......F0........
	defb 008h,046h,039h,041h,010h,000h,000h,000h,000h,000h,000h,008h,058h,050h,042h,013h	; 9acb  .F9A........XPB.
	defb 000h,000h,000h,000h,000h,000h,008h,053h,043h,042h,029h,000h,000h,000h,000h,000h	; 9adb  .......SCB).....
	defb 000h,008h,048h,049h,042h,083h,000h,000h,000h,000h,000h,000h,003h,041h,000h,001h	; 9aeb  ..HIB........A..
	defb 0e6h,0edh,003h,042h,000h,001h,0e7h,0edh,008h,04bh,000h,000h,000h,000h,000h,000h	; 9afb  ...B.....K......
	defb 000h,000h,000h,008h,04ah,000h,041h,070h,000h,000h,000h,000h,000h,000h,008h,04eh	; 9b0b  ....J.Ap.......N
	defb 000h,042h,022h,000h,000h,000h,000h,000h,000h,003h,050h,031h,088h,08dh,096h,0ffh	; 9b1b  .B".......P1....
	defb 000h,007h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bdb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9beb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9bfb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9c3b  ...........A....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9c4b  ...........A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9c5b  ...A.......A....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9c6b  ...........A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c7b  ...A............
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9c8b  ...A.......A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9c9b  ...A............
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9cab  ...A.......A....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9cbb  ...........A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9ccb  ...A.......A....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9cdb  ...........A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9ceb  ...A.......A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9cfb  ...A.......A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,041h,010h,000h,000h,000h	; 9d0b  ...A.......A....
	defb 000h,000h,000h,041h,010h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d1b  ...A............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9d9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9dcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9ddb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9deb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,0ffh,000h	; 9dfb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e0b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9e1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e2b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9e3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e4b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9e5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e6b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9e7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9e8b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9e9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9eab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9ebb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9ecb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9edb  ................
	defb 0ffh,000h,0ffh,001h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9eeb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9efb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f0b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9f1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f2b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9f3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f4b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9f5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f6b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9f7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9f8b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9f9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9fab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9fbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9fcb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9fdb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; 9feb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; 9ffb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a00b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a01b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a02b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a03b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a04b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a05b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a06b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a07b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a08b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a09b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a0ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a0bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a0cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a0db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a0eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a0fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a10b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a11b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a12b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a13b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a14b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a15b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a16b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a17b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a18b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a19b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a1ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a1bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a1cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a1db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a1eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a1fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a20b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a21b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a22b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a23b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a24b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a25b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a26b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a27b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a28b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a29b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a2ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a2bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a2cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a2db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a2eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a2fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a30b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a31b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a32b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,0ffh,0ffh,000h	; a33b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a34b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a35b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a36b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a37b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a38b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a39b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a3ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a3bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a3cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a3db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a3eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a3fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a40b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a41b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a42b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a43b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a44b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a45b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a46b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a47b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a48b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a49b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a4ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a4bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a4cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a4db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a4eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a4fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a50b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a51b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a52b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a53b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a54b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a55b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a56b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a57b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a58b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a59b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a5ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a5cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a5eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a5fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a60b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a61b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a62b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a63b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a64b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a65b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a66b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a67b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a68b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a69b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a6ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a6bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a6cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a6db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a6eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a6fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a70b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a71b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a72b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a73b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a74b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a75b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a76b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a77b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a78b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a79b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a7ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a7bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a7cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a7db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a7eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a7fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a80b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a81b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a82b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a83b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a84b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a85b  ................
	defb 07fh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a86b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a87b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a88b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a89b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a8ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a8bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a8cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a8db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a8eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a8fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a90b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a91b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a92b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a93b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a94b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a95b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a96b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a97b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a98b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a99b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a9ab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0dfh,000h,0ffh,000h	; a9bb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a9cb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a9db  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; a9eb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; a9fb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aa0b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aa1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aa2b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aa3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aa4b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aa5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aa6b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aa7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aa8b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aa9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aaab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aabb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aacb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aadb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aaeb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; aafb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ab0b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ab1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ab2b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ab3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ab4b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ab5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ab6b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ab7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ab8b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ab9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; abab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; abbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; abcb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; abdb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; abeb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; abfb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ac0b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ac1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ac2b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ac3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ac4b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ac5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ac6b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ac7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ac8b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ac9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; acab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; acbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; accb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; acdb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; aceb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,001h	; acfb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ad0b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ad1b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ad2b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ad3b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ad4b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ad5b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ad6b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ad7b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ad8b  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ad9b  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; adab  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; adbb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; adcb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,004h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; addb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; adeb  ................
	defb 000h,0ffh,000h,0ffh,000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; adfb  ................
	defb 0ffh,000h,0ffh,000h,0ffh,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ae0b  ................
	defb 000h,0ffh,000h,0ffh,000h	; ae1b

; ----------------------------------------------------------------------
; DATOS firma: "ASCII-MSX" y siete bytes: una marca que no lee nadie
;   0xae20..0xae30  (16 bytes)
DATA_firma:
	defb 041h,053h,043h,049h,049h,02dh,04dh,053h,058h,011h,059h,002h,000h,002h,000h,030h	; ae20  ASCII-MSX.Y....0

; ----------------------------------------------------------------------
; DATOS hueco_2: Relleno
;   0xae30..0xae50  (32 bytes)
DATA_hueco_2:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ae30  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ae40  ................

; ======================================================================
; CODIGO 0xae50..0xae73  (35 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO =====
; ----------------------------------------------------------------------
pitido:		; Un tono en la voz A, hasta que alguien lo calle
	ld a,007h		;ae50   ; que voces suenan
	call 00096h		;ae52   ; BIOS RDPSG - Reads value from PSG-register
	and 0c0h		;ae55   ; los puertos del joystick, como estaban
	nop			;ae57   ; un hueco: aqui hubo otra instruccion
	or 038h		;ae58   ; solo tonos
	ld e,a			;ae5a   ; vuelve al registro 7
	ld a,007h		;ae5b   ; que voces suenan, y cual lleva ruido
	call 00093h		;ae5d   ; BIOS WRTPSG - Writes data to PSG-register
	xor a			;ae60   ; el tono, parte fina
	ld e,028h		;ae61
	call 00093h		;ae63   ; BIOS WRTPSG - Writes data to PSG-register
	inc a			;ae66   ; y la parte gruesa
	ld e,000h		;ae67
	call 00093h		;ae69   ; BIOS WRTPSG - Writes data to PSG-register
	ld a,008h		;ae6c   ; el volumen de la voz A
	ld e,00fh		;ae6e   ; al maximo
	jp 00093h		;ae70   ; BIOS WRTPSG - Writes data to PSG-register

; ----------------------------------------------------------------------
; DATOS hueco_3: Relleno entre dos parches
;   0xae73..0xae80  (13 bytes)
DATA_hueco_3:
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; ae73  .............

; ======================================================================
; CODIGO 0xae80..0xae86  (6 bytes)
; ======================================================================


pitido_corto:		; El de la raqueta
	call pitido		;ae80
	jp espera_y_calla		;ae83

; ----------------------------------------------------------------------
; DATOS hueco_4: Relleno entre dos parches
;   0xae86..0xae8f  (9 bytes)
DATA_hueco_4:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ae86  .........

; ======================================================================
; CODIGO 0xae8f..0xaea6  (23 bytes)
; ======================================================================


espera_y_calla:
	ld b,000h		;ae8f   ; 256 vueltas
L_AE91:
	djnz L_AE91		;ae91
L_AE93:
	djnz L_AE93		;ae93   ; otras 256
L_AE95:
	djnz L_AE95		;ae95   ; otras 256
L_AE97:
	djnz L_AE97		;ae97   ; y otras 256
	ld a,008h		;ae99   ; el volumen de la voz A
	ld e,000h		;ae9b   ; a cero
	jp 00093h		;ae9d   ; BIOS WRTPSG - Writes data to PSG-register
calla_y_pon_puntos:		; El final del pitido de un ladrillo
	call espera_y_calla		;aea0
	jp pon_puntos		;aea3

; ----------------------------------------------------------------------
; DATOS resto_pitido: Relleno y restos de una version anterior del pitido. No
;   los ejecuta nadie
;   0xaea6..0xaed8  (50 bytes)
DATA_resto_pitido:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0cdh,093h,000h,0c3h,090h,000h	; aea6  ................
	defb 000h,0afh,01eh,028h,0cdh,093h,000h,03ch,01eh,000h,0cdh,093h,000h,03eh,008h,01eh	; aeb6  ...(...<.....>..
	defb 00fh,0c3h,093h,000h,006h,000h,010h,0feh,010h,0feh,03eh,008h,01eh,000h,0c3h,093h	; aec6  ..........>.....
	defb 000h,093h	; aed6

; ======================================================================
; CODIGO 0xaed8..0xaeec  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA RAQUETA =====
; ----------------------------------------------------------------------
raqueta_sin_salirse:		; A, la columna: si se sale por la derecha, la arrima
	ld b,a			;aed8
	ld a,(0e814h)		;aed9   ; la raqueta: cuantas casillas mide
	ld c,a			;aedc
	add a,b			;aedd
	cp 012h		;aede   ; 18: la pared de la derecha
	jp c,pon_raqueta		;aee0
	ld a,011h		;aee3   ; lo mas a la derecha que cabe
	sub c			;aee5
	ld (0e812h),a		;aee6   ; la raqueta: columna
	jp pon_raqueta		;aee9

; ----------------------------------------------------------------------
; DATOS hueco_5: Relleno entre dos parches
;   0xaeec..0xaef0  (4 bytes)
DATA_hueco_5:
	defb 0ffh,000h,0ffh,000h	; aeec

; ======================================================================
; CODIGO 0xaef0..0xaf3d  (77 bytes)
; ======================================================================


mira_quien_empieza:		; En la demostracion, busca un boton apretado
	ld a,(0e800h)		;aef0   ; con que se juega: 0 teclado, 1 y 2 joysticks, 3 y 4 paddles
	cp 003h		;aef3   ; con paddle solo vale el espacio
	jp nc,demostracion		;aef5
	ld a,001h		;aef8   ; el del joystick 1
	call 000d8h		;aefa   ; BIOS GTTRIG - Returns current trigger status
	jp mira_joystick		;aefd
mueve_raqueta:
	ld a,(0e800h)		;af00   ; con que se juega: 0 teclado, 1 y 2 joysticks, 3 y 4 paddles
	cp 003h		;af03
	jp c,raqueta_con_palanca		;af05   ; teclado o joystick
	jr nz,$+5		;af08   ; salta al medio de la instruccion de AF0C, donde los mismos bytes dicen LD A,2: el paddle 2
	ld a,001h		;af0a   ; el paddle 1
	ld bc,0023eh		;af0c   ; 3Eh, 02h: visto desde AF0D es LD A,2
	call 000deh		;af0f   ; BIOS GTPDL - Returns current value of paddle
	push af			;af12   ; lee el paddle
	neg		;af13   ; leerlo tarda mas cuanto mas girado: espera lo que falta, para ir siempre igual de deprisa
	ld b,a			;af15
iguala_el_paddle:
	nop			;af16
	nop			;af17
	nop			;af18
	nop			;af19
	nop			;af1a
	djnz iguala_el_paddle		;af1b   ; hasta completar
	pop af			;af1d
	ld h,000h		;af1e
	ld l,a			;af20
	ld bc,00012h		;af21   ; entre 18: de 0 a 14
	call divide		;af24
	cp 00eh		;af27   ; el 14
	jr nz,pon_raqueta_del_paddle		;af29
	dec a			;af2b   ; se queda en 13
pon_raqueta_del_paddle:
	ld b,a			;af2c
	ld a,003h		;af2d   ; la primera columna del campo es la 3
	add a,b			;af2f
	ld b,a			;af30
	ld a,(0e812h)		;af31   ; la raqueta: columna
	cp b			;af34   ; no se ha movido
	ret z			;af35
	ld a,b			;af36
	ld (0e812h),a		;af37   ; la raqueta: columna
	jp raqueta_sin_salirse		;af3a

; ----------------------------------------------------------------------
; DATOS hueco_6: Relleno entre dos parches
;   0xaf3d..0xaf41  (4 bytes)
DATA_hueco_6:
	defb 000h,0ffh,000h,0ffh	; af3d

; ======================================================================
; CODIGO 0xaf41..0xafb6  (117 bytes)
; ======================================================================


raqueta_de_la_demo:		; La demostracion sigue la pelota
	ld a,(0e811h)		;af41   ; la pelota: columna
	sra a		;af44   ; la columna de la pelota, de puntos a casillas
	sra a		;af46
	sra a		;af48
	ld b,a			;af4a
	ld a,(0e812h)		;af4b   ; la raqueta: columna
	cp b			;af4e   ; ya esta debajo
	ret z			;af4f
	ld c,a			;af50
	call azar		;af51   ; una tirada
	and 003h		;af54   ; una de cada cuatro veces
	ret z			;af56   ; se despista y no se mueve
	ld a,c			;af57
	cp b			;af58   ; ¿a que lado queda la pelota?
	jr c,demo_a_la_derecha		;af59   ; un paso a la izquierda
	dec a			;af5b
	jr demo_pon_raqueta		;af5c
demo_a_la_derecha:
	inc a			;af5e   ; un paso a la derecha
	ld b,a			;af5f
	ld a,(0e814h)		;af60   ; la raqueta: cuantas casillas mide
	add a,b			;af63
	cp 012h		;af64   ; la pared
	ret nc			;af66
	ld a,b			;af67
demo_pon_raqueta:
	ld (0e812h),a		;af68   ; la raqueta: columna
	jp pon_raqueta		;af6b

; ----------------------------------------------------------------------
; ===== LA DEMOSTRACION =====
; ----------------------------------------------------------------------
demostracion:		; USR9: juega sola hasta que se pierde la pelota, se limpia el cuadro o alguien pulsa
	ld a,(0e804h)		;af6e   ; vueltas que faltan para el siguiente paso de la pelota
	dec a			;af71   ; ¿toca mover la pelota?
	jr nz,demo_la_raqueta		;af72
	call paso_de_la_pelota		;af74   ; un paso
	ld a,(0e801h)		;af77   ; como va: 1 en juego, 0 pelota perdida, 0FFh cuadro limpio
	or a			;af7a
	ret z			;af7b   ; pelota perdida
	inc a			;af7c
	ret z			;af7d   ; cuadro limpio
	call cuanto_espera_en_la_demo		;af7e   ; cuanto falta para el siguiente
demo_la_raqueta:
	ld (0e804h),a		;af81   ; vueltas que faltan para el siguiente paso de la pelota
	ld a,(0e805h)		;af84   ; vueltas que faltan para mirar la raqueta
	dec a			;af87   ; ¿toca mover la raqueta?
	jr nz,demo_espera		;af88
	call raqueta_de_la_demo		;af8a
	ld a,028h		;af8d   ; cuarenta vueltas hasta la proxima
demo_espera:
	ld (0e805h),a		;af8f   ; vueltas que faltan para mirar la raqueta
	ld hl,(0e820h)		;af92   ; la espera de cada vuelta: la velocidad elegida
demo_espera_2:
	dec hl			;af95
	ld a,h			;af96
	or l			;af97   ; hasta cero
	jr nz,demo_espera_2		;af98
	call 000d8h		;af9a   ; BIOS GTTRIG - Returns current trigger status | el espacio
	or a			;af9d
	ld a,001h		;af9e   ; 1: ha sido el espacio
	jr nz,alguien_ha_pulsado		;afa0
	jp mira_quien_empieza		;afa2
mira_joystick:
	or a			;afa5
	ld a,002h		;afa6   ; 2: el joystick 1
	jr nz,alguien_ha_pulsado		;afa8
	call 000d8h		;afaa   ; BIOS GTTRIG - Returns current trigger status | el joystick 2
	or a			;afad
	jr z,demostracion		;afae
	ld a,003h		;afb0   ; 3
alguien_ha_pulsado:
	ld (0e801h),a		;afb2   ; como va: 1 en juego, 0 pelota perdida, 0FFh cuadro limpio
	ret			;afb5

; ----------------------------------------------------------------------
; DATOS resto_suelto: Un OR A que sobro de un parche
;   0xafb6..0xafb7  (1 bytes)
DATA_resto_suelto:
	defb 0b7h	; afb6

; ======================================================================
; CODIGO 0xafb7..0xaffc  (69 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA PELOTA =====
; ----------------------------------------------------------------------
cuanto_espera_la_pelota:
	ld a,(0e802h)		;afb7   ; hacia donde va la pelota
	and 00ch		;afba   ; ¿va en diagonal?
	ld a,(0e803h)		;afbc   ; vueltas entre paso y paso de la pelota
	ret nz			;afbf   ; si no, tal cual
	sla a		;afc0   ; por cuatro
	sla a		;afc2
	ld h,000h		;afc4
	ld l,a			;afc6
	ld bc,00003h		;afc7   ; entre tres: en diagonal avanza mas a cada paso, y asi va igual de deprisa
	call divide		;afca
	ret			;afcd
mira_si_es_ladrillo:		; B, el caracter que ha tocado
	ld a,080h		;afce   ; de 80h para abajo no es un ladrillo
	sub b			;afd0
	jp nc,sitio_libre		;afd1
	ld hl,(0e81eh)		;afd4   ; la casilla que ha tocado la pelota
	jp rompe_ladrillo		;afd7
pon_raqueta_y_vuelve:
	push hl			;afda
	call pon_raqueta		;afdb
	pop hl			;afde
	ret			;afdf
no_te_salgas:		; Si la pelota esta en el borde, que vaya hacia dentro
	ld hl,(0e810h)		;afe0   ; la pelota: linea, y encima la columna
	ld a,(0e802h)		;afe3   ; hacia donde va la pelota
	ld b,a			;afe6
	ld a,018h		;afe7   ; el borde izquierdo
	cp h			;afe9
	jr nz,borde_derecho		;afea
	ld a,00dh		;afec   ; hacia la derecha
	and b			;afee
guarda_direccion:
	ld (0e802h),a		;afef   ; hacia donde va la pelota
	ret			;aff2
borde_derecho:
	ld a,084h		;aff3   ; el borde derecho
	cp h			;aff5
	ret nz			;aff6
	ld a,002h		;aff7   ; hacia la izquierda
	or b			;aff9
	jr guarda_direccion		;affa

; ----------------------------------------------------------------------
; DATOS hueco_7: Relleno
;   0xaffc..0xb000  (4 bytes)
DATA_hueco_7:
	defb 0ffh,000h,0ffh,000h	; affc

; ======================================================================
; CODIGO 0xb000..0xb05b  (91 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== CARGAR LA PANTALLA =====
; ----------------------------------------------------------------------
carga_pantalla:		; USR0: el campo, las letras, los ladrillos y los colores
	ld hl,0b05bh		;b000   ; el campo ya dibujado
	ld de,(0e808h)		;b003   ; donde estan las casillas en la VRAM
	ld bc,00300h		;b007   ; 24 filas de 32 casillas
	call 0005ch		;b00a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,(0e80ah)		;b00d   ; donde estan los dibujos de los caracteres en la VRAM
	push hl			;b010
	push hl			;b011
	ld de,003b0h		;b012   ; desde el caracter 76h
	add hl,de			;b015
	ex de,hl			;b016
	ld hl,0b35bh		;b017   ; la raqueta, la pared y el techo
	ld bc,00020h		;b01a   ; cuatro caracteres
	call 0005ch		;b01d   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;b020
	ld de,00400h		;b021   ; desde el caracter 80h
	add hl,de			;b024
	ex de,hl			;b025
	ld hl,0b37bh		;b026   ; los trozos de las cifras grandes y del titulo
	ld bc,00200h		;b029   ; 64 caracteres
	call 0005ch		;b02c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;b02f
	ld de,00600h		;b030   ; desde el caracter 0C0h
	add hl,de			;b033
	ld b,007h		;b034   ; siete colores de ladrillo
carga_un_ladrillo:
	push bc			;b036
	push hl			;b037
	ex de,hl			;b038
	ld hl,0b57bh		;b039   ; las dos mitades del ladrillo
	ld bc,00010h		;b03c   ; dos caracteres, siempre los mismos
	call 0005ch		;b03f   ; BIOS LDIRVM - Block transfers to VRAM from memory
	pop hl			;b042
	ld de,00040h		;b043   ; ocho caracteres mas alla: otro color
	add hl,de			;b046
	pop bc			;b047
	djnz carga_un_ladrillo		;b048   ; los siete
	ld hl,(0e80ch)		;b04a   ; donde estan los colores en la VRAM
	ld de,0000eh		;b04d   ; desde el caracter 70h
	add hl,de			;b050
	ex de,hl			;b051
	ld hl,0b58bh		;b052   ; los colores
	ld bc,00012h		;b055   ; dieciocho grupos de ocho
	jp 0005ch		;b058   ; BIOS LDIRVM - Block transfers to VRAM from memory

; ----------------------------------------------------------------------
; DATOS campo: La pantalla entera, casilla a casilla: las paredes, el techo y
;   los letreros de la derecha
;   0xb05b..0xb35b  (768 bytes)
DATA_campo:
	defb 000h,000h,079h,079h,079h,079h,079h,079h,079h,079h,079h,079h,079h,079h,079h,079h	; b05b  ..yyyyyyyyyyyyyy
	defb 079h,079h,000h,080h,081h,084h,086h,084h,088h,08ah,08ch,08eh,090h,000h,000h,000h	; b06b  yy..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b07b  ..x.............
	defb 000h,078h,000h,082h,083h,085h,087h,085h,089h,08bh,08dh,08fh,091h,000h,000h,000h	; b08b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b09b  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0ab  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0bb  ..x.............
	defb 000h,078h,000h,084h,088h,084h,088h,084h,088h,084h,088h,084h,088h,084h,088h,000h	; b0cb  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0db  ..x.............
	defb 000h,078h,000h,085h,089h,085h,089h,085h,089h,085h,089h,085h,089h,085h,089h,000h	; b0eb  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b0fb  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b10b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b11b  ..x.............
	defb 000h,078h,000h,092h,094h,096h,084h,086h,092h,094h,000h,000h,000h,000h,000h,000h	; b12b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b13b  ..x.............
	defb 000h,078h,000h,093h,095h,097h,085h,098h,093h,095h,000h,000h,000h,000h,000h,000h	; b14b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b15b  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b16b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b17b  ..x.............
	defb 000h,078h,000h,084h,088h,084h,088h,084h,088h,084h,088h,084h,088h,084h,088h,000h	; b18b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b19b  ..x.............
	defb 000h,078h,000h,085h,089h,085h,089h,085h,089h,085h,089h,085h,089h,085h,089h,000h	; b1ab  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1bb  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1cb  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1db  ..x.............
	defb 000h,078h,000h,08eh,099h,09ah,09bh,09eh,000h,09eh,000h,000h,000h,000h,000h,000h	; b1eb  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b1fb  ..x.............
	defb 000h,078h,000h,08fh,083h,09ch,09dh,09fh,0a0h,09fh,0a0h,000h,000h,000h,000h,000h	; b20b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b21b  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b22b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b23b  ..x.............
	defb 000h,078h,000h,0b9h,0bah,0b9h,0bah,0b9h,0bah,0b9h,0bah,000h,000h,000h,000h,000h	; b24b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b25b  ..x.............
	defb 000h,078h,000h,0bbh,0bch,0bbh,0bch,0bbh,0bch,0bbh,0bch,000h,000h,000h,000h,000h	; b26b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b27b  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b28b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b29b  ..x.............
	defb 000h,078h,000h,080h,081h,084h,086h,08eh,090h,0bdh,0beh,08eh,090h,000h,000h,000h	; b2ab  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2bb  ..x.............
	defb 000h,078h,000h,082h,083h,085h,087h,08fh,091h,0bfh,077h,08fh,091h,000h,000h,000h	; b2cb  .x........w.....
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2db  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2eb  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b2fb  ..x.............
	defb 000h,078h,000h,000h,000h,084h,088h,084h,088h,0a1h,0a2h,000h,000h,000h,000h,000h	; b30b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b31b  ..x.............
	defb 000h,078h,000h,000h,000h,085h,089h,085h,089h,0a3h,0a4h,000h,000h,000h,000h,000h	; b32b  .x..............
	defb 000h,000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33b  ..x.............
	defb 000h,078h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34b  .x..............

; ----------------------------------------------------------------------
; DATOS dibujos_campo: La raqueta, y las paredes y el techo
;   0xb35b..0xb37b  (32 bytes)
DATA_dibujos_campo:
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,08ch,0cch,0cch,06ch,03ch,03ch,01ch,000h	; b35b  ...........l<<..
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b36b  ................

; ----------------------------------------------------------------------
; DATOS dibujos_letras: Los trozos de las cifras grandes y de los letreros
;   0xb37b..0xb57b  (512 bytes)
DATA_dibujos_letras:
	defb 000h,00fh,01fh,038h,030h,030h,038h,01fh,000h,0f0h,0f8h,01ch,00ch,00ch,000h,0f0h	; b37b  ...8008.........
	defb 00fh,000h,030h,030h,038h,01fh,00fh,000h,0f8h,01ch,00ch,00ch,01ch,0f8h,0f0h,000h	; b38b  ..008...........
	defb 000h,00fh,01fh,038h,030h,030h,030h,030h,030h,030h,030h,030h,038h,01fh,00fh,000h	; b39b  ...8000000008...
	defb 000h,0f0h,0f8h,01ch,00ch,00ch,000h,000h,000h,000h,00ch,00ch,01ch,0f8h,0f0h,000h	; b3ab  ................
	defb 000h,0f0h,0f8h,01ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,00ch,01ch,0f8h,0f0h,000h	; b3bb  ................
	defb 000h,03fh,03fh,030h,030h,030h,030h,030h,03fh,03fh,030h,030h,030h,030h,030h,000h	; b3cb  .??00000??00000.
	defb 000h,0f0h,0f8h,01ch,00ch,00ch,00ch,01ch,0f8h,0f0h,0e0h,070h,038h,01ch,00ch,000h	; b3db  ...........p8...
	defb 000h,03fh,03fh,030h,030h,030h,030h,03fh,03fh,030h,030h,030h,030h,03fh,03fh,000h	; b3eb  .??0000??0000??.
	defb 000h,0fch,0fch,000h,000h,000h,000h,0c0h,0c0h,000h,000h,000h,000h,0fch,0fch,000h	; b3fb  ................
	defb 000h,030h,030h,030h,030h,030h,030h,03fh,03fh,030h,030h,030h,030h,030h,030h,000h	; b40b  .000000??000000.
	defb 000h,00ch,00ch,00ch,00ch,00ch,00ch,0fch,0fch,00ch,00ch,00ch,00ch,00ch,00ch,000h	; b41b  ................
	defb 000h,03ch,03ch,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,03ch,03ch,000h	; b42b  .<<..........<<.
	defb 000h,07ch,07ch,01ch,03ch,0fch,0ech,000h,000h,0f0h,0f8h,01ch,00ch,00ch,01ch,0f8h	; b43b  .||.<...........
	defb 000h,001h,003h,007h,00eh,01ch,038h,030h,000h,080h,0c0h,0e0h,070h,038h,01ch,00ch	; b44b  ......80....p8..
	defb 030h,03fh,03fh,030h,030h,030h,030h,000h,00ch,0fch,0fch,00ch,00ch,00ch,00ch,000h	; b45b  0??0000.........
	defb 000h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,030h,03fh,03fh,000h	; b46b  .000000000000??.
	defb 000h,000h,000h,000h,000h,0fch,0fch,000h,000h,001h,003h,007h,007h,001h,001h,001h	; b47b  ................
	defb 000h,080h,080h,080h,080h,080h,080h,080h,001h,001h,001h,001h,001h,007h,007h,000h	; b48b  ................
	defb 080h,080h,080h,080h,080h,0e0h,0e0h,000h,000h,00fh,01fh,038h,030h,030h,000h,000h	; b49b  ...........800..
	defb 00fh,01fh,038h,030h,030h,03fh,03fh,000h,0f8h,0f0h,000h,000h,000h,0fch,0fch,000h	; b4ab  ..800??.........
	defb 000h,000h,030h,030h,038h,01fh,00fh,000h,000h,001h,003h,007h,006h,00ch,01ch,018h	; b4bb  ..008...........
	defb 000h,0e0h,0e0h,060h,060h,060h,060h,060h,030h,03fh,03fh,000h,000h,000h,000h,000h	; b4cb  ...`````0??.....
	defb 060h,0fch,0fch,060h,060h,060h,060h,000h,000h,03fh,03fh,030h,030h,030h,03fh,03fh	; b4db  `..````..??000??
	defb 000h,0fch,0fch,000h,000h,000h,0f0h,0f8h,01ch,00ch,00ch,00ch,01ch,0f8h,0f0h,000h	; b4eb  ................
	defb 000h,00fh,01fh,038h,030h,030h,030h,03fh,03fh,038h,030h,030h,038h,01fh,00fh,000h	; b4fb  ...8000??8008...
	defb 000h,03fh,03fh,030h,030h,030h,000h,000h,000h,0fch,0fch,00ch,00ch,018h,018h,030h	; b50b  .??000.........0
	defb 000h,000h,000h,000h,000h,001h,001h,000h,030h,060h,060h,0c0h,0c0h,080h,080h,000h	; b51b  ........0``.....
	defb 01fh,038h,030h,030h,038h,01fh,00fh,000h,00fh,000h,000h,000h,000h,001h,001h,000h	; b52b  .8008...........
	defb 0f8h,030h,060h,060h,0c0h,080h,080h,000h,000h,007h,01fh,03fh,03fh,07fh,07fh,07fh	; b53b  .0``.......??...
	defb 000h,0e0h,0f8h,0dch,0ech,0eeh,0feh,0feh,07fh,07fh,07fh,03fh,03fh,01fh,007h,000h	; b54b  ...........??...
	defb 0feh,0feh,0feh,0fch,0fch,0f8h,0e0h,000h,000h,030h,038h,03ch,03ch,036h,033h,033h	; b55b  .........08<<633
	defb 000h,00ch,00ch,00ch,00ch,00ch,00ch,00ch,031h,030h,030h,030h,030h,030h,030h,000h	; b56b  ........1000000.

; ----------------------------------------------------------------------
; DATOS dibujo_ladrillo: Las dos mitades del ladrillo
;   0xb57b..0xb58b  (16 bytes)
DATA_dibujo_ladrillo:
	defb 000h,07fh,07fh,07fh,07fh,07fh,07fh,000h,000h,0feh,0feh,0feh,0feh,0feh,0feh,000h	; b57b  ................

; ----------------------------------------------------------------------
; DATOS colores: Los colores, de ocho en ocho caracteres
;   0xb58b..0xb59c  (17 bytes)
DATA_colores:
	defb 0f4h,074h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,0f4h,034h,094h,064h,0b4h,0c4h,0d4h	; b58b  .t........4.d...
	defb 0e4h	; b59b

; ======================================================================
; CODIGO 0xb59c..0xb628  (140 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== DIBUJAR EL CUADRO =====
; ----------------------------------------------------------------------
dibuja_cuadro:		; USR1: trece filas de siete ladrillos
	ld de,(0e81ah)		;b59c   ; donde estan los ladrillos del cuadro
	ld a,(de)			;b5a0   ; el primer byte es cuantos ladrillos tiene
	ld (0e813h),a		;b5a1   ; ladrillos que quedan
	inc de			;b5a4
	ld b,00dh		;b5a5   ; trece filas
	ld c,0c0h		;b5a7   ; el primer color
dibuja_fila:
	ld a,c			;b5a9
	ld (0e81ch),a		;b5aa   ; el caracter del ladrillo
	push de			;b5ad
	push bc			;b5ae
	ld h,003h		;b5af   ; desde la columna 3
	ld a,00eh		;b5b1   ; y desde la fila 1
	sub b			;b5b3
	ld l,a			;b5b4
	ld a,(de)			;b5b5   ; un bit por ladrillo
	ld b,007h		;b5b6   ; siete
dibuja_ladrillo:
	push bc			;b5b8
	push af			;b5b9
	bit 0,a		;b5ba   ; ¿hay ladrillo?
	jr z,$+19		;b5bc   ; no: salta a B5CF, en medio de otra instruccion, donde los mismos bytes dicen INC H dos veces
	ld a,(0e81ch)		;b5be   ; el caracter del ladrillo
	push hl			;b5c1
	call pon_casilla		;b5c2   ; su mitad izquierda
	pop hl			;b5c5
	inc h			;b5c6
	push hl			;b5c7
	inc a			;b5c8   ; y la derecha
	call pon_casilla		;b5c9
	pop hl			;b5cc
	inc h			;b5cd
	ld bc,02424h		;b5ce   ; 24h, 24h: visto desde B5CF, dos INC H
	pop af			;b5d1
	pop bc			;b5d2   ; el bit siguiente
	rrca			;b5d3   ; los siete
	djnz dibuja_ladrillo		;b5d4
	pop bc			;b5d6
	pop de			;b5d7
	inc de			;b5d8
	ld a,b			;b5d9   ; cada dos filas
	and 001h		;b5da
	jr z,siguiente_fila		;b5dc
	ld a,008h		;b5de   ; cambia de color
	add a,c			;b5e0
	ld c,a			;b5e1
siguiente_fila:
	djnz dibuja_fila		;b5e2   ; las trece
	ret			;b5e4

; ----------------------------------------------------------------------
; ===== LAS CASILLAS =====
; ----------------------------------------------------------------------
pon_casilla:		; A en la columna H y la fila L
	call direccion_de_casilla		;b5e5
	jp 0004dh		;b5e8   ; BIOS WRTVRM - Writes data in VRAM
lee_casilla:		; Que caracter hay en la columna H y la fila L
	call direccion_de_casilla		;b5eb
	jp 0004ah		;b5ee   ; BIOS RDVRM - Reads the content of VRAM
direccion_de_casilla:		; HL = tabla + fila x 32 + columna
	ld c,h			;b5f1
	ld b,005h		;b5f2   ; por 32
	ld h,000h		;b5f4
dobla:
	add hl,hl			;b5f6
	djnz dobla		;b5f7
	add hl,bc			;b5f9   ; mas la columna
	ld bc,(0e808h)		;b5fa   ; donde estan las casillas en la VRAM
	add hl,bc			;b5fe
	ret			;b5ff
pon_dibujo_grande:		; A, que cifra: son de dos por dos casillas. 10 es la pelota de las que quedan y 11, el hueco
	call direccion_de_casilla		;b600
	push hl			;b603
	ld h,000h		;b604   ; cuatro bytes por dibujo
	ld l,a			;b606
	add hl,hl			;b607
	add hl,hl			;b608   ; la tabla
	ld bc,0b628h		;b609
	add hl,bc			;b60c
	ld a,(hl)			;b60d
	ex de,hl			;b60e
	pop hl			;b60f
	call 0004dh		;b610   ; BIOS WRTVRM - Writes data in VRAM | arriba a la izquierda
	inc hl			;b613
	inc de			;b614
	ld a,(de)			;b615
	call 0004dh		;b616   ; BIOS WRTVRM - Writes data in VRAM | arriba a la derecha
	ld bc,0001fh		;b619   ; la fila de abajo
	add hl,bc			;b61c
	inc de			;b61d
	ld a,(de)			;b61e
	call 0004dh		;b61f   ; BIOS WRTVRM - Writes data in VRAM | abajo a la izquierda
	inc hl			;b622
	inc de			;b623
	ld a,(de)			;b624
	jp 0004dh		;b625   ; BIOS WRTVRM - Writes data in VRAM | abajo a la derecha

; ----------------------------------------------------------------------
; DATOS cifras_grandes: De cada cifra, sus cuatro caracteres. Detras, la
;   pelota de las que quedan y el hueco
;   0xb628..0xb658  (48 bytes)
DATA_cifras_grandes:
	defb 084h,088h,085h,089h,0a1h,0a2h,0a3h,0a4h,0a5h,08ch,0a6h,0a7h,0a5h,099h,0a8h,083h	; b628  ................
	defb 0a9h,0aah,0abh,0ach,0adh,0aeh,0a8h,0afh,0b0h,081h,0b1h,083h,0b2h,0b3h,0b4h,0b5h	; b638  ................
	defb 080h,099h,0b6h,083h,080h,099h,0b7h,0b8h,0b9h,0bah,0bbh,0bch,000h,000h,000h,000h	; b648  ................

; ======================================================================
; CODIGO 0xb658..0xb824  (460 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS NUMEROS =====
; ----------------------------------------------------------------------
pon_numero_de_cinco:		; HL, el numero; DE, donde
	push de			;b658
	ld bc,02710h		;b659   ; decenas de millar
	call divide		;b65c
	ex (sp),hl			;b65f
	call pon_cifra		;b660
	ex (sp),hl			;b663
	ld bc,003e8h		;b664   ; millares
	call divide		;b667
	ex (sp),hl			;b66a
	call pon_cifra		;b66b
	ex (sp),hl			;b66e
pon_numero_de_tres:
	ld bc,00064h		;b66f   ; centenas
	call divide		;b672
	ex (sp),hl			;b675
	call pon_cifra		;b676
	ex (sp),hl			;b679
	ld bc,0000ah		;b67a   ; decenas
	call divide		;b67d
	ex (sp),hl			;b680
	call pon_cifra		;b681
	pop de			;b684   ; lo que queda son las unidades
	ld a,e			;b685
	jp pon_dibujo_grande		;b686
divide:		; A = HL / BC, y en HL el resto
	xor a			;b689   ; cuantas veces cabe
otra_vez_cabe:
	sbc hl,bc		;b68a
	jr c,ya_no_cabe		;b68c   ; ya no cabe
	inc a			;b68e
	jr otra_vez_cabe		;b68f
ya_no_cabe:
	add hl,bc			;b691   ; devuelve lo que ha quitado de mas
	ret			;b692
pon_cifra:
	push hl			;b693
	call pon_dibujo_grande		;b694
	pop hl			;b697   ; dos casillas a la derecha
	inc h			;b698
	inc h			;b699
	ret			;b69a
pon_puntos:		; USR7
	ld hl,(0e806h)		;b69b   ; los puntos
	ld de,01303h		;b69e   ; columna 19, fila 3
	jr pon_numero_de_cinco		;b6a1
pon_numero_del_cuadro:		; USR5
	ld a,(0e817h)		;b6a3   ; que dibujo, o cuantas casillas, pide el BASIC
	ld l,a			;b6a6
	ld h,000h		;b6a7
	ld de,01515h		;b6a9   ; columna 21, fila 21
	push de			;b6ac
	jr pon_numero_de_tres		;b6ad
pon_record:		; USR4
	ld hl,(0e806h)		;b6af   ; los puntos
	ld de,01309h		;b6b2   ; columna 19, fila 9
	jr pon_numero_de_cinco		;b6b5
pon_un_dibujo:		; USR6: el que diga el BASIC, para las pelotas que quedan
	ld hl,(0e815h)		;b6b7   ; fila que pide el BASIC, y encima la columna
	ld a,(0e817h)		;b6ba   ; que dibujo, o cuantas casillas, pide el BASIC
	jp pon_dibujo_grande		;b6bd

; ----------------------------------------------------------------------
; ===== UN PASO DE LA PELOTA =====
; ----------------------------------------------------------------------
pon_pelota:		; El sprite 0
	ex de,hl			;b6c0
	ld a,e			;b6c1   ; el sprite se ve una linea mas abajo
	dec a			;b6c2
	ld hl,(0e80eh)		;b6c3   ; donde estan los sprites en la VRAM
	call 0004dh		;b6c6   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;b6c9
	ld a,d			;b6ca
	call 0004dh		;b6cb   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;b6ce
	xor a			;b6cf   ; el dibujo 0
	call 0004dh		;b6d0   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;b6d3
	ld a,00fh		;b6d4   ; blanca
	jp 0004dh		;b6d6   ; BIOS WRTVRM - Writes data in VRAM
paso_de_la_pelota:		; Los dos bits de abajo de la direccion dicen el sentido; los otros dos, si va mas tumbada o mas de pie
	call no_te_salgas		;b6d9
	ld a,(0e802h)		;b6dc   ; hacia donde va la pelota
	and 003h		;b6df   ; ¿hacia donde?
	jr z,va_arriba_derecha		;b6e1   ; 0: arriba y a la derecha
	dec a			;b6e3
	jr z,va_abajo_derecha		;b6e4   ; 1: abajo y a la derecha
	dec a			;b6e6
	jr z,va_arriba_izquierda		;b6e7   ; 2: arriba y a la izquierda
	ld de,0ff01h		;b6e9   ; 3: abajo y a la izquierda
	jr que_inclinacion		;b6ec
va_arriba_izquierda:
	ld de,0ffffh		;b6ee
	jr que_inclinacion		;b6f1
va_abajo_derecha:
	ld de,00101h		;b6f3
	jr que_inclinacion		;b6f6
va_arriba_derecha:
	ld de,001ffh		;b6f8
que_inclinacion:
	ld a,(0e802h)		;b6fb   ; hacia donde va la pelota
	rrca			;b6fe   ; los bits 2 y 3
	rrca			;b6ff
	ld c,a			;b700
	and 001h		;b701   ; bit 2: en las lineas impares
	and l			;b703
	jr z,mira_tumbada		;b704
	ld d,000h		;b706   ; no avanza de lado: va mas de pie
mira_tumbada:
	ld a,c			;b708
	rrca			;b709
	and 001h		;b70a   ; bit 3: en las columnas impares
	and h			;b70c
	jr z,avanza		;b70d
	ld e,000h		;b70f   ; no avanza en vertical: va mas tumbada
avanza:
	ld a,h			;b711
	add a,d			;b712
	ld h,a			;b713
	ld a,l			;b714
	add a,e			;b715
	ld l,a			;b716
	call que_hay		;b717   ; ¿que hay en la esquina de arriba a la izquierda?
	jr nz,ha_tocado_algo		;b71a   ; algo
	push hl			;b71c
	ld a,003h		;b71d   ; la pelota mide cuatro puntos
	add a,h			;b71f
	ld h,a			;b720
	call que_hay		;b721   ; arriba a la derecha
	pop hl			;b724
	jr nz,ha_tocado_algo		;b725
	push hl			;b727
	ld a,003h		;b728
	add a,l			;b72a
	ld l,a			;b72b
	call que_hay		;b72c   ; abajo a la izquierda
	pop hl			;b72f
	jr nz,ha_tocado_algo		;b730
	push hl			;b732
	ld a,003h		;b733
	add a,h			;b735
	ld h,a			;b736
	ld a,003h		;b737
	add a,l			;b739
	ld l,a			;b73a
	call que_hay		;b73b   ; abajo a la derecha
	pop hl			;b73e
	jr nz,ha_tocado_algo		;b73f
sitio_libre:
	ld (0e810h),hl		;b741   ; la pelota: linea, y encima la columna
	ld a,0bch		;b744   ; 188: por debajo de la raqueta
	cp l			;b746
	jp nz,pon_pelota		;b747
	xor a			;b74a   ; pelota perdida
	ld (0e801h),a		;b74b   ; como va: 1 en juego, 0 pelota perdida, 0FFh cuadro limpio
	ret			;b74e
ha_tocado_algo:
	cp 078h		;b74f   ; ¿la pared?
	jr nz,mira_techo		;b751
	ld a,(0e802h)		;b753   ; hacia donde va la pelota
	xor 002h		;b756   ; cambia de lado
rebota:
	ld (0e802h),a		;b758   ; hacia donde va la pelota
	jp paso_de_la_pelota		;b75b   ; y prueba otra vez desde donde estaba
mira_techo:
	cp 079h		;b75e   ; ¿el techo?
	jr nz,mira_raqueta		;b760
	ld a,006h		;b762   ; desde ahi va al doble de deprisa que al sacar
	ld (0e803h),a		;b764   ; vueltas entre paso y paso de la pelota
	xor a			;b767
	ld (0e81dh),a		;b768   ; y ya puede romper otro ladrillo
rebota_en_vertical:
	ld a,(0e802h)		;b76b   ; hacia donde va la pelota
	xor 001h		;b76e   ; arriba por abajo
	jr rebota		;b770
mira_raqueta:
	cp 076h		;b772   ; ¿la raqueta?
	jr nz,mira_ladrillo		;b774
	ld a,(0e802h)		;b776   ; hacia donde va la pelota
	and 001h		;b779   ; yendo hacia arriba
	jr z,sitio_libre		;b77b   ; no cuenta
	ld a,0b9h		;b77d   ; la pelota ya esta mas abajo que la raqueta
	cp l			;b77f
	jr c,sitio_libre		;b780   ; no llega
	xor a			;b782
	ld (0e81dh),a		;b783   ; y ya puede romper otro ladrillo
	call pitido_corto		;b786   ; el pitido
	call azar		;b789   ; una tirada
	ld b,a			;b78c
	ld a,(0e822h)		;b78d   ; cada cuanto se tuerce un rebote
	cp b			;b790   ; segun la velocidad elegida: cuanto mas rapido, mas rebotes torcidos
	jr nc,rebota_en_vertical		;b791   ; rebote normal
rebote_torcido:		; Da igual en que parte de la raqueta: la direccion la pone el azar
	call azar		;b793   ; otra tirada
	and 00eh		;b796   ; siempre hacia arriba; el lado y la inclinacion, al azar
	ld b,a			;b798
	and 00ch		;b799   ; las dos inclinaciones a la vez
	cp 00ch		;b79b
	jr z,rebote_torcido		;b79d   ; no vale: otra tirada
	ld a,b			;b79f
	jr rebota		;b7a0
mira_ladrillo:
	ld b,a			;b7a2
	ld a,(0e81dh)		;b7a3   ; si la pelota ya ha roto uno: no rompe otro hasta tocar la raqueta o el techo
	or a			;b7a6   ; ¿ya ha roto uno?
	jr nz,sitio_libre		;b7a7   ; pasa por encima de los demas sin tocarlos
	jp mira_si_es_ladrillo		;b7a9

; ----------------------------------------------------------------------
; ===== ROMPER UN LADRILLO =====
; ----------------------------------------------------------------------
rompe_ladrillo:
	call pitido		;b7ac   ; empieza el pitido
	ld a,b			;b7af   ; ¿que mitad ha tocado?
	and 001h		;b7b0
	push af			;b7b2
	push hl			;b7b3
	xor a			;b7b4   ; un hueco
	call pon_casilla		;b7b5   ; borra esa mitad
	pop hl			;b7b8
	pop af			;b7b9
	jr z,$+4		;b7ba   ; la izquierda: salta a B7BE, que visto desde ahi es INC H, a por la de la derecha
	dec h			;b7bc   ; la derecha: la otra esta una casilla antes
	ld a,024h		;b7bd   ; 24h: visto desde B7BE es INC H
	ld a,0ffh		;b7bf   ; no rompe otro hasta tocar la raqueta o el techo
	ld (0e81dh),a		;b7c1   ; si la pelota ya ha roto uno: no rompe otro hasta tocar la raqueta o el techo
	push hl			;b7c4
	xor a			;b7c5
	call pon_casilla		;b7c6   ; borra la otra mitad
	pop hl			;b7c9
	ld a,l			;b7ca   ; la fila, del 1 al 13
	dec a			;b7cb
	ld hl,0b824h		;b7cc   ; los puntos de cada fila
	ld e,a			;b7cf
	ld d,000h		;b7d0
	add hl,de			;b7d2
	ld a,(hl)			;b7d3
	cp 007h		;b7d4   ; ¿la de arriba del todo?
	jr nz,mira_segunda_fila		;b7d6
	ld a,001h		;b7d8   ; la raqueta se queda en una casilla
	ld (0e814h),a		;b7da   ; la raqueta: cuantas casillas mide
	call pon_raqueta_y_vuelve		;b7dd   ; la dibuja
	jr suma_puntos		;b7e0
mira_segunda_fila:
	cp 006h		;b7e2   ; ¿las dos siguientes?
	jr nz,suma_puntos		;b7e4
	ld a,(0e814h)		;b7e6   ; la raqueta: cuantas casillas mide
	cp 001h		;b7e9   ; si ya es de una, se queda
	jr z,suma_puntos		;b7eb
	ld a,002h		;b7ed   ; la raqueta, a dos casillas
	ld (0e814h),a		;b7ef   ; la raqueta: cuantas casillas mide
	call pon_raqueta_y_vuelve		;b7f2   ; la dibuja
suma_puntos:
	ld e,(hl)			;b7f5
	ld hl,(0e806h)		;b7f6   ; los puntos
	add hl,de			;b7f9   ; los suma
	ld (0e806h),hl		;b7fa   ; los puntos
	call calla_y_pon_puntos		;b7fd   ; acaba el pitido y pone los puntos
	ld a,(0e813h)		;b800   ; ladrillos que quedan
	dec a			;b803   ; un ladrillo menos
	ld (0e813h),a		;b804   ; ladrillos que quedan
	jr nz,quedan_ladrillos		;b807
	ld a,0ffh		;b809   ; ninguno: cuadro limpio
	ld (0e801h),a		;b80b   ; como va: 1 en juego, 0 pelota perdida, 0FFh cuadro limpio
	ret			;b80e
quedan_ladrillos:
	cp 014h		;b80f   ; ¿menos de veinte?
	jp nc,rebota_en_vertical		;b811
	ld a,(0e803h)		;b814   ; vueltas entre paso y paso de la pelota
	cp 006h		;b817   ; si ya va deprisa, se queda
	jp z,rebota_en_vertical		;b819
	ld a,009h		;b81c   ; un poco mas deprisa
	ld (0e803h),a		;b81e   ; vueltas entre paso y paso de la pelota
	jp rebota_en_vertical		;b821

; ----------------------------------------------------------------------
; DATOS puntos_de_cada_fila: Lo que vale un ladrillo de cada fila, de arriba
;   abajo
;   0xb824..0xb831  (13 bytes)
DATA_puntos_de_cada_fila:
	defb 007h,006h,006h,005h,005h,004h,004h,003h,003h,002h,002h,001h,001h	; b824  .............

; ----------------------------------------------------------------------
; DATOS resto_suelto_2: Un LD A,(E800h) que sobro de un parche
;   0xb831..0xb834  (3 bytes)
DATA_resto_suelto_2:
	defb 03ah,000h,0e8h	; b831

; ======================================================================
; CODIGO 0xb834..0xb8e7  (179 bytes)
; ======================================================================


raqueta_con_palanca:		; Teclado o joystick
	call 000d5h		;b834   ; BIOS GTSTCK - Returns the joystick status
	cp 003h		;b837   ; a la derecha
	jr z,raqueta_a_la_derecha		;b839
	cp 007h		;b83b   ; a la izquierda
	ret nz			;b83d   ; ni una cosa ni la otra
	ld a,(0e812h)		;b83e   ; la raqueta: columna
	cp 003h		;b841   ; la pared de la izquierda
	ret z			;b843
	dec a			;b844   ; una casilla
	ld (0e812h),a		;b845   ; la raqueta: columna
	jr pon_raqueta		;b848
raqueta_a_la_derecha:
	ld a,(0e812h)		;b84a   ; la raqueta: columna
	ld b,a			;b84d
	ld a,(0e814h)		;b84e   ; la raqueta: cuantas casillas mide
	add a,b			;b851
	cp 011h		;b852   ; la pared de la derecha
	ret z			;b854
	inc b			;b855   ; una casilla
	ld a,b			;b856
	ld (0e812h),a		;b857   ; la raqueta: columna
pon_raqueta:		; USR8
	ld hl,00317h		;b85a   ; columna 3, fila 23
	ld b,00eh		;b85d   ; borra las catorce casillas del campo
	call borra_b_casillas		;b85f
	ld a,(0e812h)		;b862   ; la raqueta: columna
	ld h,a			;b865
	ld l,017h		;b866
	call direccion_de_casilla		;b868
	ld a,(0e814h)		;b86b   ; la raqueta: cuantas casillas mide
	ld b,a			;b86e
pon_un_trozo_de_raqueta:
	ld a,076h		;b86f   ; el caracter de la raqueta
	call 0004dh		;b871   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;b874
	djnz pon_un_trozo_de_raqueta		;b875   ; tantos como mida
	ret			;b877
borra_casillas:		; USR3: lo que diga el BASIC
	ld hl,(0e815h)		;b878   ; fila que pide el BASIC, y encima la columna
	ld a,(0e817h)		;b87b   ; que dibujo, o cuantas casillas, pide el BASIC
	ld b,a			;b87e
borra_b_casillas:
	push bc			;b87f
	call direccion_de_casilla		;b880
	pop bc			;b883
borra_una:
	xor a			;b884   ; un hueco
	call 0004dh		;b885   ; BIOS WRTVRM - Writes data in VRAM
	inc hl			;b888
	djnz borra_una		;b889   ; las que sean
	ret			;b88b

; ----------------------------------------------------------------------
; ===== LA PARTIDA =====
; ----------------------------------------------------------------------
partida:		; USR2: juega hasta que se pierde la pelota o se limpia el cuadro
	ld a,(0e804h)		;b88c   ; vueltas que faltan para el siguiente paso de la pelota
	dec a			;b88f   ; ¿toca mover la pelota?
	jr nz,la_raqueta		;b890
	call paso_de_la_pelota		;b892   ; un paso
	ld a,(0e801h)		;b895   ; como va: 1 en juego, 0 pelota perdida, 0FFh cuadro limpio
	or a			;b898
	ret z			;b899   ; pelota perdida
	inc a			;b89a
	ret z			;b89b   ; cuadro limpio
	call cuanto_espera_la_pelota		;b89c   ; cuanto falta para el siguiente
la_raqueta:
	ld (0e804h),a		;b89f   ; vueltas que faltan para el siguiente paso de la pelota
	ld a,(0e805h)		;b8a2   ; vueltas que faltan para mirar la raqueta
	dec a			;b8a5   ; ¿toca mover la raqueta?
	jr nz,espera		;b8a6
	call mueve_raqueta		;b8a8   ; la mueve
	ld a,028h		;b8ab   ; cuarenta vueltas hasta la proxima
espera:
	ld (0e805h),a		;b8ad   ; vueltas que faltan para mirar la raqueta
	ld hl,(0e820h)		;b8b0   ; la espera de cada vuelta: la velocidad elegida
espera_2:
	dec hl			;b8b3
	ld a,h			;b8b4
	or l			;b8b5
	jr nz,espera_2		;b8b6   ; hasta cero
	jr partida		;b8b8   ; y otra vuelta
azar:		; A, un numero al azar
	push hl			;b8ba
	push de			;b8bb
	ld hl,(0e818h)		;b8bc   ; el azar
	ld d,h			;b8bf
	ld e,l			;b8c0
	add hl,de			;b8c1   ; por tres
	add hl,de			;b8c2
	ld a,l			;b8c3
	add a,h			;b8c4   ; mezcla los dos bytes
	ld h,a			;b8c5
	ld de,00081h		;b8c6   ; mas 129
	add hl,de			;b8c9
	ld (0e818h),hl		;b8ca   ; el azar
	ld a,h			;b8cd
	pop de			;b8ce
	pop hl			;b8cf
	ret			;b8d0
que_hay:		; HL, un punto de la pantalla: que caracter cae ahi
	push hl			;b8d1
	srl h		;b8d2   ; de puntos a casillas
	srl h		;b8d4
	srl h		;b8d6
	srl l		;b8d8
	srl l		;b8da
	srl l		;b8dc
	ld (0e81eh),hl		;b8de   ; la casilla que ha tocado la pelota
	call lee_casilla		;b8e1
	pop hl			;b8e4
	or a			;b8e5   ; cero: nada
	ret			;b8e6

; ----------------------------------------------------------------------
; DATOS hueco_8: Restos de codigo que no ejecuta nadie
;   0xb8e7..0xb900  (25 bytes)
DATA_hueco_8:
	defb 0d6h,004h,0c3h,04dh,000h,0cbh,03dh,022h,020h,0e8h,0cdh,0ebh,0b5h,0e1h,0b7h,0c9h	; b8e7  ...M..=" .......
	defb 0d6h,004h,0c3h,04dh,000h,0e8h,0c9h,0ffh,0ffh	; b8f7  ...M.....

; ----------------------------------------------------------------------
; DATOS cuadros: Los 120 cuadros: cuantos ladrillos y trece filas, un bit por
;   ladrillo
;   0xb900..0xbf90  (1680 bytes)
DATA_cuadros:
	defb 02ah,000h,000h,000h,07fh,07fh,07fh,07fh,07fh,07fh,000h,000h,000h,000h,028h,000h	; b900  *.............(.
	defb 000h,000h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,023h,000h,000h,000h	; b910  ..UUUUUUUUUU#...
	defb 055h,02ah,055h,02ah,055h,02ah,055h,02ah,055h,02ah,023h,000h,000h,000h,07fh,000h	; b920  U*U*U*U*U*#.....
	defb 07fh,000h,07fh,000h,07fh,000h,07fh,000h,02ah,000h,000h,000h,008h,01ch,03eh,01ch	; b930  ........*.....>.
	defb 01ch,03eh,07fh,07fh,077h,022h,032h,000h,000h,000h,077h,077h,077h,077h,008h,008h	; b940  .>..w"2...wwww..
	defb 077h,077h,077h,077h,028h,000h,000h,000h,077h,022h,077h,022h,077h,022h,077h,022h	; b950  wwww(...w"w"w"w"
	defb 077h,022h,015h,000h,000h,000h,041h,022h,014h,049h,022h,014h,049h,022h,014h,008h	; b960  w"....A".I".I"..
	defb 02ah,000h,000h,000h,07fh,07fh,07fh,000h,000h,000h,07fh,07fh,07fh,000h,028h,000h	; b970  *.............(.
	defb 000h,000h,022h,014h,03eh,07fh,06bh,06bh,03eh,03eh,022h,041h,031h,000h,000h,000h	; b980  ..".>.kk>>"A1...
	defb 03eh,03eh,03eh,07fh,03eh,06bh,07fh,03eh,022h,01ch,020h,000h,000h,000h,014h,014h	; b990  >>>.>k.>". .....
	defb 077h,077h,000h,000h,077h,077h,014h,014h,014h,000h,008h,008h,008h,03eh,03eh,008h	; b9a0  ww..ww.......>>.
	defb 008h,008h,008h,008h,008h,008h,02ah,000h,000h,000h,077h,063h,049h,01ch,03eh,03eh	; b9b0  ......*...wcI.>>
	defb 01ch,049h,063h,077h,028h,000h,000h,000h,02ah,03eh,03eh,03eh,01ch,049h,06bh,03eh	; b9c0  .Icw(...*>>>.Ik>
	defb 03eh,008h,02ah,000h,000h,000h,07fh,07fh,000h,000h,07fh,07fh,000h,000h,07fh,07fh	; b9d0  >.*.............
	defb 017h,000h,000h,000h,02ah,041h,02ah,041h,02ah,041h,02ah,041h,02ah,000h,024h,000h	; b9e0  ....*A*A*A*A*.$.
	defb 000h,000h,022h,077h,022h,008h,07fh,07fh,008h,022h,077h,022h,036h,000h,000h,000h	; b9f0  .."w"...."w"6...
	defb 01ch,03eh,03eh,07fh,07fh,07fh,07fh,03eh,03eh,01ch,013h,000h,000h,000h,01ch,03eh	; ba00  .>>....>>......>
	defb 022h,022h,030h,018h,008h,008h,000h,008h,026h,000h,000h,000h,008h,01ch,03eh,077h	; ba10  ""0.....&.....>w
	defb 063h,063h,077h,03eh,01ch,008h,028h,000h,000h,000h,022h,077h,055h,055h,055h,055h	; ba20  ccw>..(..."wUUUU
	defb 055h,055h,05dh,049h,02bh,000h,000h,000h,07fh,041h,07fh,041h,07fh,041h,07fh,041h	; ba30  UU]I+....A.A.A.A
	defb 07fh,000h,02ah,000h,000h,000h,041h,049h,05dh,05dh,077h,077h,05dh,05dh,049h,041h	; ba40  ..*...AI]]ww]]IA
	defb 034h,000h,000h,000h,018h,03ch,03fh,018h,03eh,07fh,07fh,07fh,07fh,03eh,023h,000h	; ba50  4....<?.>....>#.
	defb 000h,000h,049h,036h,049h,036h,049h,036h,049h,036h,049h,036h,022h,000h,000h,000h	; ba60  ..I6I6I6I6I6"...
	defb 022h,077h,055h,077h,022h,022h,022h,036h,036h,022h,030h,000h,000h,000h,049h,05dh	; ba70  "wUw"""66"0...I]
	defb 077h,06bh,05dh,05dh,06bh,077h,05dh,049h,024h,000h,000h,000h,02ah,055h,02ah,055h	; ba80  wk]]kw]I$...*U*U
	defb 055h,055h,055h,02ah,055h,02ah,015h,008h,008h,008h,03eh,03eh,008h,008h,008h,008h	; ba90  UUU*U*....>>....
	defb 008h,008h,008h,008h,01eh,000h,000h,000h,000h,077h,055h,000h,077h,055h,000h,077h	; baa0  .........wU.wU.w
	defb 055h,000h,012h,000h,000h,000h,022h,055h,000h,022h,055h,000h,022h,055h,000h,000h	; bab0  U....."U."U."U..
	defb 023h,000h,000h,000h,008h,008h,018h,038h,078h,078h,008h,07fh,07fh,03eh,019h,000h	; bac0  #......8xx...>..
	defb 000h,000h,055h,022h,055h,014h,008h,014h,055h,022h,055h,000h,01ch,000h,000h,000h	; bad0  ..U"U...U"U.....
	defb 008h,008h,008h,008h,07fh,07fh,03eh,01ch,008h,008h,01eh,000h,000h,000h,05dh,041h	; bae0  ......>.......]A
	defb 02ah,02ah,014h,014h,02ah,02ah,041h,05dh,024h,000h,000h,000h,008h,008h,01ch,01ch	; baf0  **..**A]$.......
	defb 01ch,03eh,03eh,07fh,05dh,049h,032h,000h,000h,000h,077h,055h,055h,055h,07fh,07fh	; bb00  .>>.]I2...wUUU..
	defb 055h,055h,055h,077h,024h,000h,000h,000h,01ch,01ch,02ah,02ah,077h,077h,02ah,02ah	; bb10  UUUw$.....**ww**
	defb 01ch,01ch,022h,000h,000h,000h,008h,01ch,077h,063h,02ah,02ah,063h,077h,01ch,008h	; bb20  ..".....wc**cw..
	defb 02eh,000h,000h,000h,01ch,049h,063h,077h,07fh,07fh,077h,063h,049h,01ch,022h,000h	; bb30  .....Icw..wcI.".
	defb 000h,000h,049h,049h,036h,036h,049h,049h,036h,036h,049h,049h,032h,000h,000h,000h	; bb40  ..II66II66II2...
	defb 063h,063h,077h,077h,07fh,07fh,03eh,03eh,01ch,01ch,01ah,000h,000h,000h,07fh,02ah	; bb50  ccww..>>.......*
	defb 055h,000h,055h,000h,055h,000h,055h,000h,029h,000h,000h,000h,01ch,01ch,03eh,06bh	; bb60  U.U.U.U.).....>k
	defb 06bh,07fh,077h,02ah,041h,022h,01eh,000h,000h,000h,041h,02ah,02ah,055h,02ah,02ah	; bb70  k.w*A"....A**U**
	defb 055h,02ah,02ah,041h,014h,000h,000h,000h,055h,000h,036h,000h,055h,000h,036h,000h	; bb80  U**A....U.6.U.6.
	defb 055h,000h,032h,000h,000h,000h,049h,07fh,049h,07fh,049h,07fh,049h,07fh,049h,07fh	; bb90  U.2...I.I.I.I.I.
	defb 036h,000h,000h,000h,02ah,07fh,07fh,02ah,07fh,07fh,02ah,07fh,07fh,02ah,028h,022h	; bba0  6...*..*..*..*("
	defb 077h,077h,022h,022h,022h,000h,022h,077h,077h,022h,022h,022h,01ah,000h,000h,000h	; bbb0  ww"""."ww"""....
	defb 03eh,03eh,020h,020h,020h,020h,020h,020h,03eh,03eh,010h,000h,000h,000h,000h,002h	; bbc0  >>      >>......
	defb 026h,024h,020h,020h,010h,010h,00eh,00eh,00eh,000h,000h,000h,004h,004h,004h,004h	; bbd0  &$  ............
	defb 01ch,01ch,004h,004h,004h,004h,01eh,000h,000h,000h,007h,007h,005h,005h,075h,075h	; bbe0  ..............uu
	defb 005h,005h,007h,007h,018h,000h,000h,000h,014h,014h,014h,014h,014h,014h,054h,054h	; bbf0  ..............TT
	defb 032h,032h,020h,000h,000h,000h,03eh,03eh,002h,002h,01eh,01eh,002h,002h,03eh,03eh	; bc00  22 ...>>......>>
	defb 021h,000h,000h,000h,008h,008h,03eh,03eh,048h,05ch,03eh,02ah,02eh,02ch,01ah,000h	; bc10  !.....>>H\>*.,..
	defb 000h,000h,010h,03eh,03eh,010h,01ch,014h,01ch,010h,01ch,00ch,022h,000h,000h,000h	; bc20  ...>>......."...
	defb 02ah,02ah,055h,055h,02ah,02ah,055h,055h,02ah,02ah,02eh,000h,000h,000h,03ch,024h	; bc30  **UU**UU**....<$
	defb 024h,024h,07fh,07fh,07fh,07fh,036h,036h,020h,000h,000h,000h,014h,014h,03eh,03eh	; bc40  $$....66 .....>>
	defb 014h,014h,03eh,03eh,014h,014h,02eh,000h,000h,000h,07fh,07fh,041h,055h,055h,049h	; bc50  ..>>........AUUI
	defb 049h,041h,07fh,07fh,00fh,000h,000h,000h,000h,000h,041h,02ah,01ch,01ch,022h,041h	; bc60  IA........A*.."A
	defb 000h,000h,02ch,000h,000h,000h,036h,036h,06bh,06bh,036h,036h,06bh,06bh,036h,036h	; bc70  ..,...66kk66kk66
	defb 020h,000h,000h,000h,000h,022h,049h,05dh,077h,077h,05dh,049h,022h,000h,028h,000h	; bc80   ...."I]ww]I".(.
	defb 000h,000h,02ah,077h,055h,055h,02ah,02ah,055h,055h,077h,02ah,01bh,000h,000h,000h	; bc90  ..*wUU**UUw*....
	defb 05dh,000h,077h,000h,05dh,000h,077h,000h,05dh,000h,02bh,000h,000h,000h,077h,076h	; bca0  ].w.].w.].+...wv
	defb 036h,036h,014h,014h,036h,036h,077h,077h,02ch,000h,000h,000h,077h,055h,05dh,063h	; bcb0  66..66ww,...wU]c
	defb 02ah,02ah,063h,05dh,055h,077h,032h,000h,000h,000h,022h,077h,07fh,07fh,07fh,07fh	; bcc0  **c]Uw2..."w....
	defb 03eh,03eh,01ch,008h,023h,000h,000h,000h,05dh,022h,05dh,022h,05dh,022h,05dh,022h	; bcd0  >>..#...]"]"]"]"
	defb 05dh,022h,02eh,000h,000h,000h,010h,008h,036h,07fh,03fh,01fh,03fh,07fh,03eh,036h	; bce0  ]"......6.?.?.>6
	defb 022h,000h,000h,000h,036h,049h,049h,036h,049h,049h,036h,049h,049h,036h,029h,000h	; bcf0  "...6II6II6II6).
	defb 000h,000h,02ah,055h,000h,077h,06bh,06bh,05dh,05dh,036h,036h,02bh,000h,008h,049h	; bd00  ..*U.wkk]]66+..I
	defb 022h,014h,077h,014h,022h,049h,008h,07fh,07fh,07fh,034h,000h,000h,000h,07fh,055h	; bd10  ".w."I....4....U
	defb 055h,07fh,055h,055h,07fh,055h,055h,07fh,02eh,000h,000h,000h,036h,07fh,05dh,049h	; bd20  U.UU.UU.....6.]I
	defb 06bh,07fh,055h,041h,055h,03eh,02eh,000h,000h,000h,036h,06dh,05bh,036h,06dh,05bh	; bd30  k.UAU>....6m[6m[
	defb 036h,06dh,05bh,036h,024h,000h,000h,000h,008h,049h,06bh,07fh,041h,041h,07fh,06bh	; bd40  6m[6$....Ik.AA.k
	defb 049h,008h,02eh,000h,000h,000h,014h,014h,07fh,03eh,07fh,03eh,03eh,03eh,03eh,01ch	; bd50  I........>.>>>>.
	defb 032h,000h,000h,000h,07ah,07ah,075h,075h,06bh,06bh,057h,057h,02fh,02fh,028h,000h	; bd60  2...zzuukkWW//(.
	defb 000h,000h,06bh,055h,022h,05dh,055h,055h,05dh,022h,055h,06bh,02ch,000h,000h,000h	; bd70  ..kU"]UU]"Uk,...
	defb 055h,055h,055h,07fh,02ah,02ah,07fh,055h,055h,055h,018h,000h,000h,000h,008h,02ah	; bd80  UUU.**.UUU.....*
	defb 02ah,008h,036h,036h,008h,02ah,02ah,008h,02fh,000h,000h,022h,036h,03eh,03eh,06bh	; bd90  *.66.**./.."6>>k
	defb 07fh,036h,01ch,03ch,03ch,074h,01eh,000h,008h,014h,014h,02ah,02ah,055h,055h,02ah	; bda0  .6.<<t.....**UU*
	defb 02ah,014h,014h,008h,029h,000h,000h,000h,07fh,022h,022h,077h,055h,055h,055h,055h	; bdb0  *...)....""wUUUU
	defb 055h,055h,020h,000h,000h,000h,07fh,07fh,03eh,03eh,01ch,01ch,008h,008h,000h,000h	; bdc0  UU .....>>......
	defb 029h,000h,000h,000h,008h,01ch,03eh,03eh,02ah,03eh,077h,063h,063h,05dh,024h,000h	; bdd0  ).....>>*>wcc]$.
	defb 049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,049h,02eh,000h,000h,000h	; bde0  IIIIIIIIIIII....
	defb 055h,055h,055h,055h,07fh,07fh,055h,055h,055h,055h,02ch,000h,000h,000h,077h,014h	; bdf0  UUUU..UUUU,...w.
	defb 077h,077h,014h,014h,077h,077h,014h,077h,030h,000h,008h,01ch,03eh,07fh,008h,01ch	; be00  ww..ww.w0...>...
	defb 03eh,07fh,008h,01ch,03eh,07fh,031h,000h,000h,000h,022h,05dh,077h,05dh,077h,05dh	; be10  >...>.1..."]w]w]
	defb 077h,05dh,077h,049h,01bh,000h,000h,049h,01ch,049h,000h,049h,01ch,049h,000h,049h	; be20  w]wI...I.I.I.I.I
	defb 01ch,049h,022h,000h,000h,049h,049h,01ch,01ch,03eh,03eh,01ch,01ch,049h,049h,000h	; be30  .I"..II..>>..II.
	defb 030h,000h,000h,063h,06bh,03eh,03eh,06bh,06bh,03eh,03eh,06bh,063h,000h,01eh,000h	; be40  0..ck>>kk>>kc...
	defb 000h,07fh,000h,03eh,000h,01ch,000h,01ch,000h,03eh,000h,07fh,022h,000h,008h,01ch	; be50  ...>.....>.."...
	defb 01ch,02ah,02ah,055h,055h,02ah,02ah,01ch,01ch,008h,054h,000h,07fh,07fh,07fh,07fh	; be60  .**UU**...T.....
	defb 07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,038h,000h,07fh,07fh,07fh,07fh,000h,000h	; be70  ........8.......
	defb 07fh,07fh,07fh,07fh,000h,000h,03bh,000h,000h,07fh,02ah,07fh,055h,07fh,02ah,07fh	; be80  ......;...*.U.*.
	defb 055h,07fh,02ah,07fh,02ah,000h,055h,055h,02ah,02ah,055h,055h,02ah,02ah,055h,055h	; be90  U.*.*.UU**UU**UU
	defb 02ah,02ah,03fh,000h,000h,07fh,07fh,07fh,000h,07fh,07fh,07fh,000h,07fh,07fh,07fh	; bea0  **?.............
	defb 01ch,055h,000h,055h,000h,055h,000h,055h,000h,055h,000h,055h,000h,055h,03ch,000h	; beb0  .U.U.U.U.U.U.U<.
	defb 07fh,02ah,07fh,02ah,07fh,02ah,07fh,02ah,07fh,02ah,07fh,02ah,045h,000h,07fh,077h	; bec0  .*.*.*.*.*.*E..w
	defb 07fh,01ch,07fh,077h,07fh,01ch,07fh,077h,07fh,01ch,032h,000h,077h,055h,055h,077h	; bed0  ...w...w..2.wUUw
	defb 01ch,014h,014h,01ch,077h,055h,055h,077h,02eh,000h,022h,07fh,022h,022h,07fh,02ah	; bee0  ....wUUw.."."".*
	defb 02ah,07fh,022h,022h,07fh,022h,03eh,036h,036h,077h,077h,077h,077h,077h,077h,077h	; bef0  *."".">66wwwwwww
	defb 063h,063h,041h,041h,03ah,000h,041h,041h,063h,07fh,07fh,07fh,07fh,07fh,07fh,063h	; bf00  ccAA:.AAc......c
	defb 041h,041h,01ch,008h,014h,022h,049h,014h,022h,049h,014h,022h,049h,014h,022h,041h	; bf10  AA..."I."I."I."A
	defb 01eh,000h,000h,01fh,000h,07ch,000h,01fh,000h,07ch,000h,01fh,000h,07ch,02ah,000h	; bf20  .....|...|...|*.
	defb 049h,055h,077h,077h,05dh,041h,041h,041h,041h,041h,063h,063h,035h,008h,02ah,03eh	; bf30  IUww]AAAAAcc5.*>
	defb 06bh,03eh,06bh,03eh,06bh,03eh,06bh,03eh,02ah,008h,034h,000h,008h,01ch,01ch,03eh	; bf40  k>k>k>k>*.4....>
	defb 03eh,03eh,07fh,03eh,03eh,05dh,05dh,049h,02ah,02ah,02ah,02ah,055h,055h,055h,02ah	; bf50  >>.>>]]I****UUU*
	defb 02ah,02ah,055h,055h,055h,000h,048h,077h,06bh,06bh,06bh,05dh,05dh,05dh,03eh,03eh	; bf60  **UUU.Hwkkk]]]>>
	defb 03eh,07fh,07fh,07fh,048h,000h,07fh,07fh,077h,077h,077h,063h,063h,077h,077h,077h	; bf70  >...H...wwwccwww
	defb 07fh,07fh,05bh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh,07fh	; bf80  ..[.............

; ----------------------------------------------------------------------
; DATOS hueco_9: Relleno
;   0xbf90..0xc000  (112 bytes)
DATA_hueco_9:
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bf90  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfa0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfb0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfc0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfd0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bfe0  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; bff0  ................
