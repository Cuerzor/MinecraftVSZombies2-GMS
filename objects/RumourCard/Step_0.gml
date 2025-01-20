/// @description Insert description here
// You can write your code in this editor
pausing = RumourCrusher.pausing;

clickable = !pausing and RumourCrusher.running and 
			(RumourCrusher.choosing_card_left != type and RumourCrusher.choosing_card_right != type) and 
			RumourCrusher.choosing_card_right < 0 and !RumourCrusher.researching;
image_xscale = 1/3;
image_yscale = 1/3;

if pausing exit;

if RumourCrusher.start x = (x - order * 48)/2 + order * 48;

sprite_index = RumourCrusher.card_sprite[type];
image_index = rumour_card_get_image(type, RumourCrusher.card_state[type])


if (clickable)
{
    //Mouse on Card
    if (instance_position(mouse_x,mouse_y,object_index) == id)
	{
		show_label(3,type,x,y, RumourCrusher.card_state[type]);
    }
	
	if (RumourCrusher.researchable)
	{
		if (mouse_check_button_pressed(mb_left))
		{
			if (rumour_card_get_researchable(type, RumourCrusher.card_state[type]))
			{
				if (point_distance(x + 24,y + 88, mouse_x, mouse_y) < 12)
				{
					rumour_start_research(rumour_card_get_details(type));
				}
			}
		}
	}
}