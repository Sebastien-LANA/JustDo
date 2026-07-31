/*
** EPITECH PROJECT, 2026
** Cartridge
** File description:
** animation
*/

#include "animation.h"
#include "../../assets/idle/Footsies_Idle.h"
#include "../../assets/forward/Footsies_forward.h"

const playerAnimationData_t playerAnimationTable[] = 
{
    {
        .frameNumber=idleFrameNumber,
        .animation=idle,
        .frameTiming=idleFrameTiming,
        .metasprite=idleMetasprite
    },
};