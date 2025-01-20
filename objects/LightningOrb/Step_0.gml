event_inherited()

image_speed = 0;
if stopped exit;

if (chance(global.ParticleModifier * ring_scale, 1))
{
	var rad = random(ring_scale * 32),
		dir = random(360);
	part_particles_create(partSystem, x - lengthdir_x(rad,dir),y - lengthdir_y(rad,dir), global.partStatic,1)
}

lightning_index += 1/2;
lightning_index = lightning_index mod 3;
white_lightning_index += 2/3;
white_lightning_index = white_lightning_index mod 3;

ring_float += pi/10;
ring_float = ring_float mod (2*pi)
var scale = 3/8 + 5/8 * (HP / maxHP);
ring_scale = scale + sin(ring_float)*0.07;
white_ring_scale = scale - sin(ring_float)*0.07;

if (bean)
{
	if (upgraded == false)
	{
		audio_play_sound(sndTeslaAttack,10,0);
		upgraded = true;
	}
}