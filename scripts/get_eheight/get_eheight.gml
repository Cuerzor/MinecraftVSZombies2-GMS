/// @param x
/// @param z

var e;
e=0
if instance_exists(LevelMain)
{
	if LevelMain.stage = 3{
	    if argument0<=level_left_border + level_border_width +400 and argument0>=level_left_border + level_border_width
			e=-0.2*argument0 + 80 + 0.2*(level_left_border + level_border_width)
	    else if argument0<=level_left_border + level_border_width
			e=80
	}
	with Pool {
	    if LevelMain.stage = 2 and argument0>level_left_border + 280 and argument0<level_left_border +600 and get_row(argument1) > 1 and get_row(argument1) < 6{
	        e += (sin(wave+argument0/50)+1)*3
	    }
	}
}
return e;
