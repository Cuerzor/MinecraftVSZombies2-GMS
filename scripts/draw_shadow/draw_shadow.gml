
if !NoShadow{
    surface_set_target(global.shadowSurface)
    gpu_set_blendmode_ext(bm_one,bm_one)
    draw_sprite_ext(sprShadow,0,shadow_x,shadow_y,shadow_xscale,shadow_yscale,0,c_black,shadow_alpha)
	gpu_set_blendmode(bm_normal)
    surface_reset_target()
}
