event_inherited()
height=80
HP=200
maxHP=200
basic_xspeed=3
basic_zspeed=3
harmless = 1

texture=4
image_speed=1
skeletal=0
type = 65
mode = 1
cry_timer = irandom_range(3,10)
motion_change_timer = 30
if !audio_is_playing(sndBoon) audio_play_sound(sndBoon,10,0)

leaving = false
leave_timer = 900