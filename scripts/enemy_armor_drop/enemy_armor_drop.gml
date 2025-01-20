/// @param enemy_x
/// @param enemy_y
/// @param depth
/// @param xscale
/// @param yscale
/// @param type

var xx=argument0,
	yy = argument1,
	dpt = argument2,
	xsc = argument3,
	ysc = argument4,
	type = argument5,
	cap = noone;
	
switch (type){

	case 1:
		cap=instance_create_depth(xx-7 * xsc,yy-95 * ysc,dpt,ZombieCap)
		cap.image_xscale=xsc
		cap.image_yscale=ysc
		cap.sprite_index=sprCap
		break;
	case 2:
		cap=instance_create_depth(xx-7 * xsc,yy-95 * ysc,dpt,ZombieCap)
		cap.image_xscale=xsc
		cap.image_yscale=ysc
	    cap.sprite_index=sprHelmet
		break;
	case 3:
	    cap=instance_create_depth(xx-24 * xsc,yy-66 * ysc,dpt,Flag)
	    cap.sprite_index=sprFlag
	    cap.image_xscale=xsc
	    cap.image_yscale=ysc
		break;
	case 4:
	    cap=instance_create_depth(xx+15 * xsc,yy-86 * ysc,dpt,ZombieCap)
	    cap.sprite_index=sprReverseHelmet
	    cap.image_xscale=xsc
	    cap.image_yscale=ysc
		break;
	case 5:
	    var cap;
	    cap=instance_create_depth(xx+15 * xsc,yy-86 * ysc,dpt,ZombieCap)
	    cap.sprite_index=sprBerserkerHelmet
	    cap.image_xscale=xsc
	    cap.image_yscale=ysc
		break;
	case 6:
	    var cap;
	    cap=instance_create_depth(xx+10 * xsc,yy-96 * ysc,dpt,ZombieCap)
	    cap.sprite_index=sprWickedHermitZombieHat
	    cap.image_xscale=xsc
	    cap.image_yscale=ysc
		break;
	case 7:
	    var cap;
	    cap=instance_create_depth(xx+9 * xsc,yy-81 * ysc,dpt,ZombieCap)
	    cap.sprite_index=sprSkeletonWarriorHelmet
	    cap.image_xscale=xsc
	    cap.image_yscale=ysc
		break;
}
return cap;