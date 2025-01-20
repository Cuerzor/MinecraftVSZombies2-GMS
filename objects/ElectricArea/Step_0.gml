/// @description Insert description here
// You can write your code in this editor
event_inherited();

if pausing exit;

destroy_timer = timer_go(destroy_timer);
if (destroy_timer <= 0)
{
	instance_destroy();
}

use_shader = irandom(1)

image_xscale = random_range(0.8,1)
image_yscale = random_range(0.8,1)
image_angle = random(360)
image_alpha = random_range(0.5,1)
xsc = random(0.95)
ysc = random(0.95)
ang = random(360)
alp = random_range(0.5,1)
if !instance_exists(owner) instance_destroy()