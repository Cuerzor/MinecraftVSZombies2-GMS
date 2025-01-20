/// @description Insert description here
// You can write your code in this editor
var f= (sign(image_xscale)== sign(image_yscale))*2-1,
	imga=image_angle*f;
	
if (!broken){
	if (surface_exists(halo_surface) and LevelMain.difficulty == game_difficulty.Hard and debuted and !dead)
	{
		draw_surface_ext(halo_surface,x-250,y-sprite_height/2-250, image_xscale, image_yscale, imga, c_white,1 * 0.5);
	}


	if (surface_exists(drawing_surface))
	{
		draw_surface_ext(drawing_surface,x-100 + shake_x,y-200 + shake_y, image_xscale, image_yscale, imga, c_white,1);
	}
	
	if (dead)
	{
		if (death_timer < 150)
		{
			draw_sprite_ext(sprWitherCrackLight, 0, x+rotary_x(-20+ shake_x,-129+ shake_y,imga,image_xscale,image_yscale),y +rotary_y(-20+ shake_x,-129+ shake_y,imga,image_xscale,image_yscale),image_xscale,image_yscale,30*f+imga,image_blend,image_alpha)
		}
		if (death_timer < 100)
		{
			draw_sprite_ext(sprWitherCrackLight, 0, x+rotary_x(-26+ shake_x,-58+ shake_y,imga,image_xscale,image_yscale),y +rotary_y(-26+ shake_x,-58+ shake_y,imga,image_xscale,image_yscale),image_xscale,image_yscale,100*f+imga,image_blend,image_alpha)
		}
		if (death_timer < 50)
		{
			draw_sprite_ext(sprWitherCrackLight, 0, x+rotary_x(24+ shake_x,-50+ shake_y,imga,image_xscale,image_yscale),y +rotary_y(24+ shake_x,-50+ shake_y,imga,image_xscale,image_yscale),image_xscale,image_yscale,210*f+imga,image_blend,image_alpha)
		}
	}
}
else
{
	draw_sprite_ext(sprWitherResidue,0,x,y, image_xscale, image_yscale, imga, image_blend,image_alpha);
}