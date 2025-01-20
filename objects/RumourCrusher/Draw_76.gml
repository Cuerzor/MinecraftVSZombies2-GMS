/// @description 绘制光影
// You can write your code in this editor
var fire_center_x = 80,fire_center_y = 500-display_candle_length;

for (var i=0;i<=6;i++){
	fire_center_x += rotary_x(0,-50/12,fire_angle[i],fire_xscale[i],fire_yscale[i])
	fire_center_y += rotary_y(0,-50/12,fire_angle[i],fire_xscale[i],fire_yscale[i])
}

draw_darkness(0.95)
var light_shake = 1;

if global.DynamicEffect = true{
    light_shake = 0.9+random(0.1)-0.05//sin(current_time mod 6)*0.05
}

surface_set_target(global.lightSurface)
draw_sprite_ext(sprLight,0,400,300,300/45,200/45,0,c_white,1)
if burning {
	draw_sprite_ext(sprLight,0,fire_center_x,fire_center_y,150/45*light_shake,150/45*light_shake,0,c_white,1)
}
surface_reset_target()