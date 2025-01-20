///@params object
var obj = argument0,image = -4;

if (instance_exists(obj))
{
	image = instance_create_depth(obj.x, obj.y, -1100, HeroImage);
	with (image)
	{
		self.obj = obj;
		origin_x = obj.x
		origin_z = obj.z
		hero_image_sync()
	}
}
obj.image = image;
return image;