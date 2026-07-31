;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler 
; Version 4.3.2 #14228 (Linux)
;--------------------------------------------------------
	.module game
	.optsdcc -msm83
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _game_loop
	.globl _handle_input
	.globl _player_create
	.globl _malloc
	.globl _memcpy
	.globl _vsync
	.globl _joypad
	.globl _game_create
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
;src/game.c:3: void handle_input(game_t *self) {
;	---------------------------------
; Function handle_input
; ---------------------------------
_handle_input::
	add	sp, #-11
	ldhl	sp,	#9
	ld	(hl), e
	inc	hl
	ld	(hl), d
;src/game.c:4: self->input = joypad();
	dec	hl
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	ld	hl, #0x0003
	add	hl, de
	inc	sp
	inc	sp
	push	hl
	call	_joypad
	ld	c, a
	pop	hl
	push	hl
	ld	(hl), c
;src/game.c:5: for (int i = 0; i < INPUT_NUMBER; i++) {
	ldhl	sp,	#0
	ld	a, (hl+)
	inc	hl
	ld	(hl-), a
	ld	a, (hl+)
	inc	hl
	ld	(hl), a
	ldhl	sp,#9
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0004
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl), a
	ld	bc, #0x0000
00105$:
	ld	a, c
	sub	a, #0x03
	ld	a, b
	rla
	ccf
	rra
	sbc	a, #0x80
	jr	NC, 00103$
;src/game.c:6: if (self->input & self->inputList[i].input) {
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ldhl	sp,	#6
	ld	(hl), a
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#9
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#8
	ld	(hl), a
	ldhl	sp,#4
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl+)
	inc	hl
	ld	d, a
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#6
	and	a,(hl)
	jr	Z, 00106$
;src/game.c:7: self->inputList[i].behavior(self);
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	ld	a,	(hl+)
	ld	h, (hl)
;	spillPairReg hl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	push	bc
	push	hl
	ldhl	sp,	#13
	ld	e, (hl)
	ldhl	sp,	#14
	ld	d, (hl)
	pop	hl
	call	___sdcc_call_hl
	pop	bc
00106$:
;src/game.c:5: for (int i = 0; i < INPUT_NUMBER; i++) {
	inc	bc
	jr	00105$
00103$:
;src/game.c:10: self->lastInput = self->input;
	ldhl	sp,	#9
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	pop	de
	push	de
	ld	a, (de)
	ld	(bc), a
;src/game.c:11: }
	add	sp, #11
	ret
;src/game.c:13: void game_loop(game_t *self) {
;	---------------------------------
; Function game_loop
; ---------------------------------
_game_loop::
	push	de
;src/game.c:14: while(1) {
00102$:
;src/game.c:15: vsync();
	call	_vsync
;src/game.c:16: self->handle_input(self);
	pop	de
	push	de
	ld	hl, #0x000d
	add	hl, de
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	pop	de
	push	de
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	call	___sdcc_call_hl
;src/game.c:17: self->player->update(self->player);
	pop	de
	push	de
	ld	a, (de)
	ld	c, a
	inc	de
	ld	a, (de)
	ld	b, a
	ld	hl, #0x0016
	add	hl, bc
	ld	a,	(hl+)
	ld	h, (hl)
;	spillPairReg hl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	e, c
	ld	d, b
	call	___sdcc_call_hl
	pop	de
	push	de
	ld	a, (de)
	ld	c, a
	inc	de
	ld	a, (de)
	ld	b, a
;src/game.c:18: self->player->draw(self->player);
	ld	hl, #0x0018
	add	hl, bc
	ld	a,	(hl+)
	ld	h, (hl)
;	spillPairReg hl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	e, c
	ld	d, b
	call	___sdcc_call_hl
	jr	00102$
;src/game.c:20: }
	inc	sp
	inc	sp
	ret
;src/game.c:22: game_t *game_create(void) {
;	---------------------------------
; Function game_create
; ---------------------------------
_game_create::
	add	sp, #-11
;src/game.c:23: game_t *game = malloc(sizeof(game_t));
	ld	de, #0x0013
	call	_malloc
	ldhl	sp,	#9
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/game.c:25: game->player = player_create(10, 100);
	ld	bc, #0x0064
	ld	de, #0x000a
	call	_player_create
	ldhl	sp,	#9
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/game.c:27: inputList_t tmp[INPUT_NUMBER] = 
	ldhl	sp,	#0
	ld	(hl), #0x02
	ldhl	sp,#9
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	c, a
	inc	de
	ld	a, (de)
	ld	b, a
	ld	hl, #0x0012
	add	hl, bc
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#1
	ld	a, c
	ld	(hl+), a
	ld	a, b
	ld	(hl+), a
	ld	(hl), #0x01
	ldhl	sp,#9
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	c, a
	inc	de
	ld	a, (de)
	ld	b, a
	ld	hl, #0x0010
	add	hl, bc
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#4
	ld	a, c
	ld	(hl+), a
	ld	a, b
	ld	(hl+), a
	ld	(hl), #0x04
	ldhl	sp,#9
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	c, a
	inc	de
	ld	a, (de)
	ld	b, a
	ld	hl, #0x0014
	add	hl, bc
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#7
	ld	a, c
	ld	(hl+), a
;src/game.c:34: game->input = 0;
	ld	a, b
	ld	(hl+), a
	ld	a, (hl+)
	ld	c, a
;src/game.c:35: game->lastInput = 0;
	ld	a, (hl-)
	ld	b, a
	inc	bc
	inc	bc
	inc	bc
	xor	a, a
	ld	(bc), a
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	inc	bc
	inc	bc
	xor	a, a
	ld	(bc), a
;src/game.c:36: memcpy(game->inputList, tmp, sizeof(tmp));
	ld	hl, #0
	add	hl, sp
	ld	c, l
	ld	b, h
	ldhl	sp,#9
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0004
	add	hl, de
	ld	e, l
	ld	d, h
	ld	hl, #0x0009
	push	hl
	call	_memcpy
;src/game.c:38: game->handle_input = &handle_input;
	ldhl	sp,#9
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x000d
	add	hl, de
	ld	c, l
	ld	b, h
	ld	(hl), #<(_handle_input)
	inc	bc
	ld	a, #>(_handle_input)
	ld	(bc), a
;src/game.c:39: game->loop = &game_loop;
	ldhl	sp,#9
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x000f
	add	hl, de
	ld	c, l
	ld	b, h
	ld	(hl), #<(_game_loop)
	inc	bc
	ld	a, #>(_game_loop)
	ld	(bc), a
;src/game.c:41: return game;
	ldhl	sp,	#9
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
;src/game.c:42: }
	add	sp, #11
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
