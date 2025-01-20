/// @description 下一波开始
maxHP=0

var endless = (code_to_chapter(global.level) == 13);

var i;
if start=2{
    instance_create_depth(Camera.x,Camera.y,-810,HugeWaveImage)
    next_wave_timer = 180;
    start=3
    flg=1
    
}else
{

//轮数增加
if LevelMain.endless{
	if wave == waveInterval+1{
		rounds+=1
	}
}


if global.level=1.11 {
	var frk = noone;
    with Zombie  if special=1 frk=id
	if instance_exists(frk){
	    music_play(mscFrankenstein)
	    global.FrankensteinFound=1
	    save_write_user(userPath, UserSave.FrankensteinFound,1)
	    wave=41
	    Bolt=1
	    with frk{
	        other.Boltx=x
	        other.Bolty=y
	        instance_destroy()
	    }
	    LevelMain.lightning=1
		var Franken;
	    Franken=instance_create_depth(Boltx,Bolty-80,0,Frankenstein)
	    Franken.row=3
	    audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
	    audio_play_sound(sndBolt,10,0)
    
	}
}




//最后关卡
//万圣夜
if global.level=1.11{
    if wave=16{
        LevelMain.rain_timer=1 
        LevelMain.rain_sound = audio_play_sound(sndRain,10,1)
        LevelMain.lightning=irandom_range(150,300)
    }
    if wave==40{
        var Frank;
        Frank=summon_zombie(1,3,1)
        Frank.special=1;
    }
    GHOS=(wave>=16)
}

if LevelMain.minigame=2{
    
    LEAT=(wave>=8)
    IRON=(wave>=16)
}
//梦境世界
if global.level=2.11{
    if wave = 16 instance_create_depth(Camera.x,Camera.y,0,Nightmare)
    else if wave == 40{
		if !audio_is_playing(sndSnowScreen) 
			snowscreen_sound = audio_play_sound(sndSnowScreen,10,1)
	}else if wave == 41{
		if audio_exists(snowscreen_sound) audio_stop_sound(snowscreen_sound)
	}else if wave = 43{
        wave = 44
		color_screen_set_color(1, c_white);
		color_screen_set_alpha(1, 0);
		color_screen_set_alpha_speed(1, 1/15);
		color_screen_set_time(1, true, 30);
    }else if wave == 44{
        wave = 45
		with Character{
			character_init()
			villager = 1
			doremy = 2
		}
		character_start(2,11,51)
        LevelMain.nightmare = 0
    }
}
//辉针城
if global.level=3.11{
    if wave == 40{
		if (!instance_exists(Wither))
		{
			with (instance_create_depth(1100, 392,0, Wither))
			{
				debuted = 0;
			}
		}
	}
}


//一大波事件
if start=3 {
    if LevelMain.stage == 1 and LevelMain.minigame!=4 and global.level!=1.01{
        summon_coffin(9,1,2)
    }if LevelMain.stage == 2 and global.level!=2.06{
        instance_create_depth(camera_get_view_x(view_camera[0])-100,camera_get_view_y(view_camera[0]),-770,Blindness)
    }if LevelMain.stage == 3 and global.level!=3.06{
        summon_zombie(65,1,1)
    }if LevelMain.stage == 4 and global.level!=4.06{
        summon_spawner(9,1,2);
		spawner_release_timer = 60;
    }
}




advance_wave_timer = 330;
num=0
var totalWeight=0;
start=1
if wave<=totalWave {

    if (wave+1) mod waveInterval=0 and wave<=totalWave start=2
    if !instance_exists(FlagMeter){
        audio_play_sound(sndAwooga,10,0)
        audio_play_sound(sndSiren,10,0)
        instance_create_depth(level_left_border + 624,camera_get_view_y(view_camera[0])+560,-760,FlagMeter)
    }
    FlagMeter.wave=EnemyController.totalWave/EnemyController.waveInterval
    FlagMeter.totalWave=EnemyController.totalWave

    totalWeight=round(1+power(pro,wave-3))
    if wave<=3 and wave>0  totalWeight=1
    if LevelMain.minigame=4 or code_to_level(global.level) =11 
		totalWeight=round(1+power(pro,wave))*2
    if LevelMain.minigame=2 
		totalWeight=round(1+power(pro,wave))
	
    if wave=totalWave fnl=1
    
    if wave mod waveInterval=0 
		totalWeight=2*totalWeight
	if endless 
		totalWeight+=min(total_rounds*4,50)
}else totalWeight=0


if global.level=1.11 and wave=41 totalWeight=35
if global.level=2.11 and wave=41 totalWeight=35
if global.level=3.03 and wave=41 totalWeight=15
if global.level=3.05 and wave=41 totalWeight=15
if global.level=3.07 and wave=41
{
	totalWeight=21
	REGU = 0; LEAT = 0; IRON = 0; WERE = 1; REVE = 0; BERS = 0; DULL=0;
}
if global.level=3.09 and wave=41 
{
	totalWeight=10
	GHAS = 0;DULL = 0;CHAR = 0
}
if global.level=3.11 and wave=41 
{
	totalWeight=15
	CHAR = 0;
}

//FinalWave
if fnl and !LevelMain.endless{
    fnl=0
    instance_create_depth(Camera.x,Camera.y,-810,FinalWaveImage)
}


next_wave_timer = 870;
if start=2 
	next_wave_timer = 1650;

if global.level=1.11 and wave=40 
	next_wave_timer = 300;
if flg == 1 and LevelMain.minigame!=4{
     maxHP+=summon_zombie(4,0,1).maxHP
     flg = 0;
}

var minigame;
minigame=0
if global.level=2.01 and !global.MinigameFound and wave=6{
    minigame=1
}

if LevelMain.difficulty == game_difficulty.Easy{
	StarShardChance+=round(10/pro-wave/10)*2
	if LevelMain.minigame=2 RedStoneChance+=round(10/pro)*2
}else{
	StarShardChance+=round(10/pro-wave/10)
	if LevelMain.minigame=2 RedStoneChance+=round(10/pro)
}
do{
    var ZombieType,ZombieWeight,Z,zrow = 0;
	
	if (wave mod waveInterval == 0 and wave<=totalWave){
        for (i = 1; i <= EnemyTypeCount; i += 1){
            var type =0;
            type = EnemyController_enemy_get_type(i)
            if type {
                totalWeight -= EnemyController_enemy_get_weight(i)
                Z=summon_zombie(i,-zrow,1) 
				maxHP+=Z.maxHP
				if wave>3 zrow=Z.row
        
				if global.level=1.01 {
					if wave<=5 Z.NOMONEY=1
					if wave=6 Z.MUSTMONEY=1
				}
        
				if minigame {
					Z.PRSNTM=1
					minigame=0
				}
        
				if LevelMain.minigame=2 Enemy.speedBoost=wave/totalWave
        
				if global.StarShardFound {
					if irandom(99)<StarShardChance{
						Z.BEAN=1
						StarShardChance-=124
						StarShardChance=max(StarShardChance,-25)
					}if irandom(99)<RedStoneChance{
						Z.REDSTONE=1
						RedStoneChance-=100
						RedStoneChance=max(RedStoneChance,0)
					}
				}
				if (!endless)
					enemy_record(i);
            }
        }
    }
	
    ZombieType=irandom(EnemyTypeCount-1)+1
    if (REGU or LEAT or IRON) and wave <= 3 ZombieType=irandom(2)+1
    
    ZombieWeight=EnemyController_enemy_get_type(ZombieType) * EnemyController_enemy_get_weight(ZombieType)
    
    
    
    
    if ZombieWeight>0 and ZombieWeight<=totalWeight{
        totalWeight-=ZombieWeight
        Z=summon_zombie(ZombieType,-zrow,1) 
        maxHP+=Z.maxHP
        if wave>3 zrow=Z.row
        
        if global.level=1.01 {
            if wave<=5 Z.NOMONEY=1
            if wave=6 Z.MUSTMONEY=1
        }
        
        if minigame {
            Z.PRSNTM=1
            minigame=0
        }
        
        if LevelMain.minigame=2 Enemy.speedBoost=wave/totalWave
        
        if global.StarShardFound {
            if irandom(99)<StarShardChance{
                Z.BEAN=1
                StarShardChance-=124
                StarShardChance=max(StarShardChance,-25)
            }if irandom(99)<RedStoneChance{
                Z.REDSTONE=1
                RedStoneChance-=100
                RedStoneChance=max(RedStoneChance,0)
            }
        }
        if (!endless)
			enemy_record(ZombieType)
    }
	
}until round(totalWeight)<=0



if LevelMain.minigame=2 
{
	with Enemy BEAN=0
}


if wave<totalWave+1 wave+=1
}

