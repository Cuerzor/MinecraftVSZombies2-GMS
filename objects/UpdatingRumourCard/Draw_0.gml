/// @description
#region 更新卡牌

var max_frame = 20;

moving_frame ++;
moving_frame = min(moving_frame, max_frame);

if (!obtained)
{
	changing = (moving_frame >= max_frame and changing_frame < 20)
}
else
{
	changing = false;
}

var white_alpha = 0;
if (changing)
{
	changing_frame ++;
	changing_frame = min(changing_frame, 20);
	white_alpha = sin(changing_frame * pi / 20);
}
if (moving_frame >= max_frame and !changing)
{
	if (!clicked)
	{
		if (mouse_check_button_pressed(mb_left))
		{
			clicked = true;
			moving_frame = 0;
			if (obtained)
			{
				var num = instance_number(RumourCard);
				with (instance_create_depth(-400,0,-821,RumourCard))
				{
					type = other.updating_card;
					order = num;
					depth += order;
				}
			}
		}
	}
}

if (clicked == false)
{
	updating_alpha += 1/max_frame;
	x = lerp(800, 400-72, ease_in_and_out(moving_frame / max_frame));
}
else
{
	updating_alpha -= 1/max_frame;
	x = lerp(400 - 72, 0-144, ease_in_and_out(moving_frame / max_frame));
	if (moving_frame == max_frame)
	{
		instance_destroy();
	}
}

var sprite = RumourCrusher.card_sprite[updating_card],
	image = rumour_card_get_image(updating_card, update_from);
if (changing_frame > 10)
{
	image = rumour_card_get_image(updating_card, update_to);
}

shader_set_brighten_rgba(255,255,255,white_alpha);
draw_sprite(sprite, image, x, y);
shader_reset()
	
draw_set_font(fntYahei28)

draw_set_halign(fa_center)
draw_set_alpha(updating_alpha)
draw_set_color(c_dkgray)
draw_text(400 + 3,75 + 3,RumourCrusher.tips_text + strColon + "\n" + rumour_card_get_name(updating_card, update_to));

draw_set_color(c_white)
draw_text(400,75,RumourCrusher.tips_text + strColon + "\n" + rumour_card_get_name(updating_card, update_to));
draw_set_alpha(1)
draw_set_halign(fa_left)
draw_set_font(fntArial12)
draw_set_color(c_white)
#endregion