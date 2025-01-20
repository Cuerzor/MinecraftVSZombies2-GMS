/// @param suspension
/// @param height_offset

//if debug_mode=0 

var allow = 1;
if (instance_exists(LevelMain))
{
	allow = !pausing
}
Eheight=get_eheight(x,z)
if allow {
    z+=zspeed
    height+=yspeed
	x+=xspeed
    if argument0=1 height+=Eheightprevious-Eheight
}

Theight=height+Eheight
ground=z-Eheight
y=ground-height+argument1

if allow Eheightprevious=Eheight
