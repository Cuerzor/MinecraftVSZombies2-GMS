var number,xx,yy,vacancy,max_time,times,spawner_x_array,spawner_y_array,spawner_counts;
max_time = 255
times = 0
vacancy = 0
spawner_counts = 0;
spawner_x_array[0] = 0;
spawner_y_array[0] = 0;
with Room {
	if weaponType>=0 vacancy += 1
}
number = min(round(argument2-instance_number(Spawner)/6),vacancy);

var has_spawner,rw,rnk;
repeat (number){
	times = 0
    do{
		times += 1
		do
		{
			rw=round(gauss(argument0,argument1))
		}
		until rw >= 1 and rw <= 9
        rnk=irandom(LevelMain.row_count-1)
		xx = rw*80+level_left_border - 4;
        yy = rnk*80+152;
		if (LevelMain.row_count == 4) 
			yy+= 40;
        if (LevelMain.row_count == 6) 
			yy-= 40;
        if LevelMain.stage == 3 
			yy+= 40;
		has_spawner = 0
        with instance_position(xx, yy, Room){
			if weaponType<0 
				has_spawner = 1;
		}
		
		with (SpawnerCell){
			if (target_x == xx and target_z == yy)
			{
				has_spawner = 1;
			}
		}
		
		for (var count = 0; count < spawner_counts; count++)
		{
			if (spawner_x_array[count] == xx and spawner_y_array[count] == yy)
			{
				has_spawner = 1;
			}
		}	
		
    }until has_spawner==0 or times>max_time
    
	
    if has_spawner==0 {
		
		spawner_counts ++;
		spawner_x_array[spawner_counts - 1] = xx;
		spawner_y_array[spawner_counts - 1] = yy;
		with (instance_create_depth(level_right_border + 16,yy - 600,0,SpawnerCell))
		{
			target_x = xx;
			target_z = yy;
			position_init(yy,600)
		}
		
	}
}