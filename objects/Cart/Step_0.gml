event_inherited();

type =  LevelMain.stage;
switch (type)
{
	case 0:
		sprite_index=sprFurnaceCart
		break;
	case 1:
		sprite_index=sprPumpkinWagon
		break;
	case 2:
		sprite_index=sprNyanCat
		image_index= LevelMain.nightmare
		break;
	case 3:
		sprite_index=sprSkullChariot
		break;
	case 4:
		sprite_index=sprBallista
		break;
}


if !LevelMain.pausing and !LevelMain.death and enter=1{
    if x<=level_left_border x+=8
	position_update(-32)
	row=get_row(z)
}


bonus_timer = timer_go(bonus_timer);
if (alarm_triggered(bonus_timer))
{
	collected_money_create(x, y, 1, 0, 1);

	points_sound_pitch_raise(audio_play_sound(sndPoints,10,0))
	instance_destroy()
}

if pausing exit;




position_update(-32)
row=get_row(z)

if still=0{
	x+=10
	if (type == 2 and !LevelMain.nightmare) 
		height=sin(x/16)*2
}
if x>level_left_border{
    enter=0
}
with Cart if row=other.row and x<other.x instance_destroy()


if (type == 4)
{
	if (still == 1)
	{
		ballista_line_length = (ballista_line_length - 10) * 4/5 + 10
	}
	else
	{
		ballista_line_length += 2
	}
	ballista_line_length = min(24,max(0, ballista_line_length))
}

depth=-z-6

