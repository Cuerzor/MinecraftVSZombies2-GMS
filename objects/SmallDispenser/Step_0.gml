event_inherited()

if stopped exit;

attack_confirm()

shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{
	if attacking=1 and unable=0 and !unable{
	    var a;
	    a=instance_create_depth(x+10*image_xscale,y+10*image_yscale,depth,SnowBall)
	    a.damage=20
	    a.xspeed=10*image_xscale
	    a.row=row
	    a.owner=id
    
	    a.z=z
	    a.height=22*image_yscale+height
	    a.ground=ground
	    a.image_xscale=image_xscale
	    a.image_yscale=image_yscale
    
    
	    a.party=party
	    audio_play_sound(sndBow,10,0)
	}
	shoot_timer = 42;
}

if image_index>=0 and image_index<1 {
image_speed=0
image_index=0
}else image_speed=0.7
if bean=1{
    bean=0
    var a;
    a=instance_create_depth(x+10,y+8,depth,LargeSnowball)
    a.xspeed=7
    a.row=row
    a.height=height
    a.z=z
    a.ground=ground
    audio_play_sound(sndOdd,10,0)
}
