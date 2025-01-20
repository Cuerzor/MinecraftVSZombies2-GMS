#region 表面列表
if (ds_exists(familiar_surface_list, ds_type_list))
{
	for (var i = 0; i < ChessType.Length; i++)
	{
		var sur = familiar_surface_list[| i];
		if (sur == undefined )
			sur = noone;
		if (!surface_exists(sur))
		{
			var sur1 = surface_create(144,144),
				sur2 = surface_create(144,144);
			surface_set_target(sur1)
			draw_clear_alpha(c_black,0)
			if (chess_get_card_type(i) == ChessCardType.Spell)
			{
				draw_rectangle(4,0,surface_get_width(sur1)-4,surface_get_height(sur1),0)
			}
			else
			{
				draw_circle(surface_get_width(sur1)/2,surface_get_height(sur1)/2,surface_get_width(sur1)/2-2,0)
			}
			surface_reset_target();

			surface_set_target(sur2)
			draw_clear(c_black)
			gpu_set_blendmode(bm_subtract)
			draw_surface(sur1,0,0)
			gpu_set_blendmode(bm_normal)
			surface_reset_target();

			var image_surface = surface_create(144,144)

			surface_set_target(image_surface)
			draw_clear_alpha(c_white,1)
			draw_sprite_ext(sprChessPictures,i-1,0,0,1,1,0,c_white,1)

			gpu_set_blendmode(bm_subtract)
			draw_surface(sur2,0,0)
			gpu_set_blendmode(bm_normal)
			surface_reset_target()

			surface_free(sur1);
			surface_free(sur2);

			draw_set_alpha(1)
			familiar_surface_list[| i] = image_surface;
		}
	}
}
#endregion

#region 英雄表面列表
if (ds_exists(hero_surface_list, ds_type_list))
{
	for (var i = 0; i < ChessHeroType.Length; i++)
	{
		var sur = hero_surface_list[| i];
		if (sur == undefined )
			sur = noone;
		if (!surface_exists(sur))
		{
			var sur1 = surface_create(144,166),
				sur2 = surface_create(144,166),
				image_surface = surface_create(144,166);
			surface_set_target(sur1)
			draw_clear_alpha(c_black,0)
			draw_sprite(sprChessHeroFrameMaskLarge,0,72,83)
			surface_reset_target();

			surface_set_target(sur2)
			draw_clear(c_black)
			gpu_set_blendmode(bm_subtract)
			draw_surface(sur1,0,0)
			gpu_set_blendmode(bm_normal)
			surface_reset_target();

			

			surface_set_target(image_surface)
			draw_clear_alpha(c_white,1)
			draw_sprite_ext(sprChessHeroPictures,i,-10,0,1,1,0,c_white,1)

			gpu_set_blendmode(bm_subtract)
			draw_surface(sur2,0,0)
			gpu_set_blendmode(bm_normal)
			surface_reset_target()

			surface_free(sur1);
			surface_free(sur2);

			draw_set_alpha(1)
			hero_surface_list[| i] = image_surface;
		}
	}
}
#endregion