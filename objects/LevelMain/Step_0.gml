//part_particles_create(global.ps_above, 620, 300, global.partZombie, 1);


if (debug_mode == 1 and !pausing){
	if(keyboard_check_pressed(ord("Z"))){
		summon_coffin(9,2,10)
	}
	if(keyboard_check_pressed(ord("S"))){
		summon_spawner(9,2,2)
	}
	if(keyboard_check_pressed(ord("F"))){
		with EnemyController{
			next_wave_timer = 1;
			wave=totalWave
		}
	}
	if(keyboard_check_pressed(ord("K"))){
		with Enemy HP = 0
	}
	if(keyboard_check_pressed(ord("T"))){
		with TxtBox order= 17
	}
	if(keyboard_check_pressed(ord("M"))){
		with Energy energy_add(9990)
	}
	if(keyboard_check_pressed(ord("H"))){
		for(var i=1;i<=120;i++){
			card_reload_progress[i] = 9999
		}
		card_command_reload_progress = 9999;
	}
	if(keyboard_check_pressed(ord("U"))){
		with Boss HP-=maxHP/4
	}
	if(keyboard_check_pressed(ord("R"))){
		summon_zombie(65,1,1)
	}
	if(keyboard_check_pressed(ord("I"))){
		var card_order = real(get_string("改变第几个卡片：","")),ty = real(get_string("变为：",""));
		with Card {
			var odr = 0;
			with Card{
				if x < other.x odr+=1
			}
			if odr+1=card_order{
				type=ty;
				card_type_choose()
			}
		}
	}
	if(keyboard_check_pressed(vk_insert)){
		var ztype,zrow,znum;
		ztype=real(get_string("生成僵尸类型：","0"));
		zrow=real(get_string("生成列：","0"));
		znum=real(get_string("生成数量：","1"));
		var zbean=get_integer("带有星之碎片：",0);
		with (summon_zombie(ztype,zrow,znum))
		{
			BEAN = zbean;
		}
	}
	
	if(keyboard_check_pressed(vk_home)){
		global.TimeStopping = !global.TimeStopping
	}
	
	if keyboard_check_pressed(ord("Y")){
		with EnemyController{
			next_wave_timer = 1;
			wave=real(get_string("wave = ",""))
		}
    }
	
	if keyboard_check(ord("P")){
		with Boss 
			slowness_timer = 90
	}
}

var lvl = global.level;

if choosing {
	showLevelName=0
	with Blindness instance_destroy()
	
}
//卡牌冷却时间减少
if !pausing and !choosing and !death{
	for(var i=0;i<=120;i++){
		card_reload_progress[i] = alarm_go_value(card_reload_progress[i], -1);
		card_reload_progress[i] = min(card_reload_progress[i] , 2048);
	}
	card_command_reload_progress = alarm_go_value(card_command_reload_progress, -1);
	card_command_reload_progress = min(card_command_reload_progress , 2048);
}
//机械能
var energy_number = 0;
with (Redstone)
{
	if moving and image_alpha >= 1
	{
		energy_number += energy;
	}
}

with (Gunpowder)
{
	if moving and image_alpha >= 1
	{
		energy_number += energy;
	}
}

if (energy_number<=0) 
{
	energy = min(energy,9990)
}
display_energy = energy - energy_number;
display_energy = min(display_energy,9990)

endless = code_to_chapter(lvl) == 13





points_pitch_reset_timer = timer_go(points_pitch_reset_timer)
if (alarm_triggered(points_pitch_reset_timer)){
	points_pitch = 1
}

coin_pitch_reset_timer = timer_go(coin_pitch_reset_timer)
if (alarm_triggered(coin_pitch_reset_timer)){
	coin_pitch = 1
}


if puzzle == 1{
	if difficulty == game_difficulty.Easy dancing_target_score = 24000
    if difficulty == game_difficulty.Normal dancing_target_score = 25000
	if difficulty == game_difficulty.Hard dancing_target_score = 26000
}

