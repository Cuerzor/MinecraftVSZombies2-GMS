with EnemyController
{
	var allow,zx,zy,z,i2,zomnum,zomx,zomy;
	allow=0
	zomnum = 0;

	var endless = (code_to_chapter(global.level) == 13);
	if LevelMain.choosing=1{
	    do {
			for (i2=1;i2<=EnemyTypeCount;i2+=1){
				var f=0;
				f= EnemyController_enemy_get_type(i2) * EnemyController_enemy_get_weight(i2)
    
	    		if f!=0 {
				
					repeat(ceil(totalWave/10/f)){
						do{
							zx=1052+random(32)+random(160)+(i2==5)*26+(i2==10 or i2==13 or i2==18)*32+(i2==17)*16
							zy=200+random(336)
							if (LevelMain.stage == 4) 
								zy = 200+random(260)
						
							zy += random(32)+(i2==1)*26;
						
							allow=1
							for(var e=0;e<zomnum;e++){
								//if point_distance(zx,zy,zomx[e],zomy[e])<32{
								if rectangle_in_rectangle(zx-20,zy-80,zx+20,zy,zomx[e]-20,zomy[e]-80,zomx[e]+20,zomy[e]){
									allow = 0
									break;
								}
							}
						}until allow=1
			
						zomx[zomnum]=zx
						zomy[zomnum]=zy
						zomnum ++;

						z= enemy_create(zx,zy,i2,1)
						if (i2 == EnemyType.ShikaisenZombie)
						{
							var pot = shikaisen_pot_create(z);
							pot.mode = 0;
						}
	            		z.mode=0
						if (i2>4 and !endless)
						{
							if global.ZombiesMet <= i2
							{
								global.ZombiesMet = i2
								save_write_user(userPath, UserSave.ZombiesMet,global.ZombiesMet)
							}
						}
					}
				}
			}
	    }until(zomnum>=6)
    
	    if LevelMain.stage=2 {
	        var boated=0;
			with Zombie{
				if mode == 0 and type <= 4 boated += 1
			}
			boated = round(boated/3*2)
	        do {
				with (Zombie){
					if mode == 0 and boat == 0 and type <= 4 and boated{
						boat = 1
						boated -= 1
					}
				}
	        }until boated<=0 
	    }
	}
}