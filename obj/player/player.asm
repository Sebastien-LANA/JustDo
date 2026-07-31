;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler 
; Version 4.3.2 #14228 (Linux)
;--------------------------------------------------------
	.module player
	.optsdcc -msm83
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _player_destroy
	.globl _player_draw
	.globl _player_animate
	.globl _player_update
	.globl _player_jump
	.globl _player_walk_right
	.globl _player_walk_left
	.globl _set_sprite_data
	.globl _free
	.globl _malloc
	.globl _player_create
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
;src/player/player.c:11: void player_walk_left(game_t *game) {
;	---------------------------------
; Function player_walk_left
; ---------------------------------
_player_walk_left::
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
;src/player/player.c:12: game->player->x -= 2;
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	l, c
	ld	h, b
	inc	hl
	ld	a,	(hl-)
;	spillPairReg hl
	ld	e, (hl)
	ld	d, a
	dec	de
	dec	de
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/player/player.c:13: }
	ret
;src/player/player.c:15: void player_walk_right(game_t *game) {
;	---------------------------------
; Function player_walk_right
; ---------------------------------
_player_walk_right::
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
;src/player/player.c:16: game->player->x += 2;
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	l, c
	ld	h, b
	inc	hl
	ld	a,	(hl-)
;	spillPairReg hl
	ld	e, (hl)
	ld	d, a
	inc	de
	inc	de
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/player/player.c:17: }
	ret
;src/player/player.c:19: void player_jump(game_t *game) {
;	---------------------------------
; Function player_jump
; ---------------------------------
_player_jump::
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
;src/player/player.c:20: if(game->player->y == 100) {
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	a,	(hl+)
	ld	h, (hl)
;	spillPairReg hl
;	spillPairReg hl
;	spillPairReg hl
	sub	a, #0x64
	or	a, h
	ret	NZ
;src/player/player.c:21: game->player->yVelocity -= 10;
	ld	hl, #0x0006
	add	hl, bc
	ld	c,l
	ld	b,h
	ld	a,	(hl+)
	ld	h, (hl)
;	spillPairReg hl
;	spillPairReg hl
;	spillPairReg hl
	add	a, #0xf6
	ld	e, a
	ld	a, h
	adc	a, #0xff
	ld	d, a
	ld	a, e
	ld	(bc), a
	inc	bc
	ld	a, d
	ld	(bc), a
;src/player/player.c:23: }
	ret
;src/player/player.c:25: void player_update(player_t *self) {
;	---------------------------------
; Function player_update
; ---------------------------------
_player_update::
	add	sp, #-6
	ldhl	sp,	#4
	ld	a, e
	ld	(hl+), a
;src/player/player.c:26: self->yVelocity += 1;
	ld	a, d
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0006
	add	hl, de
	inc	sp
	inc	sp
	ld	e, l
	ld	d, h
	push	de
	ld	a, (de)
	ld	c, a
	inc	de
	ld	a, (de)
	ld	b, a
	inc	bc
	pop	hl
	push	hl
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/player/player.c:27: self->y += self->yVelocity;
	ldhl	sp,#4
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x0002
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#4
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#3
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	inc	de
	ld	a, (de)
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	add	hl, bc
	ld	c, l
	ld	b, h
	ldhl	sp,	#2
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/player/player.c:28: if (self->y > 100) {
	ld	e, b
	ld	d, #0x00
	ld	a, #0x64
	cp	a, c
	ld	a, #0x00
	sbc	a, b
	bit	7, e
	jr	Z, 00112$
	bit	7, d
	jr	NZ, 00113$
	cp	a, a
	jr	00113$
00112$:
	bit	7, d
	jr	Z, 00113$
	scf
00113$:
	jr	NC, 00102$
;src/player/player.c:29: self->y = 100;
	ldhl	sp,	#2
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	ld	a, #0x64
	ld	(hl+), a
	ld	(hl), #0x00
;src/player/player.c:30: self->yVelocity = 0;
	pop	hl
	push	hl
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
00102$:
;src/player/player.c:32: self->animate(self);
	ldhl	sp,#4
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	hl, #0x001a
	add	hl, de
	ld	a, (hl+)
	ld	c, a
	ld	b, (hl)
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	l, c
;	spillPairReg hl
;	spillPairReg hl
	ld	h, b
;	spillPairReg hl
;	spillPairReg hl
	call	___sdcc_call_hl
;src/player/player.c:33: }
	add	sp, #6
	ret
;src/player/player.c:35: void player_animate(player_t *self) {
;	---------------------------------
; Function player_animate
; ---------------------------------
_player_animate::
	add	sp, #-12
	ld	c, e
	ld	b, d
;src/player/player.c:36: self->timer += 1;
	ld	hl, #0x000e
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#4
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#3
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ldhl	sp,	#10
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	l, e
	ld	h, d
	inc	hl
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl-), a
	dec	hl
	dec	hl
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl+)
	ld	d, a
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
;src/player/player.c:37: if (self->timer > ANIMATION_DATA.frameTiming[self->frame]){
	ld	hl, #0x000a
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#8
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#7
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	inc	de
	ld	a, (de)
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_playerAnimationTable
	add	hl, de
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#0
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ld	hl, #0x000c
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#10
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#9
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	inc	de
	ld	a, (de)
	ld	h, a
;	spillPairReg hl
;	spillPairReg hl
	add	hl, hl
	ld	e, l
	ld	d, h
	pop	hl
	push	hl
	add	hl, de
	push	hl
	ld	a, l
	ldhl	sp,	#12
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#11
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl-)
	ld	d, a
	ld	a, (de)
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,	#10
	ld	e, l
	ld	d, h
	ldhl	sp,	#4
	ld	a, (de)
	inc	de
	sub	a, (hl)
	inc	hl
	ld	a, (de)
	sbc	a, (hl)
	jp	NC, 00106$
;src/player/player.c:38: self->timer = 0;
	ldhl	sp,	#2
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/player/player.c:39: if (self->frame + 1 >= ANIMATION_DATA.frameNumber) {
	ldhl	sp,#8
	ld	a, (hl+)
	ld	e, a
	ld	a, (hl+)
	ld	d, a
	ld	a, (de)
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl-), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	l, e
	ld	h, d
	inc	hl
	push	hl
	ld	a, l
	ldhl	sp,	#6
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#5
	ld	(hl+), a
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	inc	de
	ld	a, (de)
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_playerAnimationTable
	add	hl, de
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#10
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	ldhl	sp,	#4
	ld	e, l
	ld	d, h
	ldhl	sp,	#10
	ld	a, (de)
	inc	de
	sub	a, (hl)
	inc	hl
	ld	a, (de)
	sbc	a, (hl)
	jr	C, 00102$
;src/player/player.c:40: self->frame = 0;
	ldhl	sp,	#8
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
	jr	00103$
00102$:
;src/player/player.c:42: self->frame += 1;
	ldhl	sp,#8
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
00103$:
;src/player/player.c:44: set_sprite_data(0, self->tileNumber, ANIMATION_DATA.animation);
	ldhl	sp,#6
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	inc	de
	ld	a, (de)
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_playerAnimationTable
	add	hl, de
	inc	hl
	inc	hl
	ld	a,	(hl+)
	ld	h, (hl)
;	spillPairReg hl
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	ld	a, c
	add	a, #0x08
	ld	c, a
	jr	NC, 00122$
	inc	b
00122$:
	ld	a, (bc)
	push	hl
	ld	h, a
	ld	l, #0x00
	push	hl
	call	_set_sprite_data
	add	sp, #4
00106$:
;src/player/player.c:46: }
	add	sp, #12
	ret
