/// @param object
/// @param is_destroy
/// @param number
/// @param command

var hurt,clr;
clr=c_white
hurt=part_emitter_create(partSystem)
part_emitter_region(partSystem,hurt,x-20,x+20,y-20,y+20,ps_shape_ellipse,ps_distr_linear)


repeat argument2{
switch argument0{
        case Obsidian:
			if HP<4001 clr=c_black
			if HP>=4001 clr=c_white
			break;
        case Snipenser: 
			clr=choose(c_dkgray,c_dkgray,c_dkgray,c_red)
			break;
        case Anvil: case VortexHopper: 
			clr=c_black
			break;
        case MoonlightSensor: 
			clr=make_color_rgb(86,69,43)
			break;
        case Glowstone: case GoldenApple: case GoldenDropper: 
			clr=c_yellow
			break;
        case TNT:
			clr=c_red
			break;
        case SoulForge: case Totenser: 
			clr=c_orange
			break;
        case Silvenser: 
			clr=choose(c_blue,c_white)
			break;
        case Magichest: 
			clr=choose(c_blue,c_white,c_white,c_red)
			break;
        case LilyPad: 
			clr=c_green
			break;
        case GravityBlock: 
			clr=c_fuchsia
			break;
        case DreamCrystal: 
			clr=make_color_rgb(255,127,255)
			break;
        case WoodenDropper: 
			clr=choose(make_color_rgb(185,149,94),make_color_rgb(97,74,45))
			break;
        case ThunderDrum: 
			clr=choose(make_color_rgb(240,218,190),c_red)
			break;
		case TeslaCoil: 
			clr=choose(c_white,c_white,c_red)
			break;
		case GiantBowl: 
			clr=choose(c_black,c_yellow,make_color_rgb(200,120,120))
			break;
		case NoteBlock: 
			clr = choose(c_dkgray,make_color_rgb(153,92,66));
			break;
		case GravitationBomb: 
			clr = make_color_rgb(100,0,249)
			break;
		case LightningOrb: 
			clr = make_color_rgb(174,111,0)
			break;
		case HellFire:
			if (cursed_fire)
			{
				clr = make_color_rgb(13,20,12);
			}
			else
			{
				clr = make_color_rgb(200,120,120);
			}
			break;
		case DesirePot: 
			clr = make_color_rgb(93,150,97);
			break;
			
		case GunpowderBarrel:
			clr=make_color_rgb(185,149,94);
			break;
			
			
			
			
			
		case AntiGravityBlock: 
			clr=c_lime
			break;
        case DiamondSpikes: 
			clr = c_aqua
			break;
		case CommandBlock:
			switch (round(image_index))
			{
				case 0: 
					clr=make_color_rgb(198,125,78)
					break;
				case 1: 
					clr=make_color_rgb(109,78,198)
					break;
				case 2: 
					clr=make_color_rgb(78,198,141)
					break;
			}
			break;
        default:
            clr=c_dkgray
			break;
}

if (argument3)
{
	var grey = dot_product_3d(color_get_red(clr), color_get_green(clr), color_get_blue(clr), 0.5, 0.5, 0.5);
	clr = make_color_rgb(grey,grey,grey)
}

if (argument0==MineTNT){
	part_emitter_burst(partSystem,hurt,global.partDirt,1)
    part_type_life(global.partDirt,15,15)
    part_type_speed(global.partDirt,2.5,2.5,0,0)
}else if (argument0==LightningOrb){
	if (argument1)
	{
		part_type_color1(global.partCrack,clr)
		part_emitter_burst(partSystem,hurt,global.partCrack,1)
	}
	else
	{
		part_emitter_burst(partSystem,hurt,global.partStatic,1)
	}
}else {
    part_type_color1(global.partCrack,clr)
	if argument1=0 {
		part_emitter_burst(partSystem,hurt,global.partCrack,1)
	}else {
		if (argument0 == Magichest)
		{
			if !swallowing
				part_emitter_burst(partSystem,hurt,global.partCrack,1)
		}
		else if (argument0 == VortexHopper)
		{
			if !spinning 
				part_emitter_burst(partSystem,hurt,global.partCrack,1)
		}
		else
		{
			part_emitter_burst(partSystem,hurt,global.partCrack,1) 
		}
	}
}
}part_emitter_destroy(partSystem,hurt)
