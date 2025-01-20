/// @param x
/// @param y
/// @param text
/// @param text_color
/// @param outline_size
/// @param outline_color

var using_color = draw_get_color(),
	tx = argument0,
	ty = argument1,
	text = argument2,
	text_color = argument3,
	outline_size = argument4,
	outline_color =argument5,
	;

//draw_set_color(outline_color)
//draw_text(tx-outline_size,ty,text)
//draw_text(tx-outline_size,ty-outline_size,text)
//draw_text(tx-outline_size,ty+outline_size,text)
//draw_text(tx+outline_size,ty,text)
//draw_text(tx+outline_size,ty-outline_size,text)
//draw_text(tx+outline_size,ty+outline_size,text)
//draw_text(tx,ty-outline_size,text)
//draw_text(tx,ty+outline_size,text)


shader_set_outline(outline_color, outline_size, 4096, 4096);
draw_set_color(text_color)
draw_text(tx,ty,text)
draw_set_color(using_color)
shader_reset();

/*
var using_shader = shader_current(),
	using_color = draw_get_color(),
	surface = surface_create(room_width,room_height)
	;

surface_set_target(surface)
draw_clear_alpha(c_white,0)
draw_set_color(argument3)
draw_text(argument0,argument1,argument2)
draw_set_color(using_color)
surface_reset_target()


shader_set(shdrOutlineExt)
var size = shader_get_uniform(shdrOutlineExt,"outlineSize"),
	color = shader_get_uniform(shdrOutlineExt,"outlineColor"),
	texSize = shader_get_uniform(shdrOutlineExt,"textureSize");
shader_set_uniform_f(size,argument4)
shader_set_uniform_f(color,color_get_red(argument5)/255,color_get_green(argument5)/255,color_get_blue(argument5)/255)
shader_set_uniform_f(texSize,room_width,room_height)

draw_surface(surface,0,0)


if using_shader!=-1{
	shader_set(using_shader)
}else{
	shader_reset()
}surface_free(surface)