if pausing {
    mm_pause(music)
    LoadMusic=music
    MusicPositon=mm_get_position(music)
	
	inputing_string += keyboard_string;
	keyboard_string = "";
	
	inputing_string = string_upper(inputing_string)
	
	if string_count("OVERWATCH",inputing_string)>=1{
		if (global.OverwatchSoundOpen == 0){
			audio_play_sound(sndWarihumQuwitak,1000,0)
		}else{
			audio_play_sound(sndYouLookTired,1000,0)
		}
		global.OverwatchSoundOpen = !global.OverwatchSoundOpen
		save_write_users(UsersSave.OverwatchSoundOpen,global.OverwatchSoundOpen)
		inputing_string = ""
	}
}else inputing_string = ""


if (stage == 1){
	if minigame=4 or lvl == 1.11{
		layer_background_visible(layer_background_get_id(layer_get_id("Background")),0)
		layer_background_visible(layer_background_get_id(layer_get_id("Cloudy")),1)
	}else{
		layer_background_visible(layer_background_get_id(layer_get_id("Background")),1)
		layer_background_visible(layer_background_get_id(layer_get_id("Cloudy")),0)
	}
}else if (stage == 2){
	if nightmare = 1{
		layer_background_visible(layer_background_get_id(layer_get_id("Background")),0)
		layer_background_visible(layer_background_get_id(layer_get_id("Nightmare")),1)
	}else{
		layer_background_visible(layer_background_get_id(layer_get_id("Background")),1)
		layer_background_visible(layer_background_get_id(layer_get_id("Nightmare")),0)
	}

}

//视野反转
if instance_exists(ReverseSatellite){
	view_reset_time = 0
	if camera_get_view_angle(view_camera[0])<180{
		view_reverse_time += 1
		view_reverse_time = min(30,view_reverse_time)
		camera_set_view_angle(view_camera[0],lerp(0, 180, ease_in_and_out(view_reverse_time / 30) ))
	}else{
		view_reverse_time = 0
	}
}else {
	view_reverse_time = 0
	if camera_get_view_angle(view_camera[0])!=0{
		if view_reset_time == 0{
			audio_play_sound(sndBoon,10,0)
		}
		view_reset_time += 1;
		view_reset_time = min(30,view_reset_time)
		camera_set_view_angle(view_camera[0],lerp(180, 0, ease_in_and_out(view_reset_time/30) ));
	}else{
		view_reset_time = 0
	}
}


if minigame = 4 {
    if dark_alpha<0.85
        dark_alpha+=0.02
    draw_darkness(dark_alpha)
}
if instance_exists(EnemyController) if lvl=1.11 and EnemyController.wave>16{
    if dark_alpha<0.85
        dark_alpha+=0.02
    draw_darkness(dark_alpha)
}

if code_to_chapter(lvl) == 1 {
	draw_light(level_left_border - 160,320,120,120,c_yellow,1)
}




if instance_exists(EnemyController) {
	//科学怪人出场
    if lvl=1.11{
	    if EnemyController.wave=40 {
	        //Zombie Appears
	        if musicVolumeModifier>0 musicVolumeSpeed=-1/100
	        if musicVolumeModifier=0 {
	            musicVolumeSpeed=0
	            music_stop(mscMinigame2)
	        }
	    }
	    if EnemyController.wave=41 {
	        //Boss Appears
	        musicVolumeSpeed=0
	        musicVolumeModifier=1
	    }
    
	    if EnemyController.wave=42 {
	        if musicVolumeModifier=0 music_play(mscMinigame2)
	        if musicVolumeModifier<1 musicVolumeSpeed=1/100
		}
    }
	//梦魇出场
    if lvl=2.11{
        if EnemyController.wave=40 {
            musicVolumeSpeed=0
            music_stop_all()
            snow_screen = 1;
            if !audio_is_playing(sndStare) audio_play_sound(sndStare,10,0)
        }
    }
	
	//凋灵出场
    if lvl=3.11{
	    if EnemyController.wave=40 {
			if (Shader.light_alpha > 0)
			{
				Shader.light_alpha -= 1/30
			}
			if musicVolumeModifier>0 musicVolumeSpeed=-1/100
	        if musicVolumeModifier=0 {
	            musicVolumeSpeed=0
	            music_stop(music)
	        }
	    }
	    if EnemyController.wave=41 {
	        //Boss Appears
	        musicVolumeSpeed=0
	        musicVolumeModifier=1
	    }
    }
	
	
}

