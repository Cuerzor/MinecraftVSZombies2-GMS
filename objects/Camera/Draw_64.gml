/// @description
if (viewing_field)
{
	draw_set_alpha(0.5)
	draw_set_color(c_black)

	draw_rectangle(0,492,800,552,0)

	draw_set_alpha(1)

	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	draw_set_font(fntYahei28)

	var drwx,drwy;
	drwx=400
	drwy=522

	draw_set_color(c_black)
	draw_text(drwx+3,drwy+3,global.strClickToBack)

	draw_set_color(make_color_rgb(165,120,20))
	draw_text(drwx,drwy,global.strClickToBack)

	draw_set_color(c_white)
	draw_set_font(fntArial12)
	draw_set_halign(fa_left)
	draw_set_valign(fa_top)
}
