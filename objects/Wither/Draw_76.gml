
event_inherited()
drawing_surface = sur_create(drawing_surface,200,200);


surface_set_target(drawing_surface)
draw_clear_alpha(c_white,0)
var imga,Rheada,Lheada,Mheada,xsc,ysc,f, ox, oy;
xsc=1
ysc=1
f= (sign(xsc)== sign(ysc))*2-1
imga=0
ox = 100;
oy = 200;

var Lhead_x,Rhead_x,Mhead_x,
    Lhead_y,Rhead_y,Mhead_y;
	
	Rhead_x=ox+rotary_x(-47,-110,imga,xsc,ysc)
	Rhead_y=oy+rotary_y(-47,-110,imga,xsc,ysc)
	Mhead_x=ox+rotary_x(3,-93,imga,xsc,ysc)
	Mhead_y=oy+rotary_y(3,-93,imga,xsc,ysc)
	Lhead_x=ox+rotary_x(47,-58,imga,xsc,ysc)
	Lhead_y=oy+rotary_y(47,-58,imga,xsc,ysc)

var head_index;

shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);

//Body
draw_sprite_ext(sprWitherBody,0,ox,oy,1,1,imga,image_blend,image_alpha)
//右头
head_index = round((head_direction[2] - 90) / 45);
if (head_index < 0) head_index += 8
draw_sprite_ext(sprWitherHead, head_index, Rhead_x,Rhead_y,2/3,2/3,imga,image_blend,image_alpha)
//主头
if (main_head_sprite == sprWitherHead)
{
	head_index = round((head_direction[0] - 90) / 45);
	if (head_index < 0) head_index += 8
}
else if (main_head_sprite == sprWitherHeadOpen or main_head_sprite == sprWitherHeadShake)
{
	head_index = main_head_index;
}
draw_sprite_ext(main_head_sprite, head_index,Mhead_x,Mhead_y,1,1,imga,image_blend,image_alpha)
//左头
head_index = round((head_direction[1] - 90) / 45);
if (head_index < 0) head_index += 8
draw_sprite_ext(sprWitherHead, head_index,Lhead_x,Lhead_y,2/3,2/3,imga,image_blend,image_alpha)


draw_set_color(c_white)

shader_reset();

surface_reset_target()

if (armored)
{
	var sur1 = surface_create(200,200),
		sur2 = surface_create(200,200),
		sur3 = surface_create(200,200),
		final_sur = surface_create(200,200);
	
	//绘制护甲
	gpu_set_texrepeat(1)
	surface_set_target(sur1)
	draw_clear_alpha(c_white,0)
	draw_primitive_begin_texture(pr_trianglestrip, sprite_get_texture(sprWitherArmor, 0))
	draw_vertex_texture(0,0,armor_left / 116,armor_top / 46)
	draw_vertex_texture(200,0,(armor_left + 200) / 116,armor_top / 46)
	draw_vertex_texture(0,200,armor_left / 116,(armor_top + 200) / 46)
	draw_vertex_texture(200,200,(armor_left + 200) / 116,(armor_top + 200) / 46)
	draw_primitive_end()
	surface_reset_target()
	
	surface_set_target(sur3)
	draw_clear_alpha(c_white,0)
	draw_primitive_begin_texture(pr_trianglestrip, sprite_get_texture(sprWitherArmor, 0))
	draw_vertex_texture(0,0,-armor_left / 116,-armor_top / 46)
	draw_vertex_texture(200,0,(-armor_left + 200) / 116,-armor_top / 46)
	draw_vertex_texture(0,200,-armor_left / 116,(-armor_top + 200) / 46)
	draw_vertex_texture(200,200,(-armor_left + 200) / 116,(-armor_top + 200) / 46)
	draw_primitive_end()
	surface_reset_target()
	
	gpu_set_texrepeat(0)
	
	surface_set_target(sur2)
	draw_clear(c_black)
	gpu_set_blendmode(bm_subtract)
	draw_surface_ext(drawing_surface,-10,-10,1.1,1.1,imga,image_blend,image_alpha)
	draw_surface(drawing_surface,0,0)
	gpu_set_blendmode(bm_normal)
	surface_reset_target()
	
	//把凋灵外部的护甲剪掉
	surface_set_target(sur1)
	gpu_set_blendmode(bm_subtract)
	draw_surface(sur2,0,0)
	gpu_set_blendmode(bm_normal)
	surface_reset_target()
	
	surface_set_target(sur3)
	gpu_set_blendmode(bm_subtract)
	draw_surface(sur2,0,0)
	gpu_set_blendmode(bm_normal)
	surface_reset_target()
	
	surface_set_target(final_sur)
	draw_surface(sur3,0,0)
	draw_surface(drawing_surface,0,0)
	draw_surface(sur1,0,0)
	surface_reset_target()
	
	surface_set_target(drawing_surface);
	draw_clear_alpha(c_white,0);
	draw_surface(final_sur,0,0);
	surface_reset_target();
	
	surface_set_target(sur1)
	draw_clear_alpha(c_white,0)
	surface_reset_target();
	surface_set_target(sur2)
	draw_clear_alpha(c_white,0)
	surface_reset_target();
	surface_set_target(sur3)
	draw_clear_alpha(c_white,0)
	surface_reset_target();
	surface_set_target(final_sur)
	draw_clear_alpha(c_white,0)
	surface_reset_target();
	
	surface_free(sur1);
	surface_free(sur2);
	surface_free(sur3);
	surface_free(final_sur);
}

