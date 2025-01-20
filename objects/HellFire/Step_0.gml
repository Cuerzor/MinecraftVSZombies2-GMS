event_inherited()

if (unable) {
    shining = false;
}else{
    shining = true;
}




if stopped exit;

fire_image_index += 1;
fire_image_index = fire_image_index mod 32;

if (bean)
{
	if(meteor_summoned == false)
	{
		with (instance_create_depth(x,y-1280,depth,CursedMeteor))
		{
			position_init(other.z,1280)
			yspeed = -64;
		}
		meteor_summoned = true;
	}
}