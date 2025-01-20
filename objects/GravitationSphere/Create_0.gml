/// @description Insert description here
// You can write your code in this editor
event_inherited()
type = 0;
NoShadow = 1;
enemy_number = 0;
bullet_number = 0;
enemy_confirmed = 0;
live_timer = 5;

circle_radius = 120;
for(var i=0; i< 3; i++)
{
	ring_xscale[i] = random_range(0,1);
	ring_yscale[i] = random_range(0,1);
}

ring_angle = 0;

light_alpha = 0;
for(var i=0; i< 10; i++)
{
	light_line_alpha_a[i] = random_range(0,pi);
	light_line_angle[i] = random_range(0,360);
}

partSystem = -4;
partSystem = ps_create(partSystem, depth);

directional = false;