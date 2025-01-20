endless = 0
pausable = 0
row_count=5
if room=roomDreamland or room=roomSandbox2
    row_count=6
else if room=roomSandbox4 or room=roomMausoleum
    row_count=4
event_inherited()

warp_alpha=-1
death_alpha=0
dark_alpha = 0

difficulty = global.Difficulty

transition = 0

ReadySetWeapon=0

inputing_string = ""

branch=0
choosing=1
shard_count=0

portal=0
death=0
died=0

LoadMusic=0
MusicPositon=0
Loading=0
times=3

travel_sound_played = 0

wind_force = 0
wind_force_change_speed = 0
wind_force_change_timer = 0

showLevelName=0

NOTIME=0
NOME=0
PUTLILYPAD=0
NOPUTONWATER_MTNT = false;
NOPUTONWATER_GB = false;
NOPUTONWATER_SB = false;
NOPUTONWATER_NTS = false;

NOPUTONLAND_LP=0
NOPUTONLAND_VH=0
NOPUTONSPAWNER = 0;
ONLYONSPAWNER = 0;
UPGRADE_SD=0
UPGRADE_AGB=0
UPGRADE_GD = 0
UPGRADE_DS=0
DREAMSILK = 0

pausing=0
paused = 0;
clear=0

if global.level=-1 energy=9990
energy=50
//display_energy=energy

for(var i=1;i<=120;i++){
	
	switch(card_get_cooldown(i)){
		case 1:card_reload_time[i]=1
		break;
		case 2:card_reload_time[i]=600
		break;
		case 3:card_reload_time[i]=1050
		break;
	}
	card_reload_progress[i]=0
}
card_command_reload_time = 1;
card_command_reload_progress = 0

lightning=-4
rain_timer=-1
minigame=0
puzzle = 0
view_reverse_time = 0
view_reset_time = 0;
dancing_music_timer = -1;
points_pitch = 1
points_pitch_reset_timer = 0
coin_pitch = 1
coin_pitch_reset_timer = 0
rain_sound = noone;

snow_screen = 0;
time = 1
delete_save = 1

#region 创建房子和门精灵层
if room != roomDancingRoom{
house_layer = layer_create(1)
house_cover_layer = layer_create(-360)
house_sprite = layer_sprite_create(house_layer,0,0,sprHouse)
house_cover_sprite = layer_sprite_create(house_cover_layer,0,0,sprHouseCover)
house_door_sprite = noone;
house_door_back_sprite = noone;
switch (room){
	case roomPrologue:
		layer_sprite_index(house_sprite,0)
		layer_sprite_index(house_cover_sprite,0)
		house_door_sprite = layer_sprite_create(house_cover_layer,91,193,sprDoor)
	break;
	case roomHalloween:
		layer_sprite_index(house_sprite,1)
		layer_sprite_index(house_cover_sprite,1)
		house_door_sprite = layer_sprite_create(house_cover_layer,91,193,sprEmpty)
	break;
	
	case roomDreamland: case roomSandbox2:
		layer_sprite_index(house_sprite,0)
		layer_sprite_index(house_cover_sprite,2)
		house_door_sprite = layer_sprite_create(house_cover_layer,91,193,sprDoor)
	break;
	
	case roomTeruharijou: case roomSandbox3:
		layer_sprite_index(house_sprite,2)
		layer_sprite_index(house_cover_sprite,4)
		house_door_sprite = layer_sprite_create(house_cover_layer,89,118,sprDoor)
		layer_sprite_index(house_door_sprite,1)
	break;
	
	case roomMausoleum: case roomSandbox4:
		layer_sprite_index(house_sprite,3)
		layer_sprite_index(house_cover_sprite,5)
		house_door_sprite = layer_sprite_create(house_cover_layer,28,199,sprMausoleumDoor)
		door_back_layer = layer_create(-201)
		house_door_back_sprite = layer_sprite_create(door_back_layer,57,146,sprMausoleumDoorBack)
		layer_sprite_speed(house_door_back_sprite,0)
	break;
}

layer_sprite_speed(house_sprite,0)
layer_sprite_speed(house_cover_sprite,0)
layer_sprite_speed(house_door_sprite,0)

}
#endregion

#region 噩梦
nightmare = 0
if get_next_level(2)>=9 and get_next_level(2)<=11 and code_to_chapter(global.level)= 2{
    nightmare = 1
    layer_background_visible(layer_background_get_id(layer_get_id("Background")),0)
    layer_background_visible(layer_background_get_id(layer_get_id("Nightmare")),1)
	layer_sprite_index(house_cover_sprite,3)
}
#endregion

dancing_started = 0
dancing_score = 0
dancing_target_score = 0


if global.level=-1
{
	global.ps_above=part_system_create()
	part_system_depth(global.ps_above,-700)
}

instance_create_depth(0,0,10,Shadow)
instance_create_depth(0,0,-710,Shader)
