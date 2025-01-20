//Blind
if instance_exists(Blindness) 
	spr=sprQuestion
else 
	spr=card_get_sprite(type)

draw_sprite_ext(sprite_index, image_index, x,y,1/3,1/3,0,c_white,1)
//绘制器械
	
if sprite_exists(spr) 
{
	if spr==sprLilyPad
		draw_sprite_ext(spr,img, x, y + 20 - 36, 45/64,45/64,0,-1,1)
	else if spr==sprTeslaCoil
		draw_sprite_ext(spr,img, x, y + 47 - 36, 45/128,45/128,0,-1,1)
	else if spr==sprStoneFence
		draw_sprite_ext(spr,img, x, y + 36 - 36, 45/80,45/80,0,-1,1)
	else
		draw_sprite_ext(spr,img, x, y + 36 - 36, 45/64,45/64,0,-1,1)
	shader_reset();
}

    


if (Picking.obj == id or twinkling == true)
{
	if LevelMain.choosing=0 draw_sprite_ext(sprCardDark,0,x - 24,y - 36,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
}


