/// @description Insert description here
// You can write your code in this editor

part_system = ps_create(part_system, depth-1)

if pausing exit;

#region 抉择

if (choosing_choice)
{
	choice_alpha += 1/20;
}
else
{
	choice_alpha -= 1/20;
}

choice_alpha = clamp(choice_alpha, 0, 1);

if (choice_alpha >= 0.5)
{
	choice_overlay = 0;
	for (var i = 0; i < choice_count; i ++)
	{
		var top_y = 75 + (i + 1) * 100;
		if (mouse_x > 200 and mouse_x < 600 and mouse_y > top_y and mouse_y < top_y + 52)
		{
			choice_overlay = i + 1;
			if (mouse_check_button_pressed(mb_left))
			{
				dialog_continue_timer = 30;
				choosing_choice = false;
				audio_play_sound(sndResearch, 10, 0);
				switch (current_choice)
				{
					#region 证明争执发生的证人
					case RumourChoiceType.WitnessOfConflict:
						switch (choice_overlay)
						{
							case 1:
								dialog_continue_order = 66;
								break;
							case 2:
								dialog_continue_order = 42;
								break;
							case 3:
								dialog_continue_order = 54;
								break;
						}
						break;
					#endregion
					
					#region 有破绽的话语
					case RumourChoiceType.LeakyWords:
						switch (choice_overlay)
						{
							case 1:
								dialog_continue_order = 190;
								
								if (global.ClearedCrushers < 2)
								{
									global.ClearedCrushers = 2;
									global.LevelLocked = 0;
									global.Plot = 4.12;
									save_write_user(userPath, UserSave.LevelLocked,global.LevelLocked)
									save_write_user(userPath, UserSave.ClearedCrushers,global.ClearedCrushers)
					
								}
								break;
							case 2:
								dialog_continue_order = 174;
								break;
							case 3:
								dialog_continue_order = 183;
								break;
						}
						break;
					#endregion
				}
			}
		}
	}
	
}

#endregion

dialog_timer = alarm_go(dialog_timer);
if (alarm_triggered(dialog_timer))
{
	event_user(0);
}

dialog_continue_timer = alarm_go(dialog_continue_timer);
if (alarm_triggered(dialog_continue_timer))
{
	event_user(1);
}

if (obtained_card >= 0)
{
	tips_alpha += 1/30;
}
else 
{
	tips_alpha -= 1/30;
}
tips_alpha = clamp(tips_alpha,0,1)

if (start == true and started == false)
{
	instance_create_depth(-128,300,-810,CrushStartImage)
	started = true;
	var card_num = 0;
	for (var i = 0;i < card_max_number;i++)
	{
		if (have_card[i] == true) 
		{
			with (instance_create_depth(-400,0,-821,RumourCard))
			{
				type = i;
				order = card_num;
				depth += card_num;
			}
			card_num++;
		}
	}
}

