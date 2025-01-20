event_inherited()

depth = -z - 4;
protected = -4
with Weapon {
	if object_index != StoneFence and object_index!=LilyPad{
		if row== other.row and roomPlace == other.roomPlace {
			other.protected = id
		}
	}
}
if(HP>maxHP*2/3 and HP<=maxHP) image_index=0
if(HP>maxHP/3 and HP<=maxHP*2/3) image_index=1
if(HP>0 and HP<=maxHP/3) image_index=2

if stopped exit;

if bean = 1{
	audio_play_sound(sndIronCurtain,10,0)
	with Weapon{
		if isblown(other.x,other.y,other.z,!other.party,120){
			curtain_timer = 150
		}
	}
	bean = 0
}



