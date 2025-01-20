event_inherited()


if (bean)
{
	image_index = 1;
}
else
{
	image_index = 0;
}

if stopped exit;

produce_timer = alarm_go(produce_timer);
if (produce_timer <= 0)
{
	if party=global.OwnParty
	{
	    var gunpowder = item_create(x,z,1,Gunpowder)
		if (bean)
		{
			gunpowder.danger = true;
		}
	    audio_play_sound(sndThrow,10,0)
	}
	else 
	if global.GameMode == game_mode.PVE
	{
		energy_add(-50)
	}
	produce_timer = 720;
}

if produce_timer <= 30 
    private_white_alpha=0.5-produce_timer/60 
else 
    private_white_alpha-=1/60
    
private_white_alpha=max(private_white_alpha,0)
private_white_alpha=min(private_white_alpha,1)
