if (LevelMain.difficulty == game_difficulty.Hard) exit;

var i,ins;
if LevelMain.row_count=4 
{
	for (i=0;i<4;i+=1){
		with Cart{
			if row == i+1
			continue;
		}
	    ins=instance_create_depth(level_left_border - 64 -i*32,200+i*80,0,Cart)
	    with ins row = i+1
	}
}

if LevelMain.row_count=5 {
    if LevelMain.stage = 3{
        for (i=0;i<5;i+=1){
			with Cart{
				if row == i+1
				continue;
			}
            ins=instance_create_depth(level_left_border - 64 -i*32,200+i*80,0,Cart)
            with ins row = i+1
        }
    }else{
    for (i=0;i<5;i+=1){
		with Cart{
				if row == i+1
				continue;
			}
        ins=instance_create_depth(level_left_border - 64 -i*32,160+i*80,0,Cart)
        with ins row = i+1
    }
    }
}if LevelMain.row_count=6 for (i=0;i<6;i+=1){
	with Cart{
		if row == i+1
		continue;
	}
    ins=instance_create_depth(level_left_border - 64 -i*32,120+i*80,0,Cart)
    with ins row = i+1
}
