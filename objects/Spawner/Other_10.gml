/// @description 刷怪

var ember_emitter = part_emitter_create(partSystem)
part_emitter_region(partSystem,ember_emitter,x-32,x+32,y-32,y+32,ps_shape_ellipse, ps_distr_gaussian)
part_emitter_burst(partSystem,ember_emitter,global.partEmber,20)
part_emitter_destroy(partSystem,ember_emitter)
zombie_speed = 0;
with (enemy_create(x,y+40,irandom_range(1,3),party))
{
	position_init(other.z+8,other.height)
}
