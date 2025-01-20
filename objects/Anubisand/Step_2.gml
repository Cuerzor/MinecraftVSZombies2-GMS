/// @description Insert description here
// You can write your code in this editor
event_inherited()
if !pausing
{
	if !dead float_a += 0.5*speedModifier
	float_a = float_a mod (2*pi)
}
position_update(sin(float_a)*2)