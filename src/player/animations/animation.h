/*
** EPITECH PROJECT, 2026
** Cartridge
** File description:
** animation
*/

#ifndef ANIMATION
    #define ANIMATION

    #include <gb/gb.h>
    #include <gb/metasprites.h>
    

typedef struct playerAnimationData {
    const unsigned int frameNumber;
    const unsigned char *animation;
    const unsigned int *frameTiming;
    const metasprite_t *metasprite;
} playerAnimationData_t;

extern const playerAnimationData_t playerAnimationTable[];

#endif