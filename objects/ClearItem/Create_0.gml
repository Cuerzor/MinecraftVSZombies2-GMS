fading = 0

character_start_timer = 0;

is_money_chest = false;
image_speed = 0

event_inherited()
if !level_cleared(global.level){
    if (code_to_level(global.level) >= 1 and code_to_level(global.level) <= 4) 
	or (code_to_level(global.level) > 5 and code_to_level(global.level) < 10) 
        or global.level == 3.05 or global.level == 4.05{
            sprite_index=sprCardItem
            NoShadow=1
            img=0
            if global.level == 3.05 image_index = 1;
			if global.level == 4.05 image_index = 2;
    }if global.level=1.05{
        sprite_index=sprAlmanac
    }if global.level=2.05{
        sprite_index=sprEnderChest
    }if global.level=1.11{
        sprite_index=sprDreamKey
    }
}
//Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!//
//Warning!Warning!Warning!Warning!Warning!Warning!//
if global.level=4.10 sprite_index=sprEmpty
//Warning!Warning!Warning!Warning!Warning!Warning!//
//Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!Warning!//

//ֻ↑只有你自己能看到还Warning个屁
switch global.level {
    case 0:case 1.10:case 2.10:
		sprite_index=sprPaperDrop
		break;
	case 3.10:
		sprite_index=sprScrollDrop
		break;
    case 1.01:spr=sprSmallDispenser;break;
    case 1.02:spr=sprMoonlightSensor;break;
    case 1.03:spr=sprGlowstone;break;
    case 1.04:spr=sprImpiston;break;
    case 1.06:spr=sprTNT;break;
    case 1.07:spr=sprSoulForge;break;
    case 1.08:spr=sprSilvenser;break;
    case 1.09:spr=sprMagichest;break;
    case 2.01:spr=sprLilyPad;break;
    case 2.02:spr=sprDrivenser;break;
    case 2.03:spr=sprGravityBlock;break;
    case 2.04:spr=sprVortexHopper;break;
    case 2.06:spr=sprPistenser;break;
    case 2.07:spr=sprTotenser;break;
    case 2.08:spr=sprDreamCrystal;break;
    case 2.09:spr=sprDreamSilk;break;
    case 3.01:spr=sprWoodenDropper;break;
    case 3.02:spr=sprSpikeBlock;break;
    case 3.03:spr=sprStoneDropper;break;
    case 3.04:spr=sprThunderDrum;break;
    case 3.05:spr=sprDiamondSpikes;break;
    case 3.06:spr=sprGoldenApple;break;
	case 3.07:spr=sprTeslaCoil;break;
	case 3.08:spr=sprStoneFence;break;
	case 3.09:spr=sprGiantBowl;break;
	case 4.01:spr=sprNoteBlock;break;
	case 4.02:spr=sprGravitationBomb;break;
	case 4.03:spr=sprDoublenser;break;
	case 4.04:spr=sprDevourer;break;
	case 4.05:spr=sprCommandBlock;break;
	case 4.07:spr=sprLightningOrb;break;
	case 4.08:spr=sprHellFire;break;
	case 4.09:spr=sprDesirePot;break;
}

if global.level!=0 if level_cleared(global.level){
    sprite_index=sprMoneyChest
    if global.level>1 
		is_money_chest = true;
}

if sprite_index==sprEmpty show_message("下一关仍在开发中！")

