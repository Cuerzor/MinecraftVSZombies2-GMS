event_inherited();

sprite_index = -1
weapon=0
weaponType=0
image_speed = 0

able = false;

mask_index=sprPlaceable
lilypad=-4
fence = -4
type=0

f=-4



if LevelMain.stage == 2 and x>=level_left_border + 280 && x<level_left_border + 600 && y>=160 && y<480 type=1
position_init(y+72+get_eheight_ground(x),0)
row=get_row(z)
depth=-z+1