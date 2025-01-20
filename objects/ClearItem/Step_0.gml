event_inherited()
if pausing exit;

character_start_timer = timer_go(character_start_timer);
if (alarm_triggered(character_start_timer))
{
	if sprite_index!=sprMoneyChest {
	    character_start(code_to_chapter(global.level),code_to_level(global.level),51)
	}else{
	    LevelMain.portal=2
	}
}

if moving=1
{
    NoShadow=1
    target=999
    
    move_towards_point(Camera.x,Camera.y,point_distance(Camera.x,Camera.y,x,y)/3)
    if image_xscale<3
	{
	    image_xscale+=1/60
	    image_yscale+=1/60
    }
}
if fading = 1 image_alpha-=1/15
x = min(1100,x)

