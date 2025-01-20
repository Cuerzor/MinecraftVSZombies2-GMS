/// @param x
/// @param y
/// @param blue
/// @param damage
/// @param speed
/// @param party
/// @param z
/// @param height
/// @param target_x
/// @param target_z
/// @param target_height
/// @param horizontal_direction

audio_play_sound(sndWitherShoot,10,0);
with (instance_create_depth(argument0,argument1,depth,WitherSkull))
{
	is_blue = argument2;
	damage = argument3;
	var total_speed = argument4;
						
	party = argument5
	position_init(argument6,argument7);
					
	var target_x,target_z, ehgt, hdir, vdir, hspd, vspd;
					
	target_x = argument8;
	target_z = argument9;
	ehgt = get_eheight(target_x, target_z) + argument10;
					
	hdir = argument11;//point_direction(x, z, target_x, target_z);
	vdir = point_direction(0, Theight, point_distance(x,z,target_x,target_z), ehgt);
	vspd = lengthdir_y(total_speed,vdir)
	hspd = sqrt(sqr(total_speed) - sqr(vspd));
	xspeed = lengthdir_x(hspd, hdir);
	zspeed = lengthdir_y(hspd, hdir);
	yspeed = vspd ;
}