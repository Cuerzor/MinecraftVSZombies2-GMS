

draw_set_font(fntYahei12)


if !(scroll_mode and (x>Belt.x+444 and x<Belt.x+493)){
	draw_self()
	//绘制器械
	
	if sprite_exists(spr) {
		if (command)
			shader_set(shdrCommandBlock);
		if spr==sprLilyPad
		draw_sprite_ext(spr,img,x+24,y+20,45/64,45/64,0,-1,1)
		else if spr==sprTeslaCoil
		draw_sprite_ext(spr,img,x+24,y+47,45/128,45/128,0,-1,1)
		else if spr==sprStoneFence
		draw_sprite_ext(spr,img,x+24,y+36,45/80,45/80,0,-1,1)
		else
		draw_sprite_ext(spr,img,x+24,y+36,45/64,45/64,0,-1,1)
		shader_reset();
	}
	//绘制价格
	if (!scroll_mode) {
		//Choosed Card
		draw_set_color(c_black)
		var price_text = string(price);
		if instance_exists(LevelMain){
			if LevelMain.endless and (type == 28 or type>100){
				if LevelMain.choosing{
					price_text = string(original_price)+"+"
				}
			}
			if !instance_exists(Blindness) draw_text(x+1,y+55,price_text)
		}else draw_text(x+1,y+55,price_text)
		if Dprc>0 {
			draw_set_halign(fa_right)
			if instance_exists(LevelMain){
				if !instance_exists(Blindness) draw_text_color(x+47,y+55,Dprc,c_red,c_red,c_red,c_red,1)
			}else draw_text_color(x+47,y+55,Dprc,c_red,c_red,c_red,c_red,1)
		}
	}
}
else {
	if (command)
		shader_set(shdrCommandBlock);
	draw_sprite_part(sprite_index,image_index,0,0,Belt.x+492-x,72,x,y)
	if spr==sprLilyPad
		draw_sprite_part_ext(spr,img,0,0,(Belt.x+490-x)*64/45,64,x+2,y+6,45/64,45/64,-1,1)
	else if spr==sprTeslaCoil
		draw_sprite_part_ext(spr,img,0,0,(Belt.x+490-(x + 11))*128/45,128,x+12,y+14,45/128,45/128,-1,1)
	else if spr==sprStoneFence
		draw_sprite_part_ext(spr,img,0,0,(Belt.x+490-x)*80/45,64,x+2,y+19,45/80,45/80,-1,1)
	else 
	    draw_sprite_part_ext(spr,img,0,0,(Belt.x+490-x)*64/45,64,x+2,y+14,45/64,45/64,-1,1)
	shader_reset();
}


draw_set_halign(fa_left)
    
    
if global.level=-1 {
	price=0
	tmable=1
}
if LevelMain.choosing=0 and !(scroll_mode) and type>0 {
	var time = LevelMain.card_reload_time[type],
		prog = LevelMain.card_reload_progress[type];
	if (command)
	{
		time = LevelMain.card_command_reload_time;
		prog = LevelMain.card_command_reload_progress;
	}
	draw_sprite_ext(sprCardDark,0,x,y,image_xscale,max(0, 1 - prog/time),0,-1,1)
}
if (Picking.obj=id or meable=0 or tmable=0 or Sable=0) and !(scroll_mode) {
	if LevelMain.choosing=0 
		draw_sprite_ext(sprCardDark,0,x,y,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
}
if (Picking.obj=id and (scroll_mode)){
	if LevelMain.choosing=0 
		draw_sprite_ext(sprCardDark,0,x,y,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
}
draw_sprite_ext(sprCardBlackHole,0,x+24,y+36,black_hole_scale,black_hole_scale,0,0,1)


draw_set_halign(fa_left)
draw_set_font(fntArial12)



