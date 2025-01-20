draw_self()
if (type == 4) 
	draw_sprite_part(sprFlag,0,0,2,20,30,x+14,y+12)
if (type == EnemyType.ShikaisenZombie)
	draw_sprite_part(sprPot,0,0,0,12,33,x+12 + 32,y+12 + 11)
var spr;
switch type{
    case 1: case 2: case 3: case 4: case 20: 
		spr=sprZombie
        break;
    case 5:
		spr=sprSkeleton
        break;
    case 6:
		spr=sprGhost
        break;
    case 7:
		spr=sprGargoyle
        break;
    case 8:
		spr=sprMummy
        break;
    case 9:
		if global.AprilFool 
			spr=sprQuin
		else 
			spr=sprWerewolf
        break;
    case 10:
		spr=sprSpider
        break;
    case 11:
		spr=sprCaveSpider
        break;
    case 12:
		spr=sprGhast
        break;
    case 13:
		spr=sprMotherTerror
        break;
    case 14:
		spr=sprParasiteTerror
        break;
    case 15:
		spr=sprReverser
        break;
    case 16:
		spr=sprBerserker
        break;
	case 17:
		spr=sprDullahanFull
        break;
	case 18:
		spr=sprHellChariot
        break;
	case 19:
		spr=sprAnubisand
        break;
	case 21:
		spr=sprSpellZombie
        break;
	case 22:
		spr=sprWickedHermitZombie
        break;
	case EnemyType.ShikaisenZombie:
		spr=sprShikaisenZombie
		break;
	case EnemyType.EmperorZombie:
		spr=sprEmperorZombie
		break;
		
}
if type==11 draw_sprite_part(spr,0,0,0,44,32,x+12,y+24)
else if type==14 draw_sprite_part(spr,0,0,0,44,24,x+12,y+32)
else if type==15 draw_sprite_part(spr,0,0,26,44,44,x+12,y+12) 
else if type==17 draw_sprite_part(spr,0,16,28,44,44,x+12,y+12) 
else if type==18 draw_sprite_part(spr,0,30,30,44,44,x+12,y+12) 
else if type==19 draw_sprite_part(spr,0,15,0,44,44,x+12,y+12) 
else draw_sprite_part(spr,0,0,0,44,44,x+12,y+12) 

switch type{
    case 2:
		draw_sprite_part(sprCap,0,0,0,25,14,x+12+19,y+12+4)
        break;
    case 3:
		draw_sprite_part(sprHelmet,0,0,0,25,14,x+12+19,y+12+4)
        break;
	case 20:
		draw_sprite_part(sprReflectionBarrier,0,5,18,13,44,x+12,y+12)
        break;
}

