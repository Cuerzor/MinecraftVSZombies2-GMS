/// @description Insert description here
// You can write your code in this editor

//draw_surface(pool_surface,left_x,top_z)

image_blend=c_white

var pool_x,pool_y;
pool_x = left_x;
pool_y = top_z;
elec_surface = sur_create(elec_surface,right_x-left_x,bottom_z-top_z)

var vertex_x,
	vertex_y,
	texcoord_x,
	texcoord_y;
	
var hwarp = 0,
	vwarp = 0;

var tex,tex2,tex3,alpha;
tex = sprite_get_texture(sprPool,0)

if LevelMain.nightmare = 1{
    image_blend = c_red
    tex2=sprite_get_texture(sprPoolShade,1)
}else{
    tex2=sprite_get_texture(sprPoolShade,0)
}

tex3 = sprite_get_texture(sprWaterCaustic,0)


var part_number_h = 20,
	part_number_v = 20,
	width = 320,
	height = 320,
	part_width = width / part_number_h,
	part_height = width / part_number_h,
	warp_size = 10;

if global.DynamicEffect{
	draw_set_color(image_blend)
	
	#region 池子本体
	/*for (var t=0;t<=1;t+=1)
	{
		for (var ix = 0; ix < part_number_h; ix++)
		{
			if (t == 0) 
			{
				draw_primitive_begin_texture(pr_trianglestrip,tex)
			}
			else if (t == 1) 
			{
				draw_set_alpha(0.5)
				draw_primitive_begin_texture(pr_trianglestrip,tex2)
			}
    
		    draw_vertex_texture(pool_x + ix * part_width, pool_y,ix / part_number_h, 0)
		    draw_vertex_texture(pool_x + (ix + 1) * part_width, pool_y, (ix + 1) / part_number_v, 0)
		    for (var iy = 0; iy < part_number_v; iy++)
			{
		            hwarp = sin(iy) * sin(warp_x) * warp_size;
		            if (ix <= 0) 
						hwarp = 0;
		            vwarp = sin(ix) * sin(warp_y) * warp_size;
		            if (iy >= part_number_v - 1)
						vwarp = 0;
					
					vertex_x = pool_x + ix * part_width + hwarp;
					vertex_y = pool_y + (iy + 1) * part_height + vwarp;
					texcoord_x = ix / part_number_h;
					texcoord_y = (iy + 1) / part_number_v;
					
		            draw_vertex_texture(vertex_x, vertex_y, texcoord_x, texcoord_y);
            
		            hwarp = sin(iy) * sin(warp_x) * warp_size;
		            if (ix >= part_number_v - 1)
						hwarp = 0;
		            vwarp = sin(ix + 1) * sin(warp_y) * warp_size;
		            if (iy >= part_number_v - 1)
						vwarp = 0;
					
					vertex_x = pool_x + (ix + 1) * part_width + hwarp;
					vertex_y = pool_y + (iy + 1) * part_height + vwarp;
					texcoord_x = (ix + 1) / part_number_h;
					texcoord_y = (iy + 1) / part_number_v;
					
		            draw_vertex_texture(vertex_x, vertex_y, texcoord_x, texcoord_y);
			}
			draw_primitive_end()
		}
	}
	*/
	
	shader_set(shdrPool);
	var uniform = shader_get_uniform(shdrPool, "warp_Offset");
	shader_set_uniform_f(uniform, warp_x, warp_y);
	
	
	draw_sprite_ext(sprPool,0,pool_x,pool_y,320 / sprite_get_width(sprPool), 320 / sprite_get_height(sprPool),0,image_blend,1);
    if (LevelMain.nightmare == 1)
	{
        draw_sprite_ext(sprPoolShade,1,pool_x,pool_y, 320 / sprite_get_width(sprPoolShade), 320 / sprite_get_height(sprPoolShade),0,image_blend,0.5);
    }  
	else 
	{
		draw_sprite_ext(sprPoolShade,0,pool_x,pool_y, 320 / sprite_get_width(sprPoolShade), 320 / sprite_get_height(sprPoolShade),0,image_blend,0.5);
	}
	
	shader_reset();
	draw_set_alpha(1)


	draw_surface(elec_surface,left_x,top_z)
	#endregion

	#region 焦散线
    hwarp = 0;
	vwarp = 0;
		
    gpu_set_texrepeat(1);
	
	shader_set(shdrPoolCaustic);
	var uniform = shader_get_uniform(shdrPoolCaustic, "texcoord_Offset"),
		uniform2 = shader_get_uniform(shdrPoolCaustic, "warp_Offset");
	shader_set_uniform_f(uniform, caustic_x, caustic_y);
	shader_set_uniform_f(uniform2, warp_x, warp_y);
	/*
    for(ix=0;ix < part_number_h;ix+=1)
	{
		
	    draw_primitive_begin_texture(pr_trianglestrip,tex3);
		
		draw_set_alpha(0);
	    draw_vertex_texture(pool_x + ix * part_width, pool_y, ix / part_number_h + caustic_x, caustic_y)
	    draw_vertex_texture(pool_x + (ix + 1) * part_height, pool_y, (ix + 1) / part_number_v + caustic_x, caustic_y)
	    for (iy = 0; iy < part_number_v; iy++)
		{
	        alpha = 0.5;
			if ix = 0 or ix == part_number_h -1 
				alpha = 0;
			else if ix = 1 or ix == part_number_h -2 
				alpha *= 0.5;
		
	        if iy = 0 or iy == part_number_v -1 
				alpha = 0;
	        else if iy = 1 or iy == part_number_v -2 
				alpha *= 0.5;
				
	        draw_set_alpha(alpha)
			
	        hwarp=sin(iy) * sin(warp_x) * warp_size;
	        vwarp=sin(ix) * sin(warp_y) * warp_size;
            
			vertex_x = pool_x + ix * part_width + hwarp;
			vertex_y = pool_y + (iy + 1) * part_height + vwarp;
			texcoord_x = ix / part_number_h + caustic_x;
			texcoord_y = (iy + 1) / part_number_v + caustic_y;
            
	        draw_vertex_texture(vertex_x, vertex_y, texcoord_x, texcoord_y);
            
	        hwarp=sin(iy) * sin(warp_x) * warp_size;
	        vwarp=sin(ix + 1) * sin(warp_y) * warp_size;
			
			vertex_x = pool_x + (ix + 1) * part_width + hwarp;
			vertex_y = pool_y + (iy + 1) * part_height + vwarp;
			texcoord_x = (ix + 1) / part_number_h + caustic_x;
			texcoord_y = (iy + 1) / part_number_v + caustic_y;
	        draw_vertex_texture(vertex_x, vertex_y, texcoord_x, texcoord_y);
	    }
		
    }
	*/
	
    draw_sprite_ext(sprWaterCaustic,0, pool_x, pool_y,320 / sprite_get_width(sprWaterCaustic) ,320 / sprite_get_height(sprWaterCaustic), 0, image_blend, 1);
	shader_reset();
	gpu_set_texrepeat(0)
	#endregion
}
else
{
    draw_sprite_ext(sprPool,0,pool_x,pool_y,1,1,0,image_blend,1)
	draw_surface(elec_surface,left_x,top_z)
    if LevelMain.nightmare = 1
	{
        draw_sprite_ext(sprPoolShade,1,pool_x,pool_y,1,1,0,c_white,0.5)
    }  
	else 
	{
		draw_sprite_ext(sprPoolShade,0,pool_x,pool_y,1,1,0,c_white,0.5)
	}
    //draw_sprite_ext(sprWaterCaustic,1,pool_x,pool_y,1,1,0,c_white,0.5)
    
}

draw_set_color(c_white)