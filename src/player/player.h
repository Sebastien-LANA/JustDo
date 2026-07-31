/*
** EPITECH PROJECT, 2026
** Cartridge
** File description:
** player
*/

#ifndef PLAYER_H
    #define PLAYER_H

    #include <stdlib.h>
    #include <gb/gb.h>
    #include <gb/sgb.h>
    #include <gb/cgb.h>
    #include <gb/metasprites.h>
    #include "animations/animation.h"
    #include "../game.h"

    #define ANIMATION_DATA playerAnimationTable[self->state]

enum playerStates {
    IDLE,
    WALKR,
    WALKL
};

struct player {
    int x;
    int y;
    int xVelocity;
    int yVelocity;

    int tileNumber;
    unsigned int state;
    unsigned int frame;
    unsigned int timer;

    void (*walk_right)(game_t *);
    void (*walk_left)(game_t *);
    void (*jump)(game_t *);

    void (*update)(struct player *);
    void (*draw)(struct player *);
    void (*animate)(struct player *);
    void (*destroy)(struct player *);
};

player_t *player_create(int, int);

#endif 