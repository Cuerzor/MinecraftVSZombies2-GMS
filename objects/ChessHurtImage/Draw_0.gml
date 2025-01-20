var scale = sin(scale_a)* ((3*pi - scale_a) / (3*pi)) +1;
if (damage >= 0)
	draw_sprite_ext(sprite_index,image_index,x,y,scale,scale,image_angle,image_blend,image_alpha);

var damage_text = "-" + string(damage);
if (damage <0)
{
	damage_text = "+" + string(-damage);
}
draw_set_font(fntYahei18)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_alpha(image_alpha)
draw_text_transformed_outline(x,y,damage_text,c_white, 1, c_black, scale*(40/string_width(damage_text)), scale*(40/string_width(damage_text)), 30)
draw_set_alpha(1)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_font(fntArial12)