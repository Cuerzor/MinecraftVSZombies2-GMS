event_inherited()
#region 附加效果
var sur1 = surface_create(80,80),
	sur2 = surface_create(80,80);
surface_set_target(sur1)
draw_clear_alpha(c_black,0)
draw_circle(40,40,38,0)
surface_reset_target();

surface_set_target(sur2)
draw_clear(c_black)
gpu_set_blendmode(bm_subtract)
draw_surface(sur1,0,0)
gpu_set_blendmode(bm_normal)
surface_reset_target();

image_surface = sur_create(image_surface,80,80)

if (debuted == true)
{
	surface_set_target(image_surface)
	draw_clear_alpha(c_black,0)
	surface_reset_target()
	#region 镜盾

	if (mirror_shield)
	{
		surface_set_target(image_surface)
		for(var i = 0; i < 5; i++)
		{
			var light_alpha = 0;
			switch (i)
			{
				case 0: light_alpha = mirror_light +1
					break;
				case 1: light_alpha = mirror_light
					break;
				case 2: light_alpha = mirror_light -1
					break;
				case 3: light_alpha = mirror_light +2
					break;
				case 4: light_alpha = mirror_light +1.5
					break;
			}
			draw_set_alpha(max(0,sin(light_alpha)*0.7))
			draw_set_color(c_white)
		
			draw_primitive_begin(pr_trianglestrip)
			draw_vertex(-20 + i*20,80)
			draw_vertex(0 + i*20,0)
			draw_vertex(0 + i*20,80)
			draw_vertex(20 + i*20,0)
			draw_primitive_end()
		}
		surface_reset_target()
	}
	draw_set_alpha(1)
	#endregion

	#region 潜行

	if (stealth)
	{
		surface_set_target(image_surface)
		draw_sprite_ext(sprChessStealth,0,40,40,1/1.8,1/1.8,stealth_angle,c_white,0.9)
		draw_sprite_ext(sprChessStealthSmoke,0,40,40,1/1.8,1/1.8,stealth_angle,c_white,0.8)
		surface_reset_target()
	}
	draw_set_alpha(1)
	#endregion
}

surface_set_target(image_surface)
gpu_set_blendmode(bm_subtract)
draw_surface(sur2,0,0)
gpu_set_blendmode(bm_normal)
surface_reset_target()


surface_free(sur1);
surface_free(sur2);
draw_set_alpha(1)
#endregion