if (choosing_card_left >= 0 and choosing_card_right >= 0)
{
	
	if (running)
		dialog_timer = 30
	if (choosing_card_left == choosing_card_right)
	{
		show_error("两张牌相同！", 0);
	}
	var min_one, max_one;
	min_one = min(choosing_card_left, choosing_card_right);
	max_one = max(choosing_card_left, choosing_card_right);
	switch (global.CrusherLevel)
	{
		#region 第一章
		case 1:
			if (min_one == 0 and max_one == 1) dialog_type = 1;
		
			if (min_one == 0 and max_one == 2) dialog_type = 2;
			if (min_one == 1 and max_one == 2) dialog_type = 3;
		
			if (min_one == 0 and max_one == 3) dialog_type = 4;
			if (min_one == 1 and max_one == 3) dialog_type = 5;
			if (min_one == 2 and max_one == 3) dialog_type = 6;

			if (min_one == 0 and max_one == 4) dialog_type = 7;
			if (min_one == 1 and max_one == 4) dialog_type = 8;
			if (min_one == 2 and max_one == 4) dialog_type = 9;
			if (min_one == 3 and max_one == 4) dialog_type = 10;
		
			if (min_one == 0 and max_one == 5) 
			{
				if (running){
					final_link = true;
					dialog_timer = 150;
					if (global.ClearedCrushers < 1)
					{
						global.ClearedCrushers = 1;
						global.LevelLocked = 0;
						global.Plot = 3.12;
						save_write_user(userPath, UserSave.LevelLocked,global.LevelLocked)
						save_write_user(userPath, UserSave.ClearedCrushers,global.ClearedCrushers)
					
					}
				}
				dialog_type = 11;
			
			}
			if (min_one == 1 and max_one == 5) dialog_type = 12;
			if (min_one == 2 and max_one == 5) dialog_type = 13;
			if (min_one == 3 and max_one == 5) dialog_type = 14;
			if (min_one == 4 and max_one == 5) dialog_type = 15;
			break;
			#endregion 
		#region 第二章
		case 2:
			
			switch (game_stage)
			{
				#region 第一阶段
				case 0:
					if (min_one == RumourCardType.SeigaWithChisel and max_one == RumourCardType.SeigaWithoutChisel) 
						dialog_type = 1;
		
					if (min_one == RumourCardType.SeigaWithoutChisel and max_one == RumourCardType.Chisel) 
						dialog_type = 2;
					if (min_one == RumourCardType.SeigaWithChisel and max_one == RumourCardType.Chisel) 
						dialog_type = 3;
		
					if (min_one == RumourCardType.SeigaWithoutChisel and 
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 0)) 
						dialog_type = 4;
					if (min_one == RumourCardType.SeigaWithChisel and 
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 0))
						dialog_type = 5;
					if ((min_one == RumourCardType.Chisel and card_state[RumourCardType.Chisel] == 0) and
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 0))
						dialog_type = 6;
						
					if ((min_one == RumourCardType.Chisel and card_state[RumourCardType.Chisel] == 0)and 
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 1)) 
						dialog_type = 9;
					if (min_one == RumourCardType.SeigaWithChisel and 
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 1))
						dialog_type = 10;
					if (min_one == RumourCardType.SeigaWithoutChisel and
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 1))
						dialog_type = 11;
					break;
				#endregion
				
				#region 第二阶段
				case 1:
					if (min_one == RumourCardType.SeigaWithChisel and max_one == RumourCardType.SeigaWithoutChisel) 
						dialog_type = 12;
		
					if (min_one == RumourCardType.SeigaWithoutChisel and 
						(max_one == RumourCardType.Chisel and card_state[RumourCardType.Chisel] == 1)) 
						dialog_type = 13;
					if (min_one == RumourCardType.SeigaWithChisel and
						(max_one == RumourCardType.Chisel and card_state[RumourCardType.Chisel] == 1)) 
						dialog_type = 15;

					if ((min_one == RumourCardType.Chisel and card_state[RumourCardType.Chisel] == 1)and 
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 1)) 
						dialog_type = 17;
					if (min_one == RumourCardType.SeigaWithChisel and 
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 1))
						dialog_type = 16;
					if (min_one == RumourCardType.SeigaWithoutChisel and
						(max_one == RumourCardType.NewspaperOfTheif and card_state[RumourCardType.NewspaperOfTheif] == 1))
						dialog_type = 14;
						
					if (min_one == RumourCardType.SeigaWithChisel and 
						max_one == RumourCardType.BrokenBeads)
						dialog_type = 22;
					if (min_one == RumourCardType.NewspaperOfTheif and 
						max_one == RumourCardType.BrokenBeads) 
						dialog_type = 23;
					if (min_one == RumourCardType.Chisel and 
						max_one == RumourCardType.BrokenBeads) 
						dialog_type = 24;
					if (min_one == RumourCardType.SeigaWithoutChisel and
						max_one == RumourCardType.BrokenBeads)
						dialog_type = 25;
					break;
				#endregion
			}
			break;
		#endregion 
	}
	running = 0
}


//最终结合
if (final_link == true)
{
	var first_type, second_type;
	switch (global.CrusherLevel)
	{
		case 1:
			first_type = 0;
			second_type = 5;
			break;
	}
	
	if (card_action[first_type] == 1 and card_action[second_type] == 1 and action_frame[first_type] == 30 and action_frame[second_type] == 30)
	{
		music_set_volume(-1,-1/30);
		rumour_card_operate(first_type, 3);
		rumour_card_operate(second_type, 3);
	}
	if (musicVolumeModifier <= 0)
	{
		music_stop_all();
		music_set_volume(1,0);
	}
}

if (Character.talking) 
	running = false;
if (running == true and !researching)
	candle_length-=1/30;

if (display_candle_length > candle_length)
{
	if (display_candle_length -5 < candle_length)
	{
		display_candle_length = candle_length;
	}
	else
		display_candle_length -= 5;
}
else if (display_candle_length < candle_length)
{
	if (display_candle_length +5 < candle_length)
	{
		display_candle_length = candle_length;
	}
	else
		display_candle_length += 5;
}
candle_length = max(0,candle_length);
display_candle_length = max(0,display_candle_length);


