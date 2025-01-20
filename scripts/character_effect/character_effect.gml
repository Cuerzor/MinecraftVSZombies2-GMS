/// @param sounds
/// @param lights
/// @param shakes
/// @param [shake_size]



var sound,light,shake,shake_size,audio;
sound = -4;
light = 0;
shake = 0;
shake_size = 5;
audio = noone;

if argument_count > 0{
	sound = argument[0]
}
if argument_count > 1{
	light = argument[1]
}
if argument_count > 2{
	shake = argument[2]
}
if argument_count > 3{
	shake_size = argument[3]
}

if sound>0 
	audio = audio_play_sound(sound,10,0)

color_screen_set_color(1, c_white);
color_screen_set_alpha(1, 1);
if (light < 0)
{
	color_screen_set_time(1, true, 1);
}
else
{
	color_screen_set_time(1, false, light);
}

if Character.position == 0{
    Camera.shake= shake
}
if Character.position == 1{
    Map.shake= shake
	Map.shake_size = shake_size
}if Character.position == 3{
    Store.shake= shake
    Store.shake_size = shake_size
}
if Character.position == 4{
    RumourCrusher.shake= shake
    RumourCrusher.shake_size = shake_size
}
if Character.position == 5{
    PlotRoom.shake= shake
    PlotRoom.shake_size = shake_size
}

return audio;