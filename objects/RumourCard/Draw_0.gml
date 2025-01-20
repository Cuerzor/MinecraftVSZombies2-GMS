/// @description Insert description here
// You can write your code in this editor
draw_self();

var details = false;
if (RumourCrusher.researchable == true)
{
	if (rumour_card_get_researchable(type, RumourCrusher.card_state[type]))
	{
		details = true;
	}
}

if (details)
{
	var blend = c_white;
	if (!clickable)
		blend = c_dkgray;
	draw_sprite_ext(sprRumourCardDetailsButton,0,x + 24,y + 88,1,1,0,blend, 1);
}

if (!clickable)
{
	draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale, image_angle, c_black,0.5);
}