/// @description
var view_w = display_get_gui_width(),
	view_h = display_get_gui_height();

if (item_scale > 0 )
{
	var item_x = view_w / 2 + item_hpos * 200,
		item_y = view_h / 2 + item_hpos * 150;
	
	draw_sprite_ext(sprCharacterItemSlot, 0, item_x, item_y, item_scale, item_scale, 0, c_white, 1);
	if (item_scale >= 1)
	{
		var item_sprite = sprEmpty
		switch (item_showing)
		{
			case CharacterItem.Newspaper:
				item_sprite = sprCharacterItemNewspaper;
				break;
			case CharacterItem.Chisel:
				item_sprite = sprCharacterItemChisel;
				break;
			case CharacterItem.BrokenBeads:
				item_sprite = sprCharacterItemBrokenBeads;
				break;
		}
		draw_sprite_ext(item_sprite, 0, item_x, item_y, item_scale, item_scale, 0, c_white, 1);
	}
}