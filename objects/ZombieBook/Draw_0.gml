if type=4 draw_sprite(sprFlag,0,556,126)
switch type{
    case 1: case 2: case 3: case 4: case 20: draw_sprite(sprZombie,0,580,192)
    break;
    case 5: draw_sprite(sprSkeleton,0,580,192)
    break;
    case 6: draw_sprite(sprGhost,0,580,192)
    break;
    case 7: draw_sprite(sprGargoyle,0,580,192)
    break;
    case 8: draw_sprite(sprMummy,0,580,192)
    break;
    case 9:
		if global.AprilFool draw_sprite(sprQuin,0,580,192)
		else draw_sprite(sprWerewolf,0,580,192)
    break;
    case 10: draw_sprite(sprSpider,0,580,192)
    break;
    case 11: draw_sprite(sprCaveSpider,0,580,192)
    break;
    case 12: draw_sprite(sprGhast,0,580,192)
    break;
    case 13: draw_sprite(sprMotherTerror,0,580,192)
    break;
    case 14: draw_sprite(sprParasiteTerror,0,580,192)
    break;
    case 15: draw_sprite(sprReverser,0,580,192)
    break;
    case 16: draw_sprite(sprBerserker,0,580,192)
    break;
	case 17: draw_sprite(sprDullahanFull,0,580,192)
    break;
	case 18: draw_sprite(sprHellChariot,0,580,192)
    break;
	case 19: draw_sprite(sprAnubisand,0,580,192)
    break;
	case 21: draw_sprite(sprSpellZombie,0,580,192)
    break;
	case 22: draw_sprite(sprWickedHermitZombie,0,580,192)
		break;
	case EnemyType.ShikaisenZombie: 
		draw_sprite(sprPot,0,580+30,192-37)
		draw_sprite(sprShikaisenZombie,0,580,192)
		break;
	case EnemyType.EmperorZombie: 
		draw_sprite(sprEmperorZombie,0,580,192)
		break;
}switch type{
    case 2: draw_sprite(sprCap,0,573,100)
    break;
    case 3: draw_sprite(sprHelmet,0,573,100)
    break;
	case 20: draw_sprite(sprReflectionBarrier,0,558,192)
    break;
}


var txt,drwx,drwy,name;
drwx=580
drwy=200
name = "？？？"
txt="还没有遇到"

if type < 5 or global.RecordedZombies>=type{
    txt = ZombieDescription[type];
    name = ZombieName[type];
	if type == 9 and global.AprilFool{
		txt = "秦先生在食了香香鸡之后会变身为秦川德\n里奇。\n\n耐久：真鸡儿高啊\n特点：食香香鸡后变成秦川德里奇，撕逼\n得和阅堇力提升\n弱点：不存在的\n\n哪儿来的野狗，去你妈的"
		name = "秦先生";
	}
}

draw_set_font(fntYahei18)
draw_set_halign(fa_center)

draw_set_color(c_black)
draw_text(drwx+1,drwy+1,name)
draw_set_color(make_color_rgb(165,120,20))
draw_text(drwx,drwy,name)

draw_set_halign(fa_left)

draw_set_font(fntArial12)

draw_set_color(c_black)
draw_text(440,230,txt)
draw_set_color(c_white)