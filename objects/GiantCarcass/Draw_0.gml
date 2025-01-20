/// @description

var center_x = x,
	center_y = y,
	spr = sprGiantCarcass,
	w = sprite_get_width(spr),
	h = sprite_get_height(spr),
	tex = sprite_get_texture(spr, 0);
	


var expand_size = sin(expand);

shader_set_expand(expand_size, w, h, center_x, center_y);
var part_number_h = 10,
	part_number_v = 10,
	left_x = center_x - w / 2,
	top_y = center_y - h / 2,
	single_w = w / part_number_h,
	single_h = h / part_number_v;

for (var ix=0;ix < part_number_h;ix+=1)
{
	draw_primitive_begin_texture(pr_trianglestrip, tex);
    draw_vertex_texture(left_x + ix * single_w , top_y, ix / part_number_h, 0);
    draw_vertex_texture(left_x + (ix + 1) * single_w , top_y, (ix + 1) / part_number_h, 0);
    for (var iy=0;iy < part_number_v;iy+=1)
	{  
        draw_vertex_texture(left_x + ix * single_w , top_y + (iy+1) * single_h, ix / part_number_h, (iy + 1) / part_number_v);
            
        draw_vertex_texture(left_x + (ix + 1) * single_w , top_y + (iy+1) * single_h, (ix + 1) / part_number_h, (iy + 1) / part_number_v);
    }
	draw_primitive_end();
}

shader_reset();