if (LevelMain.difficulty == game_difficulty.Hard and debuted and !dead)
{
	halo_surface = sur_create(halo_surface, 500, 500);
	surface_set_target(halo_surface)
	
	


	draw_clear_alpha(c_white,0);
	var center_x = 250, center_y = 250;
	for(var circle = 0; circle < 4; circle ++)
	{
		var radius = halo_radius - 50*circle,
			halo_alpha = -4*sqr(radius/200-0.5) + 1;
			
		draw_set_alpha(1 * halo_alpha)
			
		for(var halo = 0; halo < 4; halo ++)
		{
		
			for(var segment = 0; segment < 16; segment ++)
			{
				draw_set_alpha(1 * halo_alpha)	
				draw_primitive_begin_texture(pr_trianglestrip, sprite_get_texture(sprWitherHalo,0))
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[0] + segment*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[0] + segment*90/16 + halo*90), segment /16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[0] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[0] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[0] + segment*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[0] + segment*90/16 + halo*90), segment /16, 1);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[0] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[0] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 1);
				draw_primitive_end()
			}
		}
	
		for(var halo = 0; halo < 4; halo ++)
		{
			for(var segment = 0; segment < 16; segment ++)
			{
				draw_primitive_begin_texture(pr_trianglestrip, sprite_get_texture(sprWitherHalo,1))
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[1] + segment*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[1] + segment*90/16 + halo*90), segment /16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[1] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[1] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[1] + segment*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[1] + segment*90/16 + halo*90), segment /16, 1);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[1] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[1] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 1);
				draw_primitive_end()
			}
		}
		draw_set_alpha(1 * halo_alpha)
		for(var halo = 0; halo < 4; halo ++)
		{
			for(var segment = 0; segment < 16; segment ++)
			{
				draw_primitive_begin_texture(pr_trianglestrip, sprite_get_texture(sprWitherHalo,2))
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[2] + segment*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[2] + segment*90/16 + halo*90), segment /16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[2] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[2] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[2] + segment*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[2] + segment*90/16 + halo*90), segment /16, 1);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[2] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[2] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 1);
				draw_primitive_end()
			}
		}
		/*
		for(var halo = 0; halo < 4; halo ++)
		{
		
			for(var segment = 0; segment < 16; segment ++)
			{
				gpu_set_blendmode(bm_subtract)
				draw_primitive_begin_texture(pr_trianglestrip, sprite_get_texture(sprWitherHalo,3))
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[2] + segment*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[2] + segment*90/16 + halo*90), segment /16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius + 50,halo_angle[2] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius + 50,halo_angle[2] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 0);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[2] + segment*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[2] + segment*90/16 + halo*90), segment /16, 1);
				draw_vertex_texture(center_x + lengthdir_x(radius,halo_angle[2] + (segment + 1)*90/16 + halo*90), center_y + lengthdir_y(radius,halo_angle[2] + (segment + 1)*90/16 + halo*90), (segment + 1)/16, 1);
				draw_primitive_end()
				gpu_set_blendmode(bm_normal)
			}
		}*/
		draw_set_alpha(1)
	}
	draw_set_alpha(1)
	surface_reset_target()
}
