/// @param value
with LevelMain{
	if energy + argument0 < 0{
		energy=0
		//display_energy=0
	}else if energy + argument0 > 9990{
		energy=9990
		//display_energy=9990
	}else{
		energy+=argument0
		//display_energy+=argument0
	}
}