/// @description Insert description here
// You can write your code in this editor
event_inherited();
if pausing exit;

image_xscale +=0.2*xsc
image_yscale +=0.2*ysc
image_alpha-=1/40
if image_alpha<=0 instance_destroy()