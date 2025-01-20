var card_x,card_y,cardType,spr,prc,Dprc,i,j,origin_x,origin_y;
origin_x = 26;
origin_y = 46 +40;
    
draw_set_font(fntYahei12)
if page=0{
    //Starter Cards
    for (i=1;i<5;i+=1){
            
        card_x=origin_x+(i-1)*48
        card_y=origin_y
        cardType=i
        draw_sprite(sprCard,0,card_x,card_y)

        spr=card_get_sprite(cardType)
        prc=card_get_price(cardType)
        Dprc=card_get_drive_price(cardType)
                
        draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
                
        draw_set_color(c_black);draw_set_halign(fa_left)
        draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
        if Dprc>0 {
            draw_set_color(c_red);draw_set_halign(fa_right)
            draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
        }
    }
        
    //First Page
    for (j=1;j<6;j+=1){
        for (i=1;i<get_level_cards(j)+1;i+=1){
            
            card_x=origin_x+(i-1)*48
            card_y=origin_y+72*j-1
            cardType=i-4+j*8
            draw_sprite(sprCard,0,card_x,card_y)

            spr=card_get_sprite(cardType)
            prc=card_get_price(cardType)
            Dprc=card_get_drive_price(cardType)
                
            if spr==sprLilyPad
				draw_sprite_ext(spr,0,card_x+24,card_y+20,45/64,45/64,0,-1,1)
			else if spr==sprTeslaCoil
				draw_sprite_ext(spr,0,card_x+24,card_y+47,45/128,45/128,0,-1,1)
			else if spr==sprStoneFence
				draw_sprite_ext(spr,0,card_x+24,card_y+36,45/80,45/80,0,-1,1)
			else 
				draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
                
            draw_set_color(c_black);draw_set_halign(fa_left)
            draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
            if Dprc>0 {
                draw_set_color(c_red);draw_set_halign(fa_right)
                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
            }
        }
    }
}
//Second Page
if (page==1){
        
    for (j=0;j<5;j+=1){
        for (i=1;i<=get_level_cards(j+5);i+=1){
            
            card_x=origin_x+(i-1)*48
            card_y=origin_y+72*j-1
            cardType=i-4+(j+5)*8
            draw_sprite(sprCard,0,card_x,card_y)

            spr=card_get_sprite(cardType)
            prc=card_get_price(cardType)
            Dprc=card_get_drive_price(cardType)
                
			draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
                
            draw_set_color(c_black);draw_set_halign(fa_left)
            draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
            if Dprc>0 {
                draw_set_color(c_red);draw_set_halign(fa_right)
                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
            }
        }
    }
}

if (page == 2)
{
	for (j=0;j<3;j+=1){
        for (i=1;i<=get_level_cards(j+10);i+=1){
            
            card_x=origin_x+(i-1)*48
            card_y=origin_y+72*j-1
            cardType=i-4+(j+10)*8
            draw_sprite(sprCard,0,card_x,card_y)

            spr=card_get_sprite(cardType)
            prc=card_get_price(cardType)
            Dprc=card_get_drive_price(cardType)
                
			draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
                
            draw_set_color(c_black);draw_set_halign(fa_left)
            draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
            if Dprc>0 {
                draw_set_color(c_red);draw_set_halign(fa_right)
                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
            }
        }
    }
	//Taboo Cards
    for(j=1;j<=2;j+=1){
        for (i=1;i<=8;i+=1){
            card_x=origin_x+(i-1)*48
            card_y=origin_y+216+(j-1)*72-1
            cardType=100+(j-1)*8+i    
                
            if global.Taboo[(j-1)*8+i-1]=1{
                
                    
	            draw_sprite(sprCard,1,card_x,card_y)

	            spr=card_get_sprite(cardType)
	            prc=card_get_price(cardType)
	            Dprc=card_get_drive_price(cardType)
                
	            draw_sprite_ext(spr,0,card_x+24,card_y+36,45/64,45/64,0,-1,1)
                    
	            draw_set_color(c_black);draw_set_halign(fa_left)
	            draw_text(card_x+1,card_y+55,string_hash_to_newline(prc))
	            if Dprc>0 {
	                draw_set_color(c_red);draw_set_halign(fa_right)
	                draw_text(card_x+47,card_y+55,string_hash_to_newline(Dprc))
	            }
			}
        }
    }
}
#region 命令方块
if (global.CommandBlockGot)
{
	draw_sprite_ext(sprCommandBlockSlot,0,origin_x-12+rotary_x(31,430,image_angle,image_xscale,image_yscale),origin_y-52+rotary_y(31,430,image_angle,image_xscale,image_yscale),image_xscale,image_yscale,image_angle,image_blend,image_alpha)
	draw_sprite_ext(sprCard,2,origin_x-12+rotary_x(33,432,image_angle,image_xscale,image_yscale),origin_y-52+rotary_y(33,432,image_angle,image_xscale,image_yscale),image_xscale,image_yscale,image_angle,image_blend,image_alpha)
	draw_sprite_ext(sprCommandBlock,0,origin_x-12+rotary_x(57,468,image_angle,image_xscale,image_yscale),origin_y-52+rotary_y(57,468,image_angle,image_xscale,image_yscale), image_xscale * 45/64, image_yscale * 45/64, image_angle, image_blend, image_alpha)
}
#endregion

draw_set_color(c_black)
draw_set_halign(fa_left)
draw_set_font(fntArial12)

switch (type)
{
    case 2:
		draw_sprite(sprBurningFurnace,-1,580,160);image_speed=7/30
		break;
    case 4:
		draw_sprite(sprMineTNT,15,580,160)
		break;
    case 10:
		draw_sprite(sprSoulForge,1,580,160)
		break;
    case 13:
		draw_sprite(sprLilyPad,0,580,144)
		break;
	default:
		draw_sprite(card_get_sprite(type),0,580,160)
		break;
}
	
draw_set_font(fntYahei18)
var drwx,drwy,strWeaponPrice,strWeaponCD;
drwx=580
drwy=200

strWeaponPrice = string(card_get_price(type))

switch (card_get_cooldown(type)){
    case 1:strWeaponCD = strWaittimeShort;
    break;
    case 2:strWeaponCD = strWaittimeLong;
    break;
    case 3:strWeaponCD = strWaittimeVeryLong;
    break;
}


draw_set_halign(fa_center)

draw_set_color(c_black)
draw_text(drwx+1,drwy+1,WeaponName[type])
draw_set_color(make_color_rgb(165,120,20))
draw_text(drwx,drwy,WeaponName[type])

draw_set_halign(fa_left)

draw_set_font(fntArial12)

draw_set_color(c_black)
draw_text(440,230,WeaponDescription[type])
if (type <= 120)
{
	draw_text(440,512,strCost + ": " + strWeaponPrice)
	draw_text(600,512,strWaittime + ": " + strWeaponCD)
}
draw_set_color(c_white)