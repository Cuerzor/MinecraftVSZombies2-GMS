/// @description Insert description here
// You can write your code in this editor

if pausing exit;

var triggered,lid_collided,bullet_id,lid_id;
triggered = true
lid_collided = false;
bullet_id = other.id;
lid_id = coffinLid;

if instance_exists(lid_id){
	with bullet_id{
		if (xspeed > 0 and xprevious<other.x){
			if (place_meeting(x,y,lid_id)){
		//if (xspeed > 0 and x<other.x){
		//	if (place_meeting(x+xspeed,y+zspeed+yspeed,lid_id)){
				lid_collided = true;
			}
		}
	}
}

if (lid_collided and !(bullet_id.pierce_times > 0 or bullet_id.infinite_pierce)){
	with bullet_id{
		with lid_id{
			event_perform(ev_collision,Bullet)
		}
	}
	triggered = false
}



if triggered {
	event_inherited()
}