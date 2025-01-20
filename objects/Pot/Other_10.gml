/// @description 重生
var pe;
pe=part_emitter_create(partSystem)
part_emitter_region(partSystem,pe,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
part_emitter_burst(partSystem,pe,global.partSmoke,10 * global.ParticleModifier)
part_emitter_destroy(partSystem,pe)
with (enemy_create(x,y,EnemyType.ShikaisenZombie, party))
{
	position_init(other.z,other.height)
	HP = other.HP;
}
instance_destroy()