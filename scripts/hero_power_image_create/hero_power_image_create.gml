///@params object
var obj = argument0,image = -4;

if (instance_exists(obj))
{
	image = instance_create_depth(obj.x, obj.y, 0, HeroPowerImage);
	with (image)
	{
		self.obj = obj;
		hero_power_image_sync()
	}
}
obj.image = image;
return image;