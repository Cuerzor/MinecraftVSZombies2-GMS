/// @param x
/// @param y
/// @param hr
/// @param vr
/// @param color
/// @param alpha

if global.AllowLighting{

var light_shake,alpha;

if global.DynamicEffect = true{
    light_shake = 0.9+random(0.1)-0.05//sin(current_time mod 6)*0.05
}else light_shake = 1
surface_set_target(global.lightSurface)
alpha  = argument5 * 0.75;
draw_sprite_ext(sprLight,0,argument0,argument1,argument2/45*light_shake,argument3/45*light_shake,0,argument4,alpha)
surface_reset_target()
/*
surface_set_target(global.shadowSurface)
gpu_set_blendmode(bm_subtract)
alpha  = argument5;
draw_sprite_ext(sprLight,0,argument0,argument1,argument2/45*light_shake,argument3/45*light_shake,0,argument4,alpha)
surface_reset_target()

surface_set_target(global.darkSurface)
gpu_set_blendmode(bm_subtract)
alpha  = argument5;
draw_sprite_ext(sprLight,0,argument0,argument1,argument2/45*light_shake,argument3/45*light_shake,0,argument4,alpha)

gpu_set_blendmode(bm_normal)

surface_reset_target()*/
}
