/// @param instance_id
/// @param tag
/// @param value
var ins = argument0,tag = argument1,value = argument2;

switch (tag){
	case "friction": 
		ins.friction = value;
		return true;
	case "gravity": 
		ins.gravity = value;
		return true;
	case "gravity_direction": 
		ins.gravity_direction = value;
		return true;
	case "hspeed": 
		ins.hspeed = value;
		return true;
	case "vspeed": 
		ins.vspeed = value;
		return true;
	case "xstart": 
		ins.xstart = value;
		return true;
	case "ystart": 
		ins.ystart = value;
		return true;
	case "xprevious": 
		ins.xprevious = value;
		return true;
	case "yprevious": 
		ins.yprevious = value;
		return true;
	case "sprite_index": 
		ins.sprite_index = value;
		return true;
	case "mask_index": 
		ins.mask_index = value;
		return true;
	case "image_alpha": 
		ins.image_alpha = value;
		return true;
	case "image_angle": 
		ins.image_angle = value;
		return true;
	case "image_blend": 
		ins.image_blend = value;
		return true;
	case "image_index": 
		ins.image_index = value;
		return true;
	case "image_speed": 
		ins.image_speed = value;
		return true;
	case "image_xscale": 
		ins.image_xscale = value;
		return true;
	case "image_yscale": 
		ins.image_yscale = value;
		return true;
	case "solid": 
		ins.solid = value;
		return true;
	case "visible": 
		ins.visible = value;
		return true;
	case "alarm[0]": 
		ins.alarm[0] = value;
		return true;
	case "alarm[1]": 
		ins.alarm[1] = value;
		return true;
	case "alarm[2]": 
		ins.alarm[2] = value;
		return true;
	case "alarm[3]": 
		ins.alarm[3] = value;
		return true;
	case "alarm[4]": 
		ins.alarm[4] = value;
		return true;
	case "alarm[5]": 
		ins.alarm[5] = value;
		return true;
	case "alarm[6]": 
		ins.alarm[6] = value;
		return true;
	case "alarm[7]": 
		ins.alarm[7] = value;
		return true;
	case "alarm[8]": 
		ins.alarm[8] = value;
		return true;
	case "alarm[9]": 
		ins.alarm[9] = value;
		return true;
	case "alarm[10]": 
		ins.alarm[10] = value;
		return true;
	case "alarm[11]": 
		ins.alarm[11] = value;
		return true;
	case "path_position": 
		ins.path_position = value;
		return true;
	case "path_positionprevious": 
		ins.path_positionprevious = value;
		return true;
	case "path_endaction": 
		ins.path_endaction = value;
		return true;
	case "path_scale": 
		ins.path_scale = value;
		return true;
	case "path_speed": 
		ins.path_speed = value;
		return true;
	case "path_orientation": 
		ins.path_orientation = value;
		return true;
	case "timeline_index": 
		ins.timeline_index = value;
		return true;
	case "timeline_loop": 
		ins.timeline_loop = value;
		return true;
	case "timeline_position": 
		ins.timeline_position= value;
		return true;
	case "timeline_running": 
		ins.timeline_running = value;
		return true;
	case "timeline_speed": 
		ins.timeline_speed = value;
		return true;
	default:
		return false;
}