;src/player/player.c:48: void player_draw(player_t *self) {
;	---------------------------------
; Function player_draw
; ---------------------------------
_player_draw::
;src/player/player.c:49: move_metasprite_ex(ANIMATION_DATA.metasprite, 0, 0, 0, self->x, self->y);
	ld	l, e
;	spillPairReg hl
;	spillPairReg hl
	ld	h, d
;	spillPairReg hl
;	spillPairReg hl
	inc	hl
	inc	hl
	ld	b, (hl)
	ld	a, (de)
	ld	c, a
	ld	hl, #0x000a
	add	hl, de
	ld	a, (hl+)
	ld	h, (hl)
;	spillPairReg hl
	ld	l, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_playerAnimationTable
	add	hl, de
	ld	de, #0x0006
	add	hl, de
	ld	a, (hl+)
	ld	l, (hl)
;	spillPairReg hl
;/opt/gbdk/include/gb/metasprites.h:151: __current_metasprite = metasprite;
	ld	e, a
	ld	d, l
	ld	hl, #___current_metasprite
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
;/opt/gbdk/include/gb/metasprites.h:152: __current_base_tile = base_tile;
	ld	hl, #___current_base_tile
	ld	(hl), #0x00
;/opt/gbdk/include/gb/metasprites.h:153: __current_base_prop = base_prop;
	ld	hl, #___current_base_prop
	ld	(hl), #0x00
;/opt/gbdk/include/gb/metasprites.h:154: return __move_metasprite(base_sprite, (y << 8) | (uint8_t)x);
	ld	d, b
	xor	a, a
	ld	b, a
	or	a, c
	ld	e, a
	xor	a, a
;src/player/player.c:49: move_metasprite_ex(ANIMATION_DATA.metasprite, 0, 0, 0, self->x, self->y);
;src/player/player.c:50: }
	jp	___move_metasprite
