/// @description Insert description here
// You can write your code in this editor
move_progress = 0;
original_y = y;
if (stage == 0)
{
	stage = 1;
	alarm[0] = 15;
}
else
{
	RumourCrusher.dialog_timer = 30;
	instance_destroy()
}