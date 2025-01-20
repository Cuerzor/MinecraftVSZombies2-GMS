var ax,ay,xsc,ysc,imga,sprh,i;
xsc = image_xscale;
ysc = image_yscale;
imga = image_angle;
sprh = sprite_height;

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);
if skeletal=0 {
    
    if height < 0 {
        if -height < sprh*ysc
        draw_sprite_part_ext(sprite_index,image_index,0,0,sprite_width*xsc,sprh*ysc+height,x-sprite_width*xsc/2,ground-height-sprh*ysc,xsc,ysc,image_blend,1)
    }
    else {
        var f,imga;
		f = sign(image_xscale) * sign(image_yscale);
		imga= image_angle*f
		draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,imga,image_blend,image_alpha)
	}
}
shader_reset();


if frozen and height>=0 
	draw_sprite_ext(sprFreeze,0,x,y,xsc,ysc,imga,c_white,1)
if stunned 
{
	for(i=0;i<=4;i+=1){

	    ax=lengthdir_x(24,star_angle+i*72)*xsc
	    ay=lengthdir_y(12,star_angle+i*72)*ysc
	    draw_sprite_ext(sprStar,0,x+ax,y-sprh*ysc+ay,xsc,ysc,imga,c_white,1)
	}
}

if (isParasitized == true){
    if pausing{
        ax=x - lengthdir_y( - sprh / 2 * ysc , imga )
        ay=y + lengthdir_x( - sprh / 2 * ysc , imga )
    }else{
        ax=x - lengthdir_y( - sprh / 2 * ysc , imga )  + (random(4) - 2)
        ay=y + lengthdir_x( - sprh / 2 * ysc , imga )  + (random(4) - 2)
    }
    draw_sprite_ext(sprParasitized,0,ax,ay,xsc,ysc,0,c_white,0.2)
    draw_sprite_ext(sprParasitized,0,ax + (random(8) - 4),ay + (random(8) - 4),xsc,ysc,0,c_white,0.2)
}

if (rally_focus)
{
	var draw_flag = 0;
	
	if (LevelMain.difficulty == game_difficulty.Hard)
	{
		if (HP > maxHP / 2)
		{
			draw_flag = 2;
		}
		else if (HP > 1)
		{
			draw_flag = 1;
		}
	}
	else if (LevelMain.difficulty == game_difficulty.Normal)
	{
		if (HP > 1)
		{
			draw_flag = 1;
		}
	}
	if (draw_flag == 1)
	{
		draw_sprite_ext(sprEmperorZombieRallyFlag,0, x, y - sprite_height / 2, 1, 1, 0, c_white, 0.5);
	}
	else if (draw_flag == 2)
	{
		draw_sprite_ext(sprEmperorZombieRallyDoubleFlag,0, x, y - sprite_height / 2, 1, 1, 0, c_white, 0.5);
	}
}