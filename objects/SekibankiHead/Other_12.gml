action_mode = 2
audio_play_sound(sndLaser1,10,0)
shooting_laser = 1
flying_originx = x
flying_originz = z
var dir;
dir = random_range(0,360)
move_xspeed = lengthdir_x(9,dir)
move_zspeed = lengthdir_y(9,dir)

