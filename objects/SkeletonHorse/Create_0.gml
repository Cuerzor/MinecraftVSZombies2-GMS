event_inherited()
shadow_xscale=2
HP=400
basic_xspeed=-2/3
privateSpeedBoost=1
maxHP=400
owner = -4

cry_timer=irandom_range(100,200)
texture=2
attack_height=75
skeletal=1
FIleg_angle=0
FOleg_angle=0
HIleg_angle=0
HOleg_angle=0
head_angle=0
neck_angle = 22.5
inGravity = 0
action_init()
horse_action_save()
leg_a=0
head_a=0
if (LevelMain.difficulty == game_difficulty.Easy)
	jump_times = 0
if (LevelMain.difficulty == game_difficulty.Normal)
	jump_times = 1
if (LevelMain.difficulty == game_difficulty.Hard)
	jump_times = 2


body_index = 0



jumping = 0
jump_target = x
origin_x = x
running = 1

gallop_sound = -4