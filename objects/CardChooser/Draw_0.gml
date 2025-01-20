draw_self()

var expanded;
expanded=0
for (i=5;i<=12;i+=1) 
{
	if get_level_cards(i)>=1 
		expanded=1
}
for (i=0;i<16;i+=1) if global.Taboo[i]=1 expanded=1

draw_set_font(fntYahei18)
	
draw_set_color(c_black)
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text(x+204,y+26,strChooseYourWeapons);
if (expanded)
	draw_text(x+360,y+485,string(page + 1) + "/3");
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white)

var card_x,card_y,cardType,spr,prc,Dprc,i,j,dark,frame_width,frame_height;

frame_width = 12;
frame_height = 52;
    
draw_set_font(fntYahei12)

#region 第一页
if (page == 0)
{
    //Starter Cards
    for (i=1;i<=4;i+=1)
	{
            
        card_x=x+ frame_width +(i-1)*48
        card_y=y+ frame_height 
        cardType=i
        draw_sprite(sprCard,command_mode * 2,card_x,card_y)

        spr=card_get_sprite(cardType)
        prc=card_get_price(cardType)
        Dprc=card_get_drive_price(cardType)
                
		if (command_mode)
			shader_set(shdrCommandBlock);
        draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
		shader_reset();
                
        draw_set_color(c_black);draw_set_halign(fa_left)
        draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
        if Dprc>0 {
            draw_set_color(c_red);draw_set_halign(fa_right)
            draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
        }
                
        dark=card_get_dark(cardType)
        with Card if type=cardType and !command and !other.command_mode dark=2
            
        repeat dark draw_sprite(sprCardDark,0,card_x,card_y)
    }
        
    //First Page
    for (j=1;j<=4;j+=1)
	{
        for (i=1;i<=get_level_cards(j);i+=1)
		{
            
            card_x=x+ frame_width +(i-1)*48
            card_y=y+ frame_height +72*j-1
            cardType=i+j*8-4
            draw_sprite(sprCard,command_mode*2,card_x,card_y)

            spr=card_get_sprite(cardType)
            prc=card_get_price(cardType)
            Dprc=card_get_drive_price(cardType)
                
			if (command_mode)
				shader_set(shdrCommandBlock);
            if spr==sprLilyPad
				draw_sprite_ext(spr,0,card_x+24,card_y+20,45/64,45/64,0,-1,1)
			else if spr==sprTeslaCoil
				draw_sprite_ext(spr,0,card_x+24,card_y+47,45/128,45/128,0,-1,1)
			else if spr==sprStoneFence
				draw_sprite_ext(spr,0,card_x+24,card_y+36,45/80,45/80,0,-1,1)
			else 
				draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
            shader_reset();
				
            draw_set_color(c_black);draw_set_halign(fa_left)
			var price_text = string(prc);
			if LevelMain.endless and (cardType == 28){
				price_text = string(prc)+"+"
			}
            draw_text(card_x+1,card_y+55,price_text)
            if Dprc>0 {
                draw_set_color(c_red);draw_set_halign(fa_right)
                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
            }
                
            dark=card_get_dark(cardType)
            with Card if type=cardType and !command and !other.command_mode dark=2
            
            repeat dark draw_sprite(sprCardDark,0,card_x,card_y)
        }
    }
}
#endregion

#region 第二页
if (page==1)
{
        
    for (j=0;j<5;j+=1)
	{
        for (i=1;i<=get_level_cards(j+5);i+=1)
		{
            
            card_x=x+ frame_width +(i-1)*48
            card_y=y+ frame_height +72*j-1
            cardType=i+(j+5)*8-4
            draw_sprite(sprCard,command_mode * 2,card_x,card_y)

            spr=card_get_sprite(cardType)
            prc=card_get_price(cardType)
            Dprc=card_get_drive_price(cardType)
                
			if (command_mode)
				shader_set(shdrCommandBlock);
			draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
			shader_reset();
                
            draw_set_color(c_black);draw_set_halign(fa_left)
            draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
            if Dprc>0 
			{
                draw_set_color(c_red);draw_set_halign(fa_right)
                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
            }
                
            dark=card_get_dark(cardType)
            with Card if type=cardType and !command and !other.command_mode dark=2
            
            repeat dark draw_sprite(sprCardDark,0,card_x,card_y)
        }
    }
}
#endregion
	
