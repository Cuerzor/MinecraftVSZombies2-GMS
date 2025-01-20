/// @param x
/// @param y
/// @param z
/// @param party 
/// @param radius
/// @param damage
/// @param damage_type
/// @param death_reason

var dr;
dr = argument7
if dr == 0 dr =1;

with (Enemy) 
{
	if isblown(argument0,argument1,argument2,argument3,argument4)
	{
        behurt(argument5,dr,argument6,1)
	}
}
with (Obstacle) 
{
	if isblown(argument0,argument1,argument2,argument3,argument4)
	{
        behurt(argument5,dr,argument6,1)
	}
}
with (Weapon) 
{
	if isblown(argument0,argument1,argument2,argument3,argument4)
	{
		var no_damage = 0;
		if (bbox_bottom - bbox_top <= 64)
		{
			with (protector)
			{
				if (isblown(argument0,argument1,argument2,argument3,argument4))
				{
					no_damage = 1;
				}
			}
		}
		
		if (no_damage == 0){
	        behurt(argument5,dr,argument6,1)
	        if argument6 == 4 {
	            if Mech=1 and !pro_electricity and !shorted{
	                shorted=1
	                short_timer=240
	                if !audio_is_playing(sndPowerOff) audio_play_sound(sndPowerOff,10,0)
	            }if object_index=TNT charged=1
	        }
		}
    }
}	

with (Boss) 
{
    if isblown(argument0,argument1,argument2,argument3,argument4)
	{
        behurt(argument5,dr,argument6,1)
        if (argument6) 
		{
            if object_index=Frankenstein 
			{
                shorted=1
                audio_play_sound(sndPowerOff,10,0)
            }
        }
    }
}