//环境
if pausing = 0{

	//下雨
    rain_timer=timer_go(rain_timer)
    if alarm_triggered(rain_timer) {
        repeat 3{
            instance_create_depth(irandom(room_width+800),-100,0,Rain)
        }
        if minigame=4 or lvl=1.11 rain_timer=1
    }
	
	//风向
	
	wind_force += wind_force_change_speed
	wind_force = max(-5,wind_force)
	wind_force = min(5,wind_force)
	
	wind_force_change_timer = alarm_go(wind_force_change_timer)
	if alarm_triggered(wind_force_change_timer){
		wind_force_change_speed = random_range(-0.01,0.01)
		wind_force_change_timer = 300
	}
	
	if !death{
		with Bullet{
			xspeed+=other.wind_force*0.025
		}
		with Enemy{
			if mode==1 x+=other.wind_force*0.05
		}
	}
	with Rain{
		direction=270+radtodeg(arcsin(other.wind_force/32))
		image_angle=direction-180
	}
    
	//音乐
    dancing_music_timer = alarm_go(dancing_music_timer)
    if (alarm_triggered(dancing_music_timer)){
        if puzzle == 1 music_play(mscGardenoftheSun)
    }
	//闪电

    lightning=timer_go(lightning)
    if alarm_triggered(lightning) {
        with Ghost{
            image_alpha=1
            shadow_alpha=1
        }
        dark_alpha=0
        lightning=irandom_range(150,300)
        audio_play_sound(sndThunder,10,0)
    }
}
event_inherited()
if lvl=1 and choosing=1 music=mscMainMenu
if lvl=-1{
    with Card Sable=1
}


    

//MoneyFound
if global.MoneyFound=0 and instance_exists(ItemMoney){
    var suc;
    suc=0
    ItemMoney.destroy_timer=-1
    global.MoneyFound=1
    save_write_user(userPath, UserSave.MoneyFound,1)
    show_text_box(3,1,-1)
}




with Cart {
    if !(other.clear and global.MoneyFound=1 and still) 
        bonus_timer = z/6
}



//暂停
if choosing=0 and !death and !is_time_stopping() and !clear and !snow_screen and !Loading{
	//按ESC暂停
	if keyboard_check_pressed(vk_escape){
	
		if pausing=0{
			pause()
			pausing=2
			audio_play_sound(sndPause,10,0)
			instance_create_depth(Camera.x-160,Camera.y-160,-1000,MenuDialog)
		}else if pausing=1{
		    resume()
		}else if pausing=2{
			var allow;
			allow = true
			with MenuDialog if stop=1{
				allow = false
			}
			if allow{
				resume()
				with MenuDialog instance_destroy()
			}
		}
	}
	//按空格暂停
	if keyboard_check_pressed(vk_space){
		if pausing=0 {
			pause()
			pausing=1
			audio_play_sound(sndPause,10,0)
			instance_create_depth(Camera.x-160,Camera.y-160,-1000,PauseDialog)
		}else if pausing=1{
			resume()
		}else if pausing=2{
			var allow;
			allow = true
			with MenuDialog if stop=1{
				allow = false
			}
			if allow{
				resume()
				with MenuDialog instance_destroy()
			}
		}
	}


	
	//丟失焦点后暂停
	if !window_has_focus() {
		if pausing=0 {
			pause()
			pausing=1
			instance_create_depth(Camera.x-160,Camera.y-160,-1000,PauseDialog)
		}
	}

}


if death > 0 {
	
	if pausing resume()
    if died=0{
        if death = 1{
			if (stage < 4)
			{
				layer_sprite_alpha(house_door_sprite,0)
			}
			else if (stage == 4)
			{
				layer_sprite_index(house_door_sprite,1)
				layer_sprite_index(house_door_back_sprite,1)
			}
            camera_move(30,2)
            alarm[4]=150
        }
        if death = 2{
            audio_play_sound(sndScream,10,0)
            instance_create_depth(Camera.x,Camera.y,-850,LoseImage)
        }
        if death == 3{
            with instance_create_depth(Camera.x-128,Camera.y-64,-1010,Dialog){
                type=1
            }
            death_alpha = 0.5
        }
        audio_play_sound(sndLoseMusic,10,0)
        blind=-1
        died=1
        die()
    }
}
