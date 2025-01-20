/// @description Insert description here
// You can write your code in this editor
move_progress += 1;
move_progress = min(15, move_progress);
if (stage == 0)
{
	y = lerp(original_y, 300, ease_out(move_progress / 15))
}
if (stage == 1)
{
	y = lerp(original_y, 660, ease_in(move_progress / 15))
}