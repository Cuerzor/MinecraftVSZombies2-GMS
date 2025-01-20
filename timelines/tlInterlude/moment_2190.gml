if global.entering = 0 {
    level_goto(roomTeruharijou,3.01)
    global.StageTransition = 1
}
if global.entering = 1 {
    level_goto(roomMausoleum,4.01)
    global.StageTransition = 1
}
music_set_volume(-1,0)

