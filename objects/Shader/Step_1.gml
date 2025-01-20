global.lightSurface = sur_create(global.lightSurface,1400,600);
global.darkSurface = sur_create(global.darkSurface,1400,600);

surface_set_target(global.darkSurface)
draw_clear_alpha(c_black,0)
surface_reset_target()

surface_set_target(global.lightSurface)
draw_clear_alpha(c_white,0)
surface_reset_target()
if room == roomTeruharijou and global.AllowLighting {
	if (global.level == 3.11){
		var light_sur = surface_create(1400,600);
		surface_set_target(light_sur)
		draw_clear_alpha(c_black,0)
		draw_set_alpha(twilight_alpha * light_alpha)
		draw_sprite(sprTwilight,0,level_left_border,0)
		draw_sprite(sprTwilight,0,level_left_border,0)
		draw_sprite(sprTwilight,0,level_left_border,0)
		draw_set_alpha(1)
		
		gpu_set_blendmode_ext_sepalpha(bm_src_alpha,bm_inv_src_alpha,bm_one,bm_one)
		for(var i=0;i<4;i++){
			var xx;
			switch (i){
				case 0:xx = 96;break;
				case 1:xx = 250;break;
				case 2:xx = 450;break;
				case 3:xx = 610;break;
			}
			draw_primitive_begin_texture(pr_trianglestrip,sprite_get_texture(sprTwilightShine,0))
			
			for(var j=0;j<136;j++){
				draw_set_alpha(max(sin(shine_a[floor(i*8 + j/17)]), 0) * light_alpha)
				draw_vertex_texture(xx+level_left_border+j,0,j/136,0)
				draw_vertex_texture(xx+level_left_border+j,240-(sin(j/136*(pi*2)*8 + pi/2)*120+120),j/136,1)
			}
			draw_primitive_end()
			draw_set_alpha(1)
	

		}
		
		var light_offset = 50;
		gpu_set_blendmode(bm_subtract)
		draw_set_color(c_black)
		draw_rectangle(0,0,cloud_x + light_offset,600,0);
		for(var line_x = 1; line_x <= 10; line_x++)
		{
			draw_set_alpha(1-line_x/10)
			draw_line(cloud_x +line_x + light_offset,0,cloud_x+line_x + light_offset,600)
		}
		draw_set_alpha(1)
		draw_rectangle(1400,0,1400-cloud_x + light_offset,600,0);
		for(var line_x = 1; line_x <= 10; line_x++)
		{
			draw_set_alpha(1-line_x/10)
			draw_line(1400-cloud_x-line_x + light_offset,0,1400-cloud_x-line_x + light_offset,600)
		}
		draw_set_color(c_white)
		gpu_set_blendmode(bm_normal)
		
		draw_set_alpha(1)
		surface_reset_target()
		
		
		
		surface_set_target(global.lightSurface)
		gpu_set_blendmode_ext_sepalpha(bm_src_alpha,bm_inv_src_alpha,bm_one,bm_one)
		draw_surface(light_sur,0,0)
		gpu_set_blendmode(bm_normal)
		surface_reset_target()
		
		surface_free(light_sur)
	}
}