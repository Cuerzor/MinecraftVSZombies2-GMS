draw_self()
switch type{
    case 1: draw_sprite_part_ext(sprFurnaceCart,0,0,0,64,64,x+12,y+12,0.6875,0.6875,-1,1)
    break;
    case 2: draw_sprite(sprMine,0,x+18,y+18)
    break;
    case 3: draw_sprite_part_ext(sprPumpkinWagon,0,0,0,64,64,x+12,y+12,0.6875,0.6875,-1,1)
    break;
    case 4: draw_sprite(sprStarShard,0,x+34,y+34)
    break;
    case 5: draw_sprite_part(sprCoffinRoom,0,0,0,44,44,x+12,y+12);draw_sprite_part(sprCoffinLid,0,0,0,24,44,x+12,y+12);
    break;
    case 6: draw_sprite_part(sprZombie,0,0,0,44,44,x+12,y+12);draw_sprite_part(sprCoffinLid,0,0,0,24,44,x+12,y+12)
    break;
    case 7: draw_sprite_ext(sprAlmanac,0,x+34,y+34,0.6875,0.6875,0,-1,1)
    break;
    case 8: draw_sprite_part(sprFrankHead,0,0,0,44,44,x+12,y+12)
    break;
    case 9: draw_sprite_ext(sprDreamKey,0,x+34,y+34,0.34375,0.34375,0,-1,1)
    break;
    case 10: draw_sprite_part_ext(sprNyanCat,0,0,0,64,64,x+12,y+12,0.6875,0.6875,-1,1)
    break;
    case 11: draw_sprite_part(sprBoat,0,0,40,44,44,x+12,y+12);draw_sprite_part(sprZombie,0,0,40,44,44,x+12,y+12);draw_sprite_part(sprBoat,1,0,40,44,44,x+12,y+12)
    break;
    case 12: draw_sprite(sprStarShard,1,x+34,y+34)
    break;
    case 13: draw_sprite_part_ext(sprBlindness,0,139,16,550,550,x+12,y+12,0.08,0.08,-1,1)
    break;
    case 14: draw_sprite_part_ext(sprBlockIncidentIcon,2,0,0,64,64,x+12,y+12,0.6875,0.6875,-1,1)
    break;
    case 15: draw_sprite_ext(sprEnderChest,0,x+34,y+34,0.34375,0.34375,0,-1,1)
    break;
    case 16: draw_sprite_part_ext(sprNyanCat,1,0,0,64,64,x+12,y+12,0.6875,0.6875,-1,1)
    break;
    case 17: draw_sprite_part_ext(sprNightmare,0,4,0,44,44,x+12,y+12,1,1,-1,1)
    break;
    case 18: draw_sprite(sprMissingOfRinnosukeIcon,0,x+12,y+12)
    break;
    case 19: draw_sprite_part_ext(sprSkullChariot,0,0,0,64,64,x+12,y+12,0.6875,0.6875,-1,1)
    break;
    case 20: draw_sprite(sprStarShard,2,x+34,y+34)
    break;
    case 21: draw_sprite_part(sprReverseSatellite,0,9,18,44,44,x+12,y+12);
    break;
	case 22: 
		draw_sprite_ext(sprRumourCandleIcon,0,x+34,y+34,44/64,44/64,0,c_white,1);
		break;
	case 23: 
		draw_sprite_part(sprWither,0,32,16,44,44,x+12,y+12);
		break;
	case 24:  draw_sprite_ext(sprBallista,0,x+34,y+34,44/64,44/64,0,c_white,1);
		break;
	case 25:  
		draw_sprite_ext(sprSpawnerBack,0,x+34,y+34,44/64,44/64,0,c_white,1);
		draw_sprite_ext(sprSpawnerZombie,0,x+34,y+34,44/64,44/64,0,c_white,1);
		draw_sprite_ext(sprSpawnerCover,0,x+34,y+34,44/64,44/64,0,c_white,1);
		break;
	case 26:  draw_sprite(sprStarShard,3,x+34,y+34)
		break;
	case 27: 
		draw_sprite_ext(sprNewspaperTheifIcon,0,x+34,y+34,1,1,0,c_white,1);
		break;
		
}

