event_inherited()

sprite_index=sprBurningFurnace
if unable {
    sprite_index=sprFurnace
    shining = 0
}else{
    shining = 1
}



image_speed=0
if stopped exit;

image_speed=0.5

produce_timer = alarm_go(produce_timer);
if (alarm_triggered(produce_timer))
{
	if party=global.OwnParty
	{
		item_create(x,z,1,Redstone)
		if (bean) 
		{
		    audio_play_sound(sndPotion,10,0)
		}
		else 
		{
		    audio_play_sound(sndThrow,10,0)
		}
		produce_timer = 720;
    
	}
	else if global.GameMode == game_mode.PVE
	{
		energy_add(-25)
		produce_timer = 720;
	}
}

ultimate_interval_timer = alarm_go(ultimate_interval_timer);
if (alarm_triggered(ultimate_interval_timer))
{
	if (bean)
	{
		ultimate_interval_timer = 5;
	}
	produce_timer = 1;
}

ultimate_timer = alarm_go(ultimate_timer);
if (alarm_triggered(ultimate_timer))
{
	bean = false;
}






if produce_timer <= 30 
    private_white_alpha=0.5- produce_timer / 60;
else 
    private_white_alpha-=1/60
    
private_white_alpha=max(private_white_alpha,0)
private_white_alpha=min(private_white_alpha,1)


if bean!=1{
	ultimate_timer = 60;
	ultimate_interval_timer = 5;
}


