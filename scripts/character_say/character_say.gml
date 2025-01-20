/// @param character
/// @param sound
with Character{
	order+=1
	bubble_xscale=0
	bubble_yscale=0


	if (argument_count > 1) 
	{
		if (argument[1]!=0) 
		{
		    if audio_exists(argument[1])
		        audio_play_sound(argument[1],10,0)
		}
		else 
		{
			if argument[1] != -4 audio_play_sound(sndTalk,10,0)
		}
	}
	else
	{
		audio_play_sound(sndTalk,10,0)
	}

	for (i=0;i<maxNumber-1;i+=1){
	    chr_saying[i]=0
	}

	if argument[0]>=0{
		character_replace_order(argument[0])
		chr_saying[argument[0]]=1
		bubble_position=chr_position[argument[0]]
	}else{
	    if argument[0] == -1 bubble_position=0;
		if argument[0] == -2 bubble_position=2;
		if argument[0] == -3 bubble_position=3;
	}
}