#region 第三页
if (page==2)
{
        
    for (j=0;j<3;j+=1)
	{
        for (i=1;i<=get_level_cards(j+10);i+=1){
            
            card_x=x+ frame_width +(i-1)*48
            card_y=y+ frame_height +72*j-1
            cardType=i+(j+10)*8-4
            draw_sprite(sprCard,command_mode * 2,card_x,card_y)

            spr=card_get_sprite(cardType)
            prc=card_get_price(cardType)
            Dprc=card_get_drive_price(cardType)
                
			if (command_mode)
				shader_set(shdrCommandBlock);
			draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
            shader_reset();
			    
            draw_set_color(c_black);draw_set_halign(fa_left)
            draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
            if Dprc>0 {
                draw_set_color(c_red);draw_set_halign(fa_right)
                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
            }
                
            dark=card_get_dark(cardType)
            with Card if type=cardType and !command and !other.command_mode dark=2
            
            repeat dark draw_sprite(sprCardDark,0,card_x,card_y)
        }
    }
        
    //Taboo Cards
    for(j=1;j<=2;j+=1){
        for (i=1;i<=8;i+=1){
            card_x=x+ frame_width +(i-1)*48
            card_y=y+ frame_height + 216 +(j-1)*72-1
            cardType=100+(j-1)*8+i
                
            if global.Taboo[(j-1)*8+i-1]=1
			{
                
                    
	            draw_sprite(sprCard,1,card_x,card_y)

	            spr=card_get_sprite(cardType)
	            prc=card_get_price(cardType)
	            Dprc=card_get_drive_price(cardType)
                
	            draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
                    
	            draw_set_color(c_black);draw_set_halign(fa_left)
				var price_text = string(prc);
				if LevelMain.endless {
					price_text = string(prc)+"+"
				}
				draw_text(card_x+1,card_y+55,price_text)
	            if Dprc>0 {
	                draw_set_color(c_red);draw_set_halign(fa_right)
	                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
	            }
                
                    
	            dark=card_get_dark(cardType)
	            with Card if type=cardType dark=2
            
	            repeat dark draw_sprite(sprCardDark,0,card_x,card_y)
                
			}
        }
    }
	if (command_mode)
		draw_sprite(sprTabooBanishFork, 0,x+204,y+340)
}
#endregion

#region 命令方块
if (global.CommandBlockGot)
{
	draw_sprite_ext(sprCommandBlockSlot,0,x+rotary_x(31,430,image_angle,image_xscale,image_yscale),y+rotary_y(31,430,image_angle,image_xscale,image_yscale),image_xscale,image_yscale,image_angle,image_blend,image_alpha)
	draw_sprite_ext(sprCard,2,x+rotary_x(33,432,image_angle,image_xscale,image_yscale),y+rotary_y(33,432,image_angle,image_xscale,image_yscale),image_xscale,image_yscale,image_angle,image_blend,image_alpha)
	draw_sprite_ext(sprCommandBlock,0,x+rotary_x(57,468,image_angle,image_xscale,image_yscale),y+rotary_y(57,468,image_angle,image_xscale,image_yscale), image_xscale * 45/64, image_yscale * 45/64, image_angle, image_blend, image_alpha)

	dark = 0;
	if (command_mode == true)
	{
		dark = 1;
	}
	with (Card)
	{
		if (command)
			dark = 2;
	}
	repeat(dark)
		draw_sprite(sprCardDark,0,x+rotary_x(33,432,image_angle,image_xscale,image_yscale),y+rotary_y(33,432,image_angle,image_xscale,image_yscale));
}
#endregion

draw_set_color(c_black)
draw_set_halign(fa_left)
draw_set_font(fntArial12)

/* */
/*  */
