draw_set_color(c_white)

var xsc = image_xscale,
	ysc = image_yscale,
	ang = image_angle,
	col = image_blend,
	alp = image_alpha;
	
if (pointed)
{
	draw_sprite_ext(sprChessLight,0,x,y,xsc*0.8,ysc*0.8,ang,c_white,alp)
}
if (usable and obj.owner.side == WeaponChess.own_side)
{
	draw_sprite_ext(sprChessLight,0,x,y,xsc*0.8,ysc*0.8,ang,c_lime,alp)
}
draw_circle(x,y,30*xsc,0)

/*-
var sur = WeaponChess.hero_surface_list[| type]
if (sur != undefined and surface_exists(sur))
{
	draw_surface_ext(sur,x + rotary_x(-40, -46, ang, xsc, ysc) ,y + rotary_y(-40, -46, ang, xsc, ysc),xsc,ysc,ang,col,alp)
}
*/
draw_sprite_ext(sprChessHeroPowerPictures,type,x,y,xsc,ysc,ang,col,alp)
draw_sprite_part_ext(sprChessHeroPowerCloseUp,0,0,32-close_progress,64,close_progress,x-32,y-24,xsc,ysc,col,alp)
draw_sprite_part_ext(sprChessHeroPowerCloseDown,0,0,0,64,close_progress,x-32,y+24-close_progress,xsc,ysc,col,alp)
draw_sprite_ext(sprChessHeroPowerFrame,0,x,y,xsc,ysc,ang,col,alp)



draw_set_halign(fa_center)
draw_set_valign(fa_middle)
draw_set_font(fntYahei12)

var ax = x,
	ay = y,
	text_col = c_white;

ax = x + rotary_x(0,28,ang,xsc,ysc);
ay = y + rotary_y(0,28,ang,xsc,ysc);
draw_sprite_ext(sprChessPrice,0,ax,ay,xsc,ysc,ang,col,alp)
if (cost > base_cost)
{
	text_col = c_red
}
else if (cost < base_cost)
{
	text_col = c_lime
}
var scale = sin(cost_scale_a)* ((3*pi - cost_scale_a) / (3*pi)) +1;
draw_text_transformed_outline(ax,ay,cost,text_col, 1, c_black, scale*xsc, scale*ysc, 0)

draw_set_font(fntArial12)
draw_set_halign(fa_left)
draw_set_valign(fa_top)