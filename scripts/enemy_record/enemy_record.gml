if argument0 > 4{
    if (global.RecordedZombies <= argument0) {
               
        global.ZombiesMet = argument0; 
        global.RecordedZombies = argument0;
                    
        save_write_user(userPath, UserSave.ZombiesMet,global.ZombiesMet)
		save_write_user(userPath, UserSave.RecordedZombies,global.RecordedZombies)
    }
	//恐怖之母 和 恐怖寄生虫
    if argument0 == 13{
        if (global.ZombiesMet < 14) {
            global.ZombiesMet = 14;
            global.RecordedZombies = 14;
                    
            save_write_user(userPath, UserSave.ZombiesMet,global.ZombiesMet)
			save_write_user(userPath, UserSave.RecordedZombies,global.RecordedZombies)
        }
    }
	//地狱战车 和 灵魂沙王
	if argument0 == 18{
        if (global.ZombiesMet < 19) {
            global.ZombiesMet = 19;
            global.RecordedZombies = 19;
                    
            save_write_user(userPath, UserSave.ZombiesMet,global.ZombiesMet)
			save_write_user(userPath, UserSave.RecordedZombies,global.RecordedZombies)
        }
    }
	
}
