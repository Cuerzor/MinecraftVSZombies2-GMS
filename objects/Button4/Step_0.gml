event_inherited()

stop=0
if (instance_exists(LevelMain)){
	if LevelMain.pausing or LevelMain.clear stop =1

	    if LevelMain.choosing=1 {
	        if instance_exists(CardChooser) {
	            if CardChooser.speed>0 stop=1
	        }else stop=1
	    }
	    if instance_exists(Dialog) stop=1
}

if (room == roomRumourCrusher){
	if (RumourCrusher.running == false or RumourCrusher.pausing) 
		stop = true;

	if (RumourCrusher.start == true){
		y /= 2
	} 
}

depth=-780