if (!burning)
{
	smoke_yoffset -= 1;
	smoke_alpha -= 1/20;
	smoke_xscale += 1/60;
	smoke_yscale += 1/30;
}

if (candle_length <= 0)
{
	burning = 0
	if (running and game_over == false)
	{
		music_stop_all();
		game_over = true;
		running = false;
		instance_create_depth(400,-60,-810,CrushFailedImage)
		audio_play_sound(sndLoseMusic,10,0);
		switch (global.CrusherLevel)
		{
			case 1:
				dialog_type = 16;
				break;
			case 2:
				dialog_type = 26;
				break;
		}
		rumour_card_cancel();
	}
}

if (game_over == true)
{
	running = false;
	
}
with (Button4)
{
	stop = !other.running or other.researching;
}


if (obtained_card >= 0)
	last_obtained_card = obtained_card;


if mouse_check_button_pressed(mb_left) and point_distance(mouse_x,mouse_y,80,500-display_candle_length)<30 {
	fire_angle[0]=choose(90,-90)
}

var fire_a = 0;
for (var i=0;i<=12;i++){
	
	fire_angle[i]+=random_range(-1,1)
	fire_a += fire_angle[i]
	fire_xscale[i]+=random_range(-0.1,0.1)
	fire_yscale[i]+=random_range(-0.1,0.1)
	fire_angle[i] *= 3/4
	
	fire_angle[i] -= fire_a/10
	fire_xscale[i] = (fire_xscale[i]-1)/2+1
	fire_yscale[i] = (fire_yscale[i]-1)/2+1
	
}


card_float_a += 0.1;
card_float_a = card_float_a mod (2*pi);

var float;

card_have_number = 0;
for (var i=0;i<card_max_number;i++)
{
	if (have_card[i])
	{
		card_have_number++;
	}
}
var card_number = 0,
	total_card_number = 0;

for (var i=0;i<card_max_number;i++)
{
	if (card_action[i] == 1)
	{
		total_card_number ++;
	}
}

