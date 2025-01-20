event_inherited()

if stopped exit;

attack_confirm()

shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{
	if attacking=1 and unable=0 and !unable
	{
	    var a;
	    if irandom(4) == 0{
	        a=instance_create_depth(x+10*image_xscale,y+10*image_yscale,depth,Boulder)
	        a.damage=40
	    }
	    else {
			a=instance_create_depth(x+10*image_xscale,y+10*image_yscale,depth,Cobble)
	        a.damage=10
	    }
    
	    a.xspeed=10*image_xscale
	    a.row=row
	    a.owner=id
    
	    a.z=z
	    a.height=0+height
	    a.ground=ground
    
	    a.party=party
	    audio_play_sound(sndClick,10,0)
	}
	shoot_timer=42
}


if image_index>=0 and image_index<1 {
image_speed=0
image_index=0
}else image_speed=0.7
if bean=1{
    bean=0
    var a;
    repeat(15){
        a = instance_create_depth(x+10*image_xscale,y+10*image_yscale,depth,Boulder)
        a.yspeed = random(30)
        a.zspeed = random(3)-1.5
        a.xspeed = random_range(10,18)
        a.damage=40
        a.row=row
        a.owner=id
    
        a.z=z
        a.height=0+height
        a.ground=ground
    
        a.party=party
    }
    audio_play_sound(sndLaunch,10,0)
}
