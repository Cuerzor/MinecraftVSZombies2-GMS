/// @description Insert description here
// You can write your code in this editor
var text = "~错误！错误！~";
switch (global.CrusherLevel)
{
	case 1:
		text = "~背叛者~"
		break;
	case 2:
		switch (RumourCrusher.game_stage)
		{
			case 0:
				text = "~专注于细节~";
				break;
			case 1:
				text = "~尸体是不会说谎的~";
				break;
		}
		break;
}



draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(image_alpha);
draw_set_font(fntYahei28);
draw_set_color(c_black);
draw_text_transformed(x+2,y+2,text,image_xscale,image_yscale,image_angle)
draw_set_color(c_white);
draw_text_transformed(x,y,text,image_xscale,image_yscale,image_angle)
draw_set_font(fntYahei12);
draw_set_color(c_black);
draw_text_transformed(x+1,y+image_yscale*30+1,"点击继续",image_xscale,image_yscale,image_angle)
draw_set_color(c_white);
draw_text_transformed(x,y+image_yscale*30,"点击继续",image_xscale,image_yscale,image_angle)
draw_set_alpha(1);
draw_set_font(fntArial12);
draw_set_halign(fa_left);
draw_set_valign(fa_top);