for (var i=0;i<card_max_number;i++)
{
	if have_card[i] == false continue;
	
	//显示
	if (card_action[i] == 1)
	{
		
		action_frame[i] += 1;
		action_frame[i] = min(action_frame[i],30);
		float = sin(card_float_a)*5 * (1-card_perspective[i]);
		
		var x_target;
		if (obtained_card == i)
			x_target = 400-72;
		else if (choosing_card_left == i)
			x_target = 400-72-180;
		else if (choosing_card_right == i)
			x_target = 400-72+180;
		else
		{
			var interval = 600 / total_card_number,
				leftmost_x  = - interval * (total_card_number-1)/2;
			x_target = leftmost_x + card_number * interval + 400 - 72;
		}
			
		card_x[i] = lerp(card_original_x[i],x_target, ease_in_and_out(action_frame[i] / 30));
		card_y[i] = lerp(card_original_y[i],300-108 + float, ease_in_and_out(action_frame[i] / 30));
		card_perspective[i] = lerp(card_original_perspective[i],0, ease_in_and_out(action_frame[i] / 30));
		card_xangle[i] = lerp(card_original_xangle[i],0, ease_in_and_out(action_frame[i] / 30));
	}
	//放下
	else if (card_action[i] == 2 and obtained_card < 0)
	{
	
		action_frame[i] += 1;
		action_frame[i] = min(action_frame[i],30);
		
		// 确定放置卡牌的Y值
		var yy,width;
		if (card_have_number <= 3)
			yy = 150
		else if (card_have_number <= 6){
			yy = 100 + card_number div 3 * 200
		}
		
		// 确定放置卡牌的X值
		width = (0.46/800 * yy + 1)*144/1.345
		float = sin(card_float_a)*5 * (1-card_perspective[i]);
		
		var x_target;
		if (card_number < 3)
			x_target = 400 - width / 2 + (card_number - 1) * (36 + width);
		else if (card_number < 6){
			x_target = 400 - width / 2 + (card_number - 4) * (42 + width);
		}
		
		
		card_x[i] = lerp(card_original_x[i],x_target, ease_in_and_out(action_frame[i] / 30));
		card_y[i] = lerp(card_original_y[i],yy + float, ease_in_and_out(action_frame[i] / 30));
		card_perspective[i] = lerp(card_original_perspective[i],1, ease_in_and_out(action_frame[i] / 30));
		card_xangle[i] = lerp(card_original_xangle[i],0, ease_in_and_out(action_frame[i] / 30));
	}
	//结合
	else if (card_action[i] == 3)
	{
	
		action_frame[i] += 1;
		if (action_frame[i] == 45)
		{
			shake = 15;
			shake_size = 15;
			audio_play_sound(sndMagicExplosion,10,0);
			for (var blow_card=0;blow_card<card_max_number;blow_card++)
			{
				if (have_card[blow_card] == false) continue;
				
				if (card_action[blow_card] != 3)
				{
					rumour_card_operate(blow_card,4)
					blow_direction[blow_card] = point_direction(400, 300, card_x[blow_card] + 72, card_y[blow_card] + 108);
				} 
			}
		}
		if (action_frame[i] >= 45)
		{
			fire_angle[0]+= 90;
			if (fire_angle[0] > 180){
				burning = 0;
				smoke_angle = 45;
			}
		}
		action_frame[i] = min(action_frame[i],45);
		
		float = sin(card_float_a)*5 * (1-card_perspective[i]);
		
		var x_target;
		x_target = 400 - 72
		
		
		card_x[i] = lerp(card_original_x[i],x_target, ease_in_and_out(action_frame[i] / 45));
		card_y[i] = lerp(card_original_y[i],300-108 + float, ease_in_and_out(action_frame[i] / 45));
		card_perspective[i] = lerp(card_original_perspective[i],0, ease_in_and_out(action_frame[i] / 45));
		card_xangle[i] = lerp(card_original_xangle[i],0, ease_in_and_out(action_frame[i] / 45));
	}
	//吹飞
	else if (card_action[i] == 4)
	{
	
		action_frame[i] += 1;
		action_frame[i] = min(action_frame[i],10);
		
		
		var width,height;

		width = (0.46/800 * card_y[i] + 1)
		float = sin(card_float_a)*5 * (1-card_perspective[i]);
		height = (31/89 * card_y[i] + 600)/618* (144/1.345) *54/31
		
		
		var x_target,y_target,xangle_target;
		x_target = card_x[i]+lengthdir_x(600, blow_direction[i]);
		y_target = card_y[i]+lengthdir_y(600, blow_direction[i]);
		xangle_target = card_original_xangle[i]+lengthdir_y(1080, blow_direction[i]);
		
		card_x[i] = lerp(card_original_x[i],x_target, linear(action_frame[i] / 10));
		card_y[i] = lerp(card_original_y[i],y_target + float, linear(action_frame[i] / 10));
		card_perspective[i] = lerp(card_original_perspective[i],1, linear(action_frame[i] / 10));
		card_xangle[i] = lerp(card_original_xangle[i],xangle_target, linear(action_frame[i] / 10));
	}
	//更新
	else if (card_action[i] == 5)
	{
		
		action_frame[i] += 1;
		action_frame[i] = min(action_frame[i],50);
		float = sin(card_float_a)*5 * (1-card_perspective[i]);
		
		var x_target;
			x_target = 400-72;
		
		var frame = min(action_frame[i], 30);
		card_x[i] = lerp(card_original_x[i],x_target, ease_in_and_out(frame / 30));
		card_y[i] = lerp(card_original_y[i],300-108 + float, ease_in_and_out(frame / 30));
		card_perspective[i] = lerp(card_original_perspective[i],0, ease_in_and_out(frame / 30));
		card_xangle[i] = lerp(card_original_xangle[i],0, ease_in_and_out(frame / 30));
		if (action_frame[i] > 30)
		{
			if (action_frame[i] == 40)
			{
				card_state[i] = card_update_to;
			}
			card_white_alpha[i] = sin((action_frame[i] - 30) * pi / 20);
		}
	}
	
	
	card_number++;
	
	for (var grid_y = 0; grid_y < ds_grid_height(card_depth_grid); grid_y++)
	{
		if ds_grid_get(card_depth_grid, 0 ,grid_y) == i
		{
			ds_grid_set(card_depth_grid, 1, grid_y, card_perspective[i]*100-i);
		}
	}
}
ds_grid_sort(card_depth_grid , 1, false);

if (exiting)
{
	
	if (ColorScreen.alpha[0] >= 1)
	{
		switch (global.CrusherLevel)
		{
			case 1:
				room_goto(roomTeruharijouMap);
				break;
			case 2:
				room_goto(roomMausoleumMap);
				break;
		}
		global.MapTransition = 1;
	}
}

if (shake> 0){
    camera_set_view_pos(view_camera[0],random_range(-shake_size/2, shake_size/2),random_range(-shake_size/2, shake_size/2));
    shake -= 1
}
else
{
    camera_set_view_pos(view_camera[0],0,0)
}