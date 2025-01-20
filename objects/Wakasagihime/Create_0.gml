event_inherited()

cold_resistance = 1
pro_water = 1

order=0

action=-4
actiontimer=90
actionFrame=0
actPausing=0

target_x=x
target_z=z

death=0
x_offset=0

head_x=x
head_y=y
head_index = 0

body_x=x
body_y=y



tail_index = 0

position_init(y,0)
row=get_row(z)



Rarm_x=x
Rarm_y=y

Larm_x=x
Larm_y=y

tail_x = x
tail_y = y

//wakasagihime_action_save()

//
{
    action = 3
    actionFrame = 50
    image_angle=-10
    head_angle=-10
    body_angle=-10
    Rarm_angle=-100
    Larm_angle=-100
    tail_angle=15
    wakasagihime_action_play(0)
    yspeed = 27

    with instance_create_depth(x+10,y,depth,WaterColumn){
        other.column = id
        position_init(other.z,other.height)
        party = other.party
        short =1
        audio_play_sound(sndLaunch,10,0)
    }
}

mode=0
HP=3000
maxHP=3000

water_length = 0
water_sound = -4
water_x = x
water_position = 0
column = -4

texture=1
party=!global.OwnParty

