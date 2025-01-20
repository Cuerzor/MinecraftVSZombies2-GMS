event_inherited()
pausable = false;

sprite_index=-1

camera_set_view_target(view_camera[0],id)
camera_set_view_border(view_camera[0],400,300)

level_back_timer = 0;
stage_two_timer = 0;
character_start_timer = 0;
move_timer = 0;
mode = 0;

shake=0
shake_x= 0
shake_y= 0
shake_size = 3
sx=x
sy=y
stage=0
setted = 0
moving_time = 0
hasPlot = 0

viewing_field = false;
viewing_field_timer = 0;

if global.level!=-1{
    if global.level=1.02 if global.StarShardFound=0 x=level_center_x
    if global.level=1.07 if global.DriveFound=0 x=level_center_x
    if global.level=2.06 x=level_center_x
}else{
	x = level_center_x
}