;src/player/player.c:52: void player_destroy(player_t *self) {
;	---------------------------------
; Function player_destroy
; ---------------------------------
_player_destroy::
;src/player/player.c:53: free(self);
;src/player/player.c:54: }
	jp	_free
;src/player/player.c:56: player_t *player_create(int x, int y) {
;	---------------------------------
; Function player_create
; ---------------------------------
_player_create::
	add	sp, #-6
	ldhl	sp,	#4
	ld	a, c
	ld	(hl+), a
	ld	(hl), b
;src/player/player.c:57: player_t *player = malloc(sizeof(player_t));
	push	de
	ld	de, #0x001e
	call	_malloc
	pop	de
;src/player/player.c:58: player->x = x;
	ld	l, c
	ld	h, b
	ld	a, e
	ld	(hl+), a
	ld	(hl), d
;src/player/player.c:59: player->y = y;
	ld	e, c
	ld	d, b
	inc	de
	inc	de
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	(de), a
	inc	de
	ld	a, (hl)
	ld	(de), a
;src/player/player.c:60: player->xVelocity = 0;
	ld	hl, #0x0004
	add	hl, bc
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/player/player.c:61: player->yVelocity = 0;
	ld	hl, #0x0006
	add	hl, bc
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/player/player.c:63: player->tileNumber = 9;
	ld	hl, #0x0008
	add	hl, bc
	inc	sp
	inc	sp
	push	hl
	ld	a, #0x09
	ld	(hl+), a
	ld	(hl), #0x00
;src/player/player.c:64: player->state = IDLE;
	ld	hl, #0x000a
	add	hl, bc
	push	hl
	ld	a, l
	ldhl	sp,	#4
	ld	(hl), a
	pop	hl
	ld	a, h
	ldhl	sp,	#3
	ld	(hl-), a
	ld	a,	(hl+)
	ld	h, (hl)
	ld	l, a
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/player/player.c:65: player->frame = 0;
	ld	hl, #0x000c
	add	hl, bc
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/player/player.c:66: player->timer = 0;
	ld	hl, #0x000e
	add	hl, bc
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
;src/player/player.c:68: player->walk_left = &player_walk_left;
	ld	hl, #0x0012
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	(hl), #<(_player_walk_left)
	inc	de
	ld	a, #>(_player_walk_left)
	ld	(de), a
;src/player/player.c:69: player->walk_right = &player_walk_right;
	ld	hl, #0x0010
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	(hl), #<(_player_walk_right)
	inc	de
	ld	a, #>(_player_walk_right)
	ld	(de), a
;src/player/player.c:70: player->jump = &player_jump;
	ld	hl, #0x0014
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	(hl), #<(_player_jump)
	inc	de
	ld	a, #>(_player_jump)
	ld	(de), a
;src/player/player.c:72: player->update = &player_update;
	ld	hl, #0x0016
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	(hl), #<(_player_update)
	inc	de
	ld	a, #>(_player_update)
	ld	(de), a
;src/player/player.c:73: player->draw = &player_draw;
	ld	hl, #0x0018
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	(hl), #<(_player_draw)
	inc	de
	ld	a, #>(_player_draw)
	ld	(de), a
;src/player/player.c:74: player->animate = &player_animate;
	ld	hl, #0x001a
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	(hl), #<(_player_animate)
	inc	de
	ld	a, #>(_player_animate)
	ld	(de), a
;src/player/player.c:75: player->destroy = &player_destroy;
	ld	hl, #0x001c
	add	hl, bc
	ld	e, l
	ld	d, h
	ld	(hl), #<(_player_destroy)
	inc	de
	ld	a, #>(_player_destroy)
	ld	(de), a
;src/player/player.c:76: set_sprite_data(0, player->tileNumber, playerAnimationTable[player->state].animation);
	ldhl	sp,#2
	ld	a, (hl+)
	ld	e, a
	ld	d, (hl)
	ld	a, (de)
	ld	l, a
;	spillPairReg hl
;	spillPairReg hl
	inc	de
	ld	a, (de)
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_playerAnimationTable
	add	hl, de
	inc	hl
	inc	hl
	ld	e, l
	ld	d, h
	ld	a, (de)
	ldhl	sp,	#2
	ld	(hl+), a
	inc	de
	ld	a, (de)
	ld	(hl), a
	pop	de
	push	de
	ld	a, (de)
	ldhl	sp,	#2
	ld	e, (hl)
	inc	hl
	ld	d, (hl)
	push	de
	ld	h, a
	ld	l, #0x00
	push	hl
	call	_set_sprite_data
;src/player/player.c:77: return player;
;src/player/player.c:78: }
	add	sp, #10
	ret
	.area _CODE
	.area _INITIALIZER
	.area _CABS (ABS)
