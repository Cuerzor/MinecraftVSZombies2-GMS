if !stop {
    if room=roomHalloweenMap{
        Map.stop=1
        if get_next_level(2)=0{
            global.Plot=1.11
            Map.alarm[0] = 1
        }else room_goto(roomDreamlandMap)
    }else room_goto(roomHalloweenMap)
}

