totalWave=20;waveInterval=10;
	EnemyController_enemy_init()
	
	if total_rounds==0{
		REGU = 1;
		LEAT=1;
		IRON=1;
		pro=1.15
	}else{
			var rand,max_type,allow,rep=0;
			max_type = min(floor(total_rounds/4)+2,5)
			allow=1
			
			var max_weight = min(50,sqr( max(2, round(total_rounds/2) ) ) );
			
			for(var i =0;i<max_type;i++){
				do{
					allow = 1;
					
					do 
					{
						rand[i] = irandom_range(3,EnemyTypeCount)
						if (chance(min(total_rounds, 8)/10 ,1))
						{
							rand[i] = EnemyType.MutantZombie;
						}
					}
					until(EnemyController_enemy_get_weight(rand[i]) <= max_weight and EnemyController_enemy_get_weight(rand[i]) != 0)
					
					
					rep = 0
					for(var j =0;j<i;j++){
						if rand[i]==rand[j] {
							rep = 1
							break;
						}
					}
					if rand[i]==EnemyType.Zombie 
					or rand[i]==EnemyType.LeatherCappedZombie 
					or rand[i]==EnemyType.FlagZombie
					or rand[i]==EnemyType.ParasiteTerror 
					or rand[i]==EnemyType.Anubisand 
					or rand[i]==EnemyType.SpellZombie{
						allow = 0 
					}else if rep{
						allow = 0
					}else{
						if chance(5-min(floor(total_rounds/5)+1, 5), 10){
							allow = 0;
						}
						if LevelMain.time == 1 and rand[i]==6 allow = 0 
					}
					
				}until allow == 1
			}
			
			REGU = 1;
			LEAT=1;
			for(var i =0;i<max_type;i++){
				EnemyController_enemy_set_type(rand[i],1)
			}
			pro=min(total_rounds/100+1.15,1.3)
	}