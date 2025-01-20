event_inherited()
image_xscale = xscale_sign * xscale_value;

if (cell_form)
{
	position_update(-32 * image_yscale);
	row = -1;
}
else
{
	position_update(-118 * image_yscale);
	row = -4;
}



#region 初始化肢体位置
var f= sign(image_xscale) * sign(image_yscale),
	imga = image_angle*f,
	
	ox = x,
	oy = y,
	xsc = image_xscale,
	ysc = image_yscale,
	clr = image_blend,
	alp = image_alpha;
	
var butt_a = imga + butt_angle * f,
	waist_a = butt_a + waist_angle * f,
	chest_a = waist_a + chest_angle * f,
	neck_a = chest_a + neck_angle * f,
	head_a = neck_a + head_angle * f,
	jaws_a = head_a + jaws_angle * f,
	ouarm_a = chest_a + outer_upper_arm_angle * f,
	olarm_a = ouarm_a + outer_lower_arm_angle * f,
	iuarm_a = chest_a + inner_upper_arm_angle * f,
	ilarm_a = iuarm_a + inner_lower_arm_angle * f;
	
var	butt_x = ox + rotary_x(134, 127, imga, xsc, ysc),
	waist_x = butt_x + rotary_x(-24, -59, butt_a, xsc, ysc),
	chest_x = waist_x + rotary_x(-24, -46, waist_a, xsc, ysc),
	neck_x = chest_x + rotary_x(-114, -60, chest_a, xsc, ysc),
	head_x = neck_x + rotary_x(-17, -34, neck_a, xsc, ysc),
	jaws_x = head_x + rotary_x(-22, 6, jaws_a, xsc, ysc),
	mouth_x = head_x + rotary_x(-42, -6, head_a, xsc, ysc),
	ouarm_x = chest_x + rotary_x(-81, -10, chest_a, xsc, ysc),
	olarm_x = ouarm_x + rotary_x(-17, 135, ouarm_a, xsc, ysc),
	ohand_x = olarm_x + rotary_x(-116, -3, olarm_a, xsc, ysc),
	iuarm_x = chest_x + rotary_x(-121, -44, chest_a, xsc, ysc),
	ilarm_x = iuarm_x + rotary_x(-14, 110, iuarm_a, xsc, ysc),
	ihand_x = ilarm_x + rotary_x(-94, -3, ilarm_a, xsc, ysc);
	
var	butt_y = oy + rotary_y(134, 127, imga, xsc, ysc),
	waist_y = butt_y + rotary_y(-24, -59, butt_a, xsc, ysc),
	chest_y = waist_y + rotary_y(-24, -46, waist_a, xsc, ysc),
	neck_y = chest_y + rotary_y(-114, -60, chest_a, xsc, ysc),
	head_y = neck_y + rotary_y(-17, -34, neck_a, xsc, ysc),
	mouth_y = head_y + rotary_y(-42, -6, head_a, xsc, ysc),
	jaws_y = head_y + rotary_y(-22, 6, jaws_a, xsc, ysc),
	ouarm_y = chest_y + rotary_y(-81, -10, chest_a, xsc, ysc),
	olarm_y = ouarm_y + rotary_y(-17, 135, ouarm_a, xsc, ysc),
	ohand_y = olarm_y + rotary_y(-116, -3, olarm_a, xsc, ysc),
	iuarm_y = chest_y + rotary_y(-121, -44, chest_a, xsc, ysc),
	ilarm_y = iuarm_y + rotary_y(-14, 110, iuarm_a, xsc, ysc),
	ihand_y = ilarm_y + rotary_y(-94, -3, ilarm_a, xsc, ysc);
#endregion


if pausing exit;

