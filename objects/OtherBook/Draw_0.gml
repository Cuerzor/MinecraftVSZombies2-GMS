switch type{
    case 1: draw_sprite(sprFurnaceCart,0,580,160)
    break;
    case 2: draw_sprite(sprMine,0,580-16,144)
    break;
    case 3: draw_sprite(sprPumpkinWagon,0,580,160)
    break;
    case 4: draw_sprite(sprStarShard,0,580,176)
    break;
    case 5: draw_sprite(sprCoffinRoom,0,580,192);draw_sprite(sprCoffinLid,0,580,192)
    break;
    case 6: draw_sprite(sprZombie,0,581,186);draw_sprite(sprCoffinLid,0,565,192)
    break;
    case 7: draw_sprite(sprAlmanac,0,580,160)
    break;
    case 8: draw_sprite(sprFrankPhoto,0,460,50)
    break;
    case 9: draw_sprite(sprDreamKey,0,580,128)
    break;
    case 10: draw_sprite(sprNyanCat,0,580,128)
    break;
    case 11: draw_sprite(sprBoat,0,580,186);draw_sprite(sprZombie,0,580,186);draw_sprite(sprBoat,1,580,186)
    break;
    case 12: draw_sprite(sprStarShard,1,580,176)
    break;
    case 13: draw_sprite_part_ext(sprBlindness,0,139,16,556,556,460,50,0.46,0.46,-1,1)
    break;
    case 14: draw_sprite(sprBlockIncident,0,460,50)
    break;
    case 15: draw_sprite(sprEnderChest,0,580,128)
    break;
    case 16: draw_sprite(sprNyanCat,1,580,128)
    break;
    case 17: draw_sprite(sprNightmarePhoto,0,460,50)
    break;
    case 18: draw_sprite_ext(sprMissingOfRinnosuke,0,417,64,1,1,0,-1,1);
    break;
    case 19: draw_sprite(sprSkullChariot,0,580,160);
    break;
    case 20: draw_sprite(sprStarShard,2,580,176);
    break;
    case 21: draw_sprite(sprReverseSatellite,0,581,146);
		break;
	case 22: draw_sprite(sprRumourCandleIcon,0,580,160);
		break;
	case 23: draw_sprite(sprWitherPhoto,0,460,50)
		break;
	case 24: draw_sprite(sprBallista,0,580,160);
		break;
	case 25: 
		draw_sprite(sprSpawnerBack,0,580,160);
		draw_sprite(sprSpawnerZombie,0,580,160);
		draw_sprite(sprSpawnerCover,0,580,160);
		break;
	case 26: draw_sprite(sprStarShard,3,580,176)
		break;
	case 27: 
		draw_sprite_ext(sprNewspaperTheif,0,460,50,0.32,0.32, 0, c_white, 1)
		break;
}

var drwx,drwy;




if type == 18{
    if type == 15 drwx=645
    else if type == 21 drwx=670
    else drwx=630
	
	draw_set_font(fntYahei18)
	draw_set_halign(fa_center)
	draw_set_color(c_black)
	draw_text(drwx+1,72+1,OtherName[type])
	draw_set_color(make_color_rgb(165,120,20))
	draw_text(drwx,72,OtherName[type])
	draw_set_halign(fa_left)
	draw_set_font(fntArial12)

	draw_set_color(c_black)
    draw_text(440,102,OtherDescription[type])
    
}else if type == 8 or type == 13 or type == 14 or type == 17 or type == 23 or type == 27{
    drwx=580
	
	draw_set_font(fntYahei18)
	draw_set_halign(fa_center)
	draw_set_color(c_black)
	draw_text(drwx+1,320+1,OtherName[type])
	draw_set_color(make_color_rgb(165,120,20))
	draw_text(drwx,320,OtherName[type])
	draw_set_halign(fa_left)
	draw_set_font(fntArial12)

	draw_set_color(c_black)
    draw_text(440,350,OtherDescription[type])
}else{
    drwx=580
	
	draw_set_font(fntYahei18)
	draw_set_halign(fa_center)
	draw_set_color(c_black)
	draw_text(drwx+1,200+1,OtherName[type])
	draw_set_color(make_color_rgb(165,120,20))
	draw_text(drwx,200,OtherName[type])
	draw_set_halign(fa_left)
	draw_set_font(fntArial12)

	draw_set_color(c_black)
    draw_text(440,230,OtherDescription[type])
}

draw_set_color(c_white)