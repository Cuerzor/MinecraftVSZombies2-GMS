/// @description Insert description here
// You can write your code in this editor
if (!fading)
{
	if (image_alpha < 1){
		image_xscale -=1/45;
		image_yscale -=1/45;
		image_alpha +=1/15;
	}
}
else
{
	if (image_alpha > 0){
		image_xscale -=1/45;
		image_yscale -=1/45;
		image_alpha -=1/15;
	}
	else
	{
		instance_destroy();
	}
}