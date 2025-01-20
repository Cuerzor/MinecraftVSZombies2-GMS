/// @param x
/// @param y
/// @param hr
/// @param vr

with Pool{

var light_shake,alpha,ex,ey;

ex = argument0-left_x
ey = argument1-top_z
alpha  = 1

if global.DynamicEffect = true{
    light_shake = 0.9+random(0.1)-0.05//sin(current_time mod 6)*0.05
}else light_shake = 1

surface_set_target(elec_surface)
draw_sprite_ext(sprLight,0,ex,ey,argument2/45*light_shake,argument3/45*light_shake,0,clr,alpha)
surface_reset_target()

surface_reset_target()
}
