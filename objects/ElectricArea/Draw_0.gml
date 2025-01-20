/// @description Insert description here
// You can write your code in this editor

if use_shader == 0{
	draw_sprite_ext(sprElectricArea,0,x,y,image_xscale,image_yscale,image_angle,c_white,image_alpha)
	draw_sprite_ext(sprElectricArea,0,x,y,xsc,ysc,ang,c_white,alp)
}else{
	shader_set(shdrElectric)
	if use_shader == 0{
		draw_sprite_ext(sprElectricArea,0,x,y,image_xscale,image_yscale,image_angle,c_white,image_alpha)
		draw_sprite_ext(sprElectricArea,0,x,y,xsc,ysc,ang,c_white,alp)
		shader_reset()
	}
	shader_reset()
}