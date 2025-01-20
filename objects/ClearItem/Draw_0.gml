
if sprite_index=sprCardItem {
	draw_sprite_ext(sprite_index,image_index,x,y,image_xscale/3,image_yscale/3,image_angle,image_blend,image_alpha)
    if spr==sprLilyPad draw_sprite_ext(spr,img,x,y-16*image_yscale,45/64*image_xscale,45/64*image_yscale,0,-1,image_alpha)
    else if spr==sprTeslaCoil draw_sprite_ext(spr,img,x,y+11.25*image_yscale,45/128*image_xscale,45/128*image_yscale,0,-1,image_alpha)
	else if spr==sprStoneFence draw_sprite_ext(spr,img,x,y,45/80*image_xscale,45/80*image_yscale,0,-1,image_alpha)
	else draw_sprite_ext(spr,img,x,y,45/64*image_xscale,45/64*image_yscale,0,-1,image_alpha) 
}
else
{
	draw_self()
}