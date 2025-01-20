switch (index)
{
	case 0:
		for (i=3;i>=0;i-=1){
		    draw_sprite(sprPainting01,i,painting_position[i+1],0)
		}


		var sur1;
		sur1 = surface_create(800,600)
		surface_set_target(sur1)
		draw_clear(c_black)
		gpu_set_blendmode(bm_subtract)
		draw_sprite_ext(sprLight,0,room_width/2,room_height/2,7,7,0,c_white,1)
		gpu_set_blendmode(bm_normal)
		surface_reset_target()

		draw_surface(sur1,0,0)
		surface_free(sur1)
		break;
	
	case 1:
		for (i=3;i>=0;i-=1){
		    draw_sprite(sprPainting02,i,painting_position[i+1],0)
		}
		
}



draw_set_alpha(0.3)
draw_rectangle_color(0,520,room_width,600,c_black,c_black,c_black,c_black,0)
draw_set_alpha(1)

draw_set_font(fntYahei16)
draw_text_outline_ext(16,544,string_copy(text[current_text],0,text_index),c_black,2,make_color_rgb(219,197,122))
draw_set_font(fntArial12)

draw_set_alpha(1-light_alpha+random(0.1))
draw_rectangle_color(0,0,room_width,room_height,c_black,c_black,c_black,c_black,0)
draw_set_alpha(1)

draw_sprite_ext(spr[1],index,400,185,1,1,0,c_white,alpha[1])
draw_sprite_ext(spr[2],index,400,288,1,1,0,c_white,alpha[2])
draw_sprite_ext(spr[3],index,400,335,1,1,0,c_white,alpha[3])



