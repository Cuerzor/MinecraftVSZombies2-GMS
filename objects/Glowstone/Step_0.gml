event_inherited()

if !cursed draw_light(x,y,120+(LevelMain.difficulty == game_difficulty.Easy)*80,120+(LevelMain.difficulty == game_difficulty.Easy)*80,c_yellow,1)

if stopped exit;

if bean=1{
	color_screen_set_color(1, c_white);
	color_screen_set_alpha(1, 1);
	color_screen_set_alpha_speed(1, -1/30);
	color_screen_set_time(1, false, 30);
    if instance_exists(Enemy){
        audio_play_sound(sndStun,10,0)
        with Enemy {
			if party!=other.party {
				stunned_timer = 150;
				invisible=0
			}
		}
        with PsychicSphere if party!=other.party instance_destroy()
    }
    bean=0
}

