var lvl = global.level;

energy = 50
if lvl=0 and branch=0 energy=150
if lvl=-1 energy=9990
//display_energy=energy

if lvl=1.06 rain_timer=1
if lvl=2.06 minigame=2
if lvl=1.06 minigame=4
if lvl=3.06 puzzle=1
if minigame=4 {
    lightning=irandom_range(150,300)
    rain_sound = audio_play_sound(sndRain,10,1)
	
}
if minigame == 4 or lvl == 1.11 or code_to_chapter(lvl)==5{
	wind_force = random_range(-3,3)
	wind_force_change_speed = random_range(-0.01,0.01)
	wind_force_change_timer = 300
}

if global.StageTransition = 0 {
    alarm[6] = 1
}else {
    transition = global.StageTransition
    warp_alpha = 1
    alarm[6] = 60
    global.StageTransition = 0
}

//Money
if lvl>-1{
	global.Money=save_read_user(userPath, UserSave.Money,0)
}

//Settings
save_load_users()
