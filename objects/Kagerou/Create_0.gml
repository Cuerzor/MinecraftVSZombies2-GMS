event_inherited()

order=0
awake = 0

action=-4
actionFrame=0
actPausing=0
actiontimer=90

x_offset=0
leg_height = 44
wolf_index = 0
head_angle=0
body_angle=0
skirt_angle = 0
skirt_xscale = 1
skirt_yscale = 1
RUarm_angle=-25
LUarm_angle=25
RLarm_angle=-50
LLarm_angle=-50

kagerou_action_save()

position_init(y,0)
y= ground-height
row=get_row(z)

audio_play_sound(sndKagerouWolf,10,0)
charging = 1
charging_x = x-300
charging_z = z
charging_times = 0

mode=0
HP=7000
maxHP=7000

texture=1
party=!global.OwnParty

skirt_sprite = sprKagerouSkirt
head_sprite = sprKagerouHead
transform_index = 6
ready_to_charge = 0
for(var i=0;i<=15;i++){
	phantom_x[i] = x
	phantom_y[i] = y
}