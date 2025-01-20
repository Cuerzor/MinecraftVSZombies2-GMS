event_inherited()
if pausing exit;

cry_timer = timer_go(cry_timer);
if (cry_timer <= 0)
{
	if !frozen 
	and !audio_is_playing(sndSpider1) 
	and !audio_is_playing(sndSpider2) 
	and !audio_is_playing(sndSpider3) 
	and !audio_is_playing(sndSpider4) and mode!=0 and  LevelMain.death!=1{
	    audio_play_sound(choose(sndSpider1,sndSpider2,sndSpider3,sndSpider4),10,0)
	}
	cry_timer = 150;


}

body_index = (HP<=maxHP/2)

if(dead){
    if(deathReason=1){  
        image_speed=0
        if sprite_index!=sprSpiderDeath {
            sprite_index=sprSpiderDeath
            image_index=0
        }
        if round(image_index)<4 image_index+=0.3*speedModifier
        xspeed=0
    }
}


var climbing;
climbing=0
treading=0
inGravity=0
NoGravity = false;

with GravityBlock if x-32<other.x and x+32>other.x and row=other.row other.inGravity=1

if instance_exists(clmobj){
	 
}else clmobj=-4
if !dead{
if clmobj and !inGravity {
    if (collision_rectangle(x,y-sprite_height,x-sprite_width/2,y,clmobj,0,1) and party!=clmobj.party and row == clmobj.row)
    {
        with (clmobj)
        {
            if (other.Theight < Theight + (bbox_bottom-bbox_top)-10* image_yscale )
                climbing = true;
            if (other.Theight >= Theight + (bbox_bottom-bbox_top)-10*image_yscale and other.Theight < Theight + (bbox_bottom-bbox_top))
                other.treading = true;
        }
    }
}

if (climbing == true){
    NoGravity = true;
    height+=3*speedModifier
    //height = min(height,clmobj.Theight + (clmobj.sprite_height-10* clmobj.image_yscale)  - Eheight)
    xspeed=0
}
if (treading == true){
    NoGravity = true;

}
}

if mode=2{
    xspeed=0
}

var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier))

if mode!=0{
    if mode=1 and !dead and !climbing{
        leg_a+=1*speedModifier
        leg_angle=45+sin(leg_a/2)*11
    }else {
        leg_a=0
        leg_angle=45-((45-leg_angle)*limbSpeed)
    }
    if mode=2 and !dead{
        head_a+=1 * damageModifier
        head_angle=(1+sin(head_a/2))*7.5
    }else {
        head_a=0;
        head_angle*=limbSpeed
    }
}

