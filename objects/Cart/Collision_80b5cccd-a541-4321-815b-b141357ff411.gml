if still=1 and other.party != party and !other.harmless and other.row=row and !LevelMain.death and other.Theight < Theight+64 {
    still=0
    other.HP=0
    other.deathReason=1
    
    if (type == 2)
	{
        if !LevelMain.nightmare audio_play_sound(sndMeow,10,0)
        else audio_play_sound(sndCatScream,10,0)
    }
	else if (type == 4)
	{
        bullet_create(x + rotary_x(8 + ballista_line_length, -4, image_angle, image_xscale, image_yscale), z, z- (y + rotary_y(6 + ballista_line_length, -4, image_angle, image_xscale, image_yscale)), CrossbowBolt, 1200, 20, 0, 0, party)
		audio_play_sound(sndLawnmower,10,0) 
		have_bolt = 0;
	}
	else 
	{
        audio_play_sound(sndLawnmower,10,0) 
	}
}

