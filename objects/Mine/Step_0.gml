event_inherited();

if pausing or LevelMain.time == 0 or LevelMain.minigame == 2 or code_to_level(global.level) == 11 open = 0
else open = 1

if(open=0) {
    image_speed=0
}else if(open=1) {
	image_speed=1
}

with EnemyController{
	if wave>totalWave and EnemyNumber=0{
		other.open=0
	}
}

if pausing exit;

produce_timer = alarm_go(produce_timer)
if alarm_triggered(produce_timer){
	produce_timer =300
	if(open=1){
	item_create(x+16,z,1,Redstone)
	audio_play_sound(sndThrow,10,0)
}



}

position_set(0,-32)
if(open=0) {
    produce_timer =120
}else if(open=1) {
	if produce_timer  == -1 produce_timer =120
}