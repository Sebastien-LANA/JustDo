#ifndef GAME
    #define GAME

    #include <gb/gb.h>
    #include <stdint.h>
    #include <string.h>
    #include <stdio.h>
    #include "forward_include.h"
    #include "player/player.h"

    #define INPUT_NUMBER 3

typedef struct inputList {
    uint8_t input;
    void (*behavior)(game_t *);
}inputList_t;

struct game {
    player_t *player;

    uint8_t lastInput;
    uint8_t input;
    inputList_t inputList[INPUT_NUMBER];
    
    void (*handle_input)(struct game *);
    void (*loop)(struct game *);
    void (*destroy)(struct game *);
};

game_t *game_create(void);

#endif