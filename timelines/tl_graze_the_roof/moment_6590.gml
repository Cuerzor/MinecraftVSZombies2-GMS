if LevelMain.dancing_score >= LevelMain.dancing_target_score{
	item_create(Camera.x,Camera.y+36,1,ClearItem)
}else {
    LevelMain.death = 3
}

