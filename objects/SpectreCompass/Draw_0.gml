/// @description Insert description here
// You can write your code in this editor
draw_self();
draw_sprite_ext(sprSpectreCompassPointer,0,x,y,image_xscale,image_yscale,image_angle + pointer_angle, image_blend,image_alpha);
var wing_x = x + rotary_x(-78,0,image_angle,image_xscale,image_yscale),
	wing_y = y + rotary_y(-78,0,image_angle,image_xscale,image_yscale);
draw_sprite_ext(sprSpectreCompassWing,0,wing_x,wing_y,image_xscale,image_yscale,image_angle + wing_angle, image_blend,image_alpha);
var wing_x = x + rotary_x(78,0,image_angle,image_xscale,image_yscale),
	wing_y = y + rotary_y(78,0,image_angle,image_xscale,image_yscale);
draw_sprite_ext(sprSpectreCompassWing,0,wing_x,wing_y,image_xscale,image_yscale,image_angle + wing_angle+180, image_blend,image_alpha);

var text = "错误：文本不存在";

if (WeaponChess.current_side == WeaponChess.own_side)
{
	text = strGoFirst;
}
else
{
	text = strGetExtraEnergy;
}
draw_set_alpha(text_alpha)
draw_set_halign(fa_center)
draw_text_outline_ext(x,y + 96, text, c_white,1,c_black)
draw_set_alpha(1)
draw_set_halign(fa_left)