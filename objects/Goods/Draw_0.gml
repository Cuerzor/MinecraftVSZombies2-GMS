draw_set_alpha(image_alpha)
draw_sprite_ext(sprItemFrame,0,x-32,y-32,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
switch type{
    case 1: 
		draw_self();
		draw_text_outline_ext(x-12,y-6,string(round(global.CardSlots+1))+" 槽",make_color_rgb(250,250,250),1,c_dkgray)
		break;
    case 2: 
		draw_self();
		draw_text_outline_ext(x-12,y-6,string(round(global.StarShardSlots+1))+" 槽",make_color_rgb(250,250,250),1,c_dkgray)
		break;
	case 3: 
		draw_self();
		break;
    case 5:case 6:case 7:case 8:case 9:case 10:case 11:case 12:draw_sprite_ext(sprCard,1,x-24,y-30,1,1,0,c_white,image_alpha)
        img=0;
        switch (type){
            case 5:spr=sprSnipenser;
            break;
            case 6:spr=sprAntiGravityBlock;
            break;
            case 7:spr=sprGoldenDropper;
            break;
        }
        draw_sprite_ext(spr,img,x,y+6,45/64,45/64,0,-1,image_alpha)
		break;
}draw_rectangle_color(x-32,y+32,x+32,y+48,c_yellow,c_yellow,c_yellow,c_yellow,0)
draw_set_halign(fa_left)
draw_set_color(c_black)
if price>=1000 draw_text(x-28,y+34,"$"+string_insert(",",string(price),string_length(string(price))-2)) 
else draw_text(x-28,y+34,"$"+string(price))
draw_set_color(c_white)
if SoldOut draw_text_outline_ext(x-18,y-12,"卖光了",c_red,1,c_black)
draw_set_alpha(1)

