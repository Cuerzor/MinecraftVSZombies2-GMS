switch type{

    case 1:draw_sprite_ext(sprVillager,0,432,64,0.4,0.4,0,-1,1)
    break;
    case 2:draw_sprite_ext(sprOrantFullBody,0,432,64,0.3,0.3,0,-1,1)
    break;
    case 3:draw_sprite_ext(sprDoremy,0,417,64,0.5,0.5,0,-1,1)
    break;
    case 4:draw_sprite_ext(sprTokiko,0,430,70,0.5,0.5,0,-1,1)
    break;
    case 5:draw_sprite_ext(sprRaiko,0,510,60,0.5,0.5,0,-1,1)
    break;
    case 6:draw_sprite_ext(sprWakasagihime,0,460,70,0.3,0.3,0,-1,1)
    break;
    case 7:draw_sprite_ext(sprCuerzorFullBody,0,430,60,0.4,0.4,0,-1,1)
    break;
    case 8:draw_sprite_ext(sprSekibanki,0,450,70,0.35,0.35,0,-1,1)
    break;
    case 9:draw_sprite_ext(sprSeija,0,510,60,0.5,0.5,0,-1,1)
    break;
	case 10:draw_sprite_ext(sprKagerou,0,450,70,0.3,0.3,0,-1,1)
    break;
	case 11:draw_sprite_ext(sprShou,0,530,105,0.4,0.4,0,-1,1)
    break;
	case 12:draw_sprite_ext(sprNazrin,0,510,80,0.5,0.5,0,-1,1)
    break;
	case 13:draw_sprite_ext(sprMiko,0,450,100,0.4,0.4,0,-1,1)
    break;
	case 14:draw_sprite_ext(sprFuto,0,510,100,0.45,0.45,0,-1,1)
    break;
	case 15:draw_sprite_ext(sprToziko,0,450,100,0.4,0.4,0,-1,1)
    break;
	case 16:draw_sprite_ext(sprSeiga,0,510,100,0.45,0.45,0,-1,1)
    break;
	case 17:draw_sprite_ext(sprMarisa,0,430,100,0.4,0.4,0,-1,1)
    break;
	case 18:draw_sprite_ext(sprAkyuu,0,510,100,0.45,0.45,0,-1,1)
    break;
	case 19:draw_sprite_ext(sprYoshika,0,510,100,0.45,0.45,0,-1,1)
    break;
	case 20:draw_sprite_ext(sprMamizou,0,510,100,0.45,0.45,0,-1,1)
    break;
}

var drwx,drwy;

if type == 5 or type == 9 or type == 11 or type == 12 or type == 14 or type == 16
	or type == 18 or type == 19 or type == 20{
    drwx=580
	drwy = 320;
	if (type == 18)
		drwy = 290;
	
	draw_set_font(fntYahei18)
	draw_set_halign(fa_center)
	draw_set_color(c_black)
	draw_text(drwx+1,drwy+1,CharacterName[type])
	draw_set_color(make_color_rgb(165,120,20))
	draw_text(drwx,drwy,CharacterName[type])
	draw_set_halign(fa_left)
	draw_set_font(fntArial12)
	
	draw_set_color(c_black)
    draw_text(440,drwy + 30,CharacterDescription[type])
}else{
    if type == 3 drwx=645
    else if type == 4 drwx=670
    else drwx=630

	draw_set_font(fntYahei18)
	draw_set_halign(fa_center)
	draw_set_color(c_black)
	draw_text(drwx+1,72+1,CharacterName[type])
	draw_set_color(make_color_rgb(165,120,20))
	draw_text(drwx,72,CharacterName[type])
	draw_set_halign(fa_left)
	draw_set_font(fntArial12)
	
	draw_set_color(c_black)
    draw_text(440,102,CharacterDescription[type])
    
}

draw_set_color(c_white)