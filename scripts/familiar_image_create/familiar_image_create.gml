///@params object
var obj = argument0,image = -4;

if (instance_exists(obj))
{
	image = instance_create_depth(40 + obj.rank*80, ((8 - WeaponChess.row_count) * 40) + (obj.row-1) * 80 + 40, -700, FamiliarImage);
	with (image)
	{
		self.obj = obj;
		origin_x = obj.x
		origin_z = obj.z
		familiar_image_sync()
		pounce = 0;
	}
}
obj.image = image;
return image;