if (cell_form)
{
	mask_index = sprEmpty;

	organello_angle += 1;
	organello_angle = organello_angle mod 360;
	
	if (recombining)
	{
		recombine_timer = alarm_go(recombine_timer);
		if (alarm_triggered(recombine_timer))
		{
			switch (recombine_stage)
			{
				//尸块散开
				case 0:
					audio_play_sound(sndBoon, 10, false);
					for (var i = 0; i < 12; i ++)
					{
						with (carcasses[i])
						{
							event_user(0);
						}
					}
					recombine_timer = 30;
					recombine_stage = 1;
					break;
					
				//移动到另一边
				case 1:
					cell_moving = true;
					original_x = x;
					recombine_timer = 30;
					recombine_stage = 2;
					break;
					
				//尸块移动
				case 2:
					var list;
					
					for (var i = 0; i < 12; i ++)
					{
						do
						{
							list[i] = irandom(12 - 1);
							var pass = true;
							for (var j = 0; j < i; j ++)
							{
								if (list[j] == list[i])
								{
									pass = false;
									break;
								}
							}
						}
						until (pass)
					}
					
					for (var i = 0; i < 12; i ++)
					{
						with (carcasses[list[i]])
						{
							move_timer = 10 * i + 10;
						}
					}
					
					recombine_timer = 150;
					recombine_stage = 3;
					break;
					
				//尸块聚集
				case 3:
					audio_play_sound(sndBoon, 10, false);
					for (var i = 0; i < 12; i ++)
					{
						with (carcasses[i])
						{
							event_user(1);
						}
					}
					recombine_timer = 30;
					recombine_stage = 4;
					break;
					
				case 4:
					for (var i = 0; i < 12; i ++)
					{
						with (carcasses[i])
						{
							instance_destroy();
						}
					}
					recombining = false;
					recombine_timer = 0;
					recombine_stage = 0;
					cell_form = false;
					
					if (original_x > level_center_x)
					{
						xscale_sign = 1;
					}
					else
					{
						xscale_sign = -1;
					}
					giant_action_play(0);
					break;
			}
		}
		
		if (cell_moving)
		{
			var total_frame = 15;
			
			cell_moving_lerp ++;
			cell_moving_lerp = clamp(cell_moving_lerp, 0, total_frame);
			
			var target_x;
			
			if (original_x > level_center_x)
			{
				target_x = level_center_x - 280;
			}
			else
			{
				target_x = level_center_x + 280;
			}
			
			
			
			x = lerp(original_x, target_x, ease_in_and_out(cell_moving_lerp / total_frame))
			
			if (cell_moving_lerp >= total_frame)
			{
				cell_moving = false;
				original_x = x;
				cell_moving_lerp = 0;
			}
			
		}
	}
	
}
else
{
	mask_index = -1;
	cry_timer = timer_go(cry_timer)
	if (alarm_triggered(cry_timer))
	{
		if (!frozen and !dead
		and !audio_is_playing(sndMutant1)
		and !audio_is_playing(sndMutant2)
		and LevelMain.death == false)
		{
			audio_play_sound(choose(sndMutant1,sndMutant2),10,0)
		}
		cry_timer = 240;
	}

	height = max(0,height)

	if (!dead){
		//切换动作
		action_timer = alarm_go_value(action_timer, speedModifier);
		if (alarm_triggered(action_timer))
		{
			if (action_stage == 0)
			{
				action_stage = 1;
				giant_action_play(1);
			}
			else if (action_stage == 1)
			{
				action_stage = 2;
				giant_action_play(3);
			}
			else if (action_stage == 2)
			{
				action_stage = 0;
				giant_action_play(4);
			}
			action_timer = 150;
		}

		#region 秒杀碰到的器械
		with (Weapon)
		{
			if (abs(x - other.x) <= 160 and Theight+(bbox_bottom-bbox_top) >= other.Theight and Theight < other.Theight+(other.bbox_bottom-other.bbox_top))
			{
				behurt(maximum,1,0,1)
				audio_play_sound(sndSmash, 10, 0)
			}
		}
		#endregion
	}

	//死亡
	if(dead)
	{
		//产生粒子
		var peZombie;
		peZombie=part_emitter_create(global.ps_above)
		part_emitter_region(global.ps_above,peZombie,x-sprite_width/2,x+sprite_width/2,y-sprite_height/2,y+sprite_height/2,ps_shape_ellipse,ps_distr_linear)
		part_emitter_burst(global.ps_above,peZombie,global.partZombie,1 * global.ParticleModifier)
		part_emitter_destroy(global.ps_above,peZombie)

		//只执行一次
		if (died == false)
		{
			death_timer = 150;
			music_stop_all()
			audio_play_sound(sndTerrorDeath,10,0)
			died = true;
			level_clear = get_next_level(4) > 11
			if (global.level == 4.11)
			{
				if (level_clear)
				{
					item_create(x,z,max(1,height),ClearItem)
				}
				else
				{
					hide_gui()
		            global.Plot = 4.11
					LevelMain.clear = 1
					global.ClearedLevels = 45;
					save_write_user(userPath, UserSave.ClearedLevels,global.ClearedLevels)
		            EnemyController.open = 0
		            EnemyController.next_wave_timer = 30
				}
			}
		}
	
		//彻底死亡
		death_timer = timer_go(death_timer);
		if (alarm_triggered(death_timer))
		{

		}
	
		with (EnemyController)
		{
			wave = 42;
		}
		with (Enemy)
		{
			if (party == party)
			{
				HP = 0;
				deathReason = 1;
			}
		}
	}

	#region 动作

	var frame_speed = speedModifier;
	switch (action)
	{
		case 0: 
			giant_action_stand(frame_speed); 
			break;
		case 1: 
			giant_action_smash_outer(frame_speed); 
		
			if (is_skip_over(actionFrame, frame_speed, 37))
			{
				giant_smash(ohand_x, z + 40, xsc, 30, 320);
			}
			break;
		case 2: 
			giant_action_smash_inner(frame_speed); 
		
			if (is_skip_over(actionFrame, frame_speed, 37))
			{
				giant_smash(ihand_x, z - 22, xsc, 30, 320);
			}
			break;
		
		case 3: 
			giant_action_vomit(frame_speed); 
			
			if is_skip_over(actionFrame, frame_speed, 45) 
			{
				audio_play_sound(choose(sndVomit1, sndVomit2, sndVomit3), 10, false);
				var vomitus_z_offset = 30;
				repeat(10)
				{
					bullet_create(x - 74 * image_xscale, z - vomitus_z_offset, 216 - vomitus_z_offset, VomitusBall, 25, random_range(-10, -5) * image_xscale, random_range(3,5) * image_yscale, random_range(-3, 3), party );
				}
			}
			break;
			
		case 4: 
			giant_action_huddle(frame_speed); 
			break;
	}

	#endregion
}