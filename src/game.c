#include "game.h"

void handle_input(game_t *self) {
    self->input = joypad();
    for (int i = 0; i < INPUT_NUMBER; i++) {
        if (self->input & self->inputList[i].input) {
            self->inputList[i].behavior(self);
        }
    }
    self->lastInput = self->input;
}

void game_loop(game_t *self) {
    while(1) {
        vsync();
        self->handle_input(self);
        self->player->update(self->player);
        self->player->draw(self->player);
    }
}

game_t *game_create(void) {
    game_t *game = malloc(sizeof(game_t));
    
    game->player = player_create(10, 100);
    
    inputList_t tmp[INPUT_NUMBER] = 
    {
        {.input = J_LEFT, .behavior = game->player->walk_left},
        {.input = J_RIGHT, .behavior = game->player->walk_right},
        {.input = J_UP, .behavior = game->player->jump},
    };

    game->input = 0;
    game->lastInput = 0;
    memcpy(game->inputList, tmp, sizeof(tmp));

    game->handle_input = &handle_input;
    game->loop = &game_loop;

    return game;
}
 