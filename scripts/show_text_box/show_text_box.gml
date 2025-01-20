/// @param type
/// @param lock
/// @param duration

var tb,ret;
tb=-4
ret=0
if instance_exists(TxtBox)
{        
    if !TxtBox.lock 
	{
		tb=TxtBox.id
	}
}
else 
	tb=instance_create_depth(Camera.x-400,Camera.y+192,-820,TxtBox)

if instance_exists(tb){
    tb.type=argument0
    tb.lock=argument1
    tb.destroy_timer=argument2
    ret=1
}
return ret;
