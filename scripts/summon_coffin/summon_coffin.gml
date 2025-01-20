var number,xx,yy,vacancy,max_time,times,created_count;
max_time = 255
times = 0
created_count = 0
vacancy = 0
with Room {
	if weaponType>=0 vacancy += 1
}
number = min(round(argument2-instance_number(CoffinRoom)/6),vacancy);

var has_coffin,rw,rnk;
repeat (number){
	times = 0
    do{
		times += 1
        rw=round(gauss(argument0,argument1))
        rnk=irandom(LevelMain.row_count-1)
        yy = rnk*80+184
        if (LevelMain.row_count==6 ) yy-= 40;
        if LevelMain.stage == 3 yy+= 40;
		has_coffin = 0
        with instance_position(rw*80+level_left_border - 4 ,yy,Room){
			if weaponType<0 has_coffin = 1
		}
		if times>max_time break;
		
    }until rw<10 and has_coffin==0 and rw>=1
    
	
    if rw<10 and has_coffin==0 and rw>=1 {
		instance_create_depth(rw*80+level_left_border - 4,yy,0,CoffinRoom)
		with instance_position(rw*80+level_left_border - 4 ,yy,Room){
			weaponType = -1
		}
		created_count += 1
	}
}

if created_count > 0 audio_play_sound(sndDirtRise,10,0)