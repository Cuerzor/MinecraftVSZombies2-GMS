/// @description Insert description here
// You can write your code in this editor

if global.AllowLighting and surface_exists(global.darkSurface) and surface_exists(global.lightSurface){
	
	surface_set_target(global.darkSurface)
	shader_set_pure_color(c_white)
	gpu_set_blendmode(bm_subtract)
	draw_surface(global.lightSurface, 0 ,0)
	gpu_set_blendmode(bm_normal)
	shader_reset()
	surface_reset_target()
}