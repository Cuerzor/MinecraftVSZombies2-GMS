seirensen_a += 0.1
seirensen_a = seirensen_a mod (2*pi)
seirensen_y = sin(seirensen_a)*2+32

if !stop and room!=roomMainMap{
	if mouse_wheel_up(){
	    if view_xscale>1 {
	        view_xscale-=1/10
	        x+=(mouse_x-x)/10
	    }
	    if view_yscale>1 {
	        view_yscale-=1/10
	        y+=(mouse_y-y)/10
	    }
		camera_set_view_size(view_camera[0],view_xscale*ResolutionWidth,view_yscale*ResolutionHeight)
	}
	if mouse_wheel_down(){
    
	    if view_xscale<2 {
	        view_xscale+=1/10
	        x-=(mouse_x-x)/10
	    }
	    if view_yscale<2 {
	        view_yscale+=1/10
	        y-=(mouse_y-y)/10
			
	    }
		camera_set_view_size(view_camera[0],view_xscale*ResolutionWidth,view_yscale*ResolutionHeight)
	}
}

if (entering > 0){
	stop = 1
	//camera_set_view_size(view_camera[0],max(0,camera_get_view_width(view_camera[0])-16),max(0,camera_get_view_height(view_camera[0])-12))
	view_xscale -= 0.02
	view_yscale -= 0.02
	view_xscale = max(0,view_xscale)
	view_yscale = max(0,view_yscale)
	y=max(y,15+camera_get_view_height(view_camera[0])/2)
	y=min(y,615-camera_get_view_height(view_camera[0])/2)
	musicVolumeSpeed = -1/30
	black_alpha+=1/60
	if (entering == 1){
	    mp_linear_step(430,30,10,1)
	    
	}else if (entering == 2)
	{
		//mp_linear_step(32,400,10,1)
	}
	if black_alpha>=1 {
	    room_goto(roomInterlude)
	    global.entering = entering - 1
	}
}
else{
    x=max(400*view_xscale,x)
    y=max(300*view_yscale,y)
    x=min(room_width-400*view_xscale,x)
    y=min(room_height-300*view_yscale,y)
}

if (transition == 1)
{
	if (black_alpha > 0)
	{
		black_alpha -= 1/60;
	}else{
		event_user(0);
		transition = 0;
	}
}

event_inherited()

if (shake_x=0)sx=x
if (shake_y=0)sy=y

//view_wview[0]=min(view_wview[0],room_width)
//view_hview[0]=min(view_hview[0],room_height)
//view_wview[0]=max(view_wview[0],800)
//view_hview[0]=max(view_hview[0],600)
if !special warp_alpha-=1/90
if special=1 {
    if warp_alpha<1 warp_alpha+=1/90 else special=0
}



if special=2 {
    warp_alpha+=1/90 
    if warp_alpha=1
		level_goto(roomDreamland,2.01)
    global.Plot = 0
    global.StageTransition = 2
}
camera_set_view_border(view_camera[0],camera_get_view_width(view_camera[0])/2,camera_get_view_height(view_camera[0])/2)

with BackButton stop=other.stop
with LevelButton stop=other.stop
with RumourCandle stop=other.stop
with Dreamkey stop=other.stop

#region 确定对话人物
if (global.Plot>0 and global.Plot<13) or (floor(global.Plot)==13 and room=roomMainMap) {
    stop=1
}else {
    alarm[0]=150
}

#endregion

if (shake> 0){
    shake_x = random_range(-shake_size/2, shake_size/2);
    shake_y = random_range(-shake_size/2, shake_size/2);
    shake -= 1
    alarm[1] = 1
    x=sx+shake_x
    y=sy+shake_y
}
else
{
    shake_x = 0
    shake_y = 0
    x=sx
    y=sy
}
    
//进入谣言粉碎者
if (entering_crusher == true)
{
	spinning_souls_angle += 20;
	spinning_souls_angle = spinning_souls_angle mod 360;
	stop = 1
	if (musicVolumeModifier <= 0)
	{
		music_stop_all()
		music_set_volume(1,0)
	}
	if (move_progress == 0)
	{
		original_x = x;
		original_y = y;
	}
	move_progress += 1;
	move_progress = min(30, move_progress);
	x = lerp(original_x, RumourCandle.x, ease_in_and_out(move_progress / 30));
	y = lerp(original_y, RumourCandle.y, ease_in_and_out(move_progress / 30));
	if (circle_radius >= 3000)
	{
		black_alpha += 1/45;
		if (black_alpha >=2)
		{
			room_goto(roomRumourCrusher);
		}
	}else if (move_progress >= 30)
	{
		circle_radius += circle_radius/3+0.001;
		if (circle_radius > 200 and circle_radius < 400 and !audio_is_playing(sndSwoosh))
		{
			audio_play_sound(sndSwoosh,10,0)
		}
	}
	
}
warp_alpha = clamp(warp_alpha, 0, 1);

if (stop)
{
	speed = 0;
	moving = 0;
}