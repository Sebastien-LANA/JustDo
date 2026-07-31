/*
** EPITECH PROJECT, 2026
** Cartridge
** File description:
** player
*/

#include "player.h"
#include <stdio.h>

void player_walk_left(game_t *game) {
    game->player->x -= 2;
}

void player_walk_right(game_t *game) {
    game->player->x += 2;
}

void player_jump(game_t *game) {
    if(game->player->y == 100) {
        game->player->yVelocity -= 10;
    }
}

void player_update(player_t *self) {
    self->yVelocity += 1;
    self->y += self->yVelocity;
    if (self->y > 100) {
        self->y = 100;
        self->yVelocity = 0;
    }
    self->animate(self);
}

void player_animate(player_t *self) {
    self->timer += 1;
    if (self->timer > ANIMATION_DATA.frameTiming[self->frame]){
        self->timer = 0;
        if (self->frame + 1 >= ANIMATION_DATA.frameNumber) {
            self->frame = 0;
        } else {
            self->frame += 1;
        }
        set_sprite_data(0, self->tileNumber, ANIMATION_DATA.animation);
    }
}

void player_draw(player_t *self) {
        move_metasprite_ex(ANIMATION_DATA.metasprite, 0, 0, 0, self->x, self->y);
}

void player_destroy(player_t *self) {
    free(self);
}

player_t *player_create(int x, int y) {
    player_t *player = malloc(sizeof(player_t));
    player->x = x;
    player->y = y;
    player->xVelocity = 0;
    player->yVelocity = 0;
    
    player->tileNumber = 9;
    player->state = IDLE;
    player->frame = 0;
    player->timer = 0;

    player->walk_left = &player_walk_left;
    player->walk_right = &player_walk_right;
    player->jump = &player_jump;

    player->update = &player_update;
    player->draw = &player_draw;
    player->animate = &player_animate;
    player->destroy = &player_destroy;
    set_sprite_data(0, player->tileNumber, playerAnimationTable[player->state].animation);
    return player;
}