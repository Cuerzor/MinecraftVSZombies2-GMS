event_inherited()

if (debug_mode)
{
	if (keyboard_check_pressed(vk_insert))
	{
		with (Hero)
		{
			if (side == other.own_side)
			{
				current_health = 0;
				chess_game_over_update();
			}
		}
	}
	if (keyboard_check_pressed(vk_delete))
	{
		with (Hero)
		{
			if (side != other.own_side)
			{
				current_health = 0;
				chess_game_over_update();
			}
		}
	}
	if (keyboard_check_pressed(ord("M")))
	{
		energy[ChessSide.Left] = 9990;
		energy[ChessSide.Right] = 9990;
	}
	if (keyboard_check_pressed(ord("H")))
	{
		for (var i = 0;i<10;i++)
		{
			for (var card_side = 0; card_side <= 1; card_side ++)
			{
				chess_card_load_progress[card_side,i] =9990;
			}
		}
	}
}

depth = -825;
arrow_line_offset += 3;
arrow_line_offset = arrow_line_offset mod 96;

slow_timer = timer_go_value(slow_timer,animation_speed)
if (alarm_triggered(slow_timer))
{
	animation_speed = 1;
}

#region 出场动画
if (timeline_running == true)
{
	if (timeline_position <= 20)
	{
		black_alpha += 0.025;
	}
	else if (timeline_position <= 40)
	{
		with (HeroImage)
		{
			image_alpha += 0.05;
			image_alpha = min(1,image_alpha);
		}
		hero_name_alpha += 0.05;
		hero_name_alpha = min(1,hero_name_alpha);
	}
	else if (timeline_position > 100 and timeline_position <= 110)
	{
		hero_name_alpha -= 0.1;
		with (HeroImage)
		{
			switch (type)
			{
				default:
					if (side == WeaponChess.own_side)
					{
						x -= 40
						x = max(x,40);
					}
					else
					{
						x += 40
						x = min(x,800-40);
					}
					
					scale_summon_modifier -= (other.timeline_position - 100) / 55;
					scale_summon_modifier = max(1,scale_summon_modifier);
					break;
			}
		}
	}
	else if (timeline_position == 120)
	{
		instance_create_depth(400,-80,-860,SpectreCompass)
	}
	if (timeline_position > 320)
	{
		black_alpha -= 0.025;
	}
}
#endregion


operable = !pausing and !game_over;

advice_timer = timer_go_value(advice_timer, animation_speed);

shake_time = timer_go_value(shake_time,animation_speed)

if (shake_time > 0)
{
	camera_set_view_pos(view_camera[0],lengthdir_x(shake_size,random(360))*shake_time/18,lengthdir_y(shake_size,random(360))*animation_speed*shake_time/18)
}
else
{
	camera_set_view_pos(view_camera[0],0,0)
	shake_size = 0;
}

#region 游戏结束
if (game_over)
{
	if (rewarded == false)
	{
		rewarded = true;
		if (victory == true)
		{
			if (global.level == 4.06 and get_next_level(4) <= 6)
			{
				ds_queue_enqueue(reward_queue,ChessRewardType.Necrotombstone)
				global.ClearedLevels ++;
				save_write_user(userPath, UserSave.ClearedLevels, global.ClearedLevels);
				global.Cards++;
				save_write_user(userPath, UserSave.Cards, global.Cards);
				global.Plot = 4.06;
			}
		}
	}
	if (!instance_exists(ChessAnimator))
		music_set_volume(-1,-0.1);
}

game_over_timer = timer_go_value(game_over_timer,animation_speed)

if (alarm_triggered(game_over_timer))
{
	show_game_over_screen = true;
	if (victory == true)
	{
		audio_play_sound(sndChessVictoryScreenStart,10,0)
	}
	else
	{
		audio_play_sound(sndChessDefeatScreenStart,10,0)
	}
}

if (show_game_over_screen == true)
{
	black_alpha += 0.1;
	black_alpha = min(0.5,black_alpha)
	game_over_screen_scale += 1/3;
	game_over_screen_scale = min(1,game_over_screen_scale)
}
else
{
	game_over_screen_scale -= 1/3;
	game_over_screen_scale = max(0,game_over_screen_scale)
}

if ((game_over_screen_scale >= 1 or showing_reward != ChessRewardType.None) and !Character.talking)
{
	if (mouse_check_button_pressed(mb_left))
	{
		show_game_over_screen = false;
		if (!victory)
		{
			with (instance_create_depth(400-128,300-64,-1010,Dialog)){
	            type=1
	        }
		}
		else
		{
			if (ds_queue_empty(reward_queue))
			{
				showing_reward = ChessRewardType.None;
				exiting = true;
			}
			else
			{
				showing_reward = ds_queue_dequeue(reward_queue);
				reward_scale = 0;
				audio_play_sound(sndChessReward,10,0)
			
				if (showing_reward == ChessRewardType.Necrotombstone)
				{
					character_init();
					Character.villager = 1;
					character_start(4,6,51);
				}
			}
		}
	}
}
if (showing_reward != ChessRewardType.None)
{
	reward_scale += 1/3;
	reward_scale = min(1,reward_scale)
}
else
{
	reward_scale -= 1/3;
	reward_scale = max(0,reward_scale)
}

if (exiting == true)
{
	black_alpha += 0.008;
	if (black_alpha >= 1)
	{
		room_goto(get_last_map());
	}
}

#endregion

for (var i = 0;i<=1;i++)
{
	if (previous_display_energy[i] != display_energy[i])
	{
		energy_scale_a[i] = 0;
	}
	if (energy_scale_a[i] < 3*pi)
	{
		energy_scale_a[i] += pi/7 * animation_speed;
	}
	previous_display_energy[i] = display_energy[i];
}

if (playing and !game_over)
{

	#region 显示说明
	showing_affix = false;
	showing_tooltip = false;
	var chess_card = instance_position(mouse_x,mouse_y,ChessCard),
		hero_power_image = instance_position(mouse_x,mouse_y,HeroPowerImage),
		familiar_image = instance_position(mouse_x,mouse_y,FamiliarImage);
	showing_obj = familiar_image;
	if (instance_exists(chess_card))
		showing_obj = chess_card;
	if (instance_exists(hero_power_image))
		showing_obj = hero_power_image
	if (instance_exists(chess_card) or instance_exists(familiar_image) or instance_exists(hero_power_image))
	{
	
		if (show_tooltip_time >= 50)
		{
			showing_affix = true;
			affix_alpha += 1/10;
			affix_alpha = min(1,affix_alpha)
		}
		else
		{
			show_tooltip_time++;
			affix_alpha = 0;
		}
		if (show_tooltip_time >= 30)
		{
			showing_tooltip = true;
			tooltip_scale += 1/5;
		}
	
	}
	else
	{
		show_tooltip_time = 0;
		tooltip_scale = 0;
	}
	tooltip_scale = min(1,tooltip_scale)
	#endregion


	#region AI
	if (!free_operation)
	{
		if (current_side != own_side)
		{
			chess_ai_execute()
			chess_switch_turn()
		}
	}
	#endregion
}