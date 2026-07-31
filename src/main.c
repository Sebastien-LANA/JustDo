#include "game.h"

void main(void) {
    DISPLAY_ON;
    SHOW_SPRITES;
    SHOW_BKG;

    game_t *game = game_create();
    game->loop(game);
}

