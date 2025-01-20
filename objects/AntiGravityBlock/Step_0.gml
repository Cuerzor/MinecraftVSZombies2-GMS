event_inherited()

if stopped exit;

depth=11
with Enemy 
{
	if party != other.party and row=other.row and other.x-32<x and other.x+32>x and Theight<48+other.Theight and Theight>=other.Theight{
	    if armor_type > 0 {
	        var cap = enemy_armor_drop(x, y, depth -1, image_xscale, image_yscale, armor_type);;
	        if armor_type=1 {
	            cap.image_index=2-(armor_health*3-1) div 370
	        }if armor_type=2 {
	            cap.image_index=2-(armor_health*3-1) div 1110
	        }if armor_type=3 {
	            cap.image_index=1-(armor_health*3-1) div 200
	        }if armor_type=7 {
	            cap.image_index=2-(armor_health*3-1) div 300
	        }
	        cap.xspeed=0
	        cap.vspeed=-10
	        cap.gravity=0
	        cap.HP=armor_health
	        armor_type=0
	    }
	}
}

if bean=1{
    if bean_timer = 150 audio_play_sound(sndOdd,10,0)
    wave_timer= timer_go(wave_timer)
    bean_timer= timer_go(bean_timer)
    if wave_timer = 0{
        with instance_create_depth(x,y,depth,ForceWave){
            type = 0
            position_init(other.z,other.height)
        }
        wave_timer = 2
    }
    
    if bean_timer <= 0{
        bean = 0
    }
    
    with Enemy {
        if row = other.row and party!=other.party and other.x-32<x and other.x+32>x{
            fallSpeed = 15
        }
    }
}else{
    wave_timer = 2
    bean_timer = 150
}