event_inherited()
position_update(0)


if pausing exit;

//创建粒子
if (!broken){
	partSystem = ps_create(partSystem, depth-1)
	var peSmoke = part_emitter_create(partSystem)
	part_emitter_region(partSystem,peSmoke,x - sprite_width/2, x + sprite_width/2, y - sprite_height, y, ps_shape_ellipse, ps_distr_gaussian)
	part_type_color1(global.partSmoke, c_black);
	part_emitter_burst(partSystem, peSmoke, global.partSmoke, 1)
	part_type_color1(global.partSmoke, c_white);
	part_emitter_destroy(partSystem, peSmoke)
}

var imga,Rheada,Lheada,Mheada,xsc,ysc,f;
xsc=image_xscale
ysc=image_yscale
f= (sign(xsc)== sign(ysc))*2-1
imga=image_angle*f

var Lhead_x,Rhead_x,Mhead_x,
    Lhead_y,Rhead_y,Mhead_y;

	Rhead_x=x+rotary_x(-47,-110,imga,xsc,ysc)
	Rhead_y=y+rotary_y(-47,-110,imga,xsc,ysc)
	Mhead_x=x+rotary_x(3,-93,imga,xsc,ysc)
	Mhead_y=y+rotary_y(3,-93,imga,xsc,ysc)
	Lhead_x=x+rotary_x(47,-58,imga,xsc,ysc)
	Lhead_y=y+rotary_y(47,-58,imga,xsc,ysc)

NoGravity = true;

cry_timer = timer_go(cry_timer)
if (alarm_triggered(cry_timer))
{
	if !frozen and !dead
	and !audio_is_playing(sndWither1) 
	and !audio_is_playing(sndWither2) 
	and !audio_is_playing(sndWither3) 
	and !audio_is_playing(sndWither4) 
	and LevelMain.death!=1
	{
		audio_play_sound(choose(sndWither1,sndWither2,sndWither3,sndWither4),10,0)
	}

	cry_timer = 100;
}

height -= 1
height = max(0,height)
mode=1


debut_timer = alarm_go(debut_timer);
if alarm_triggered(debut_timer)
{
	debuted = 1;
	audio_play_sound(choose(sndExplosion1, sndExplosion2, sndExplosion3, sndExplosion4), 10, 0);
	audio_play_sound(sndWitherSpawn, 10, 0);
	Camera.shake = 30;
	EnemyController.wave = 41;
	music_play(mscTeruharijouBoss)
}


if (!dead and debuted){
	//切换动作
	action_timer = alarm_go_value(action_timer, speedModifier);
	if (alarm_triggered(action_timer))
	{
		if (action == 0)
		{
			
			var charge_valid = 0;
			with (Weapon)
			{
				if (party != other.party and HP > 0)
				{
					charge_valid = 1;
					break;
				}
			}
			if (charge_valid == 1)
			{
				action = 1;
				with (Weapon)
				{
					if (party != other.party and HP > 0)
						other.charging_row = row;
				}
				charging_charge = 0;
				charging_darkness = 0;
				charge_move_progress = 0;
				charge_move_orginal_x = x;
				charge_move_orginal_z = z;
				charging_speed = 0;
				in_charge = 0;
				main_head_sprite = sprWitherHead;
				main_head_index = 0;
			}
			else{
				action = 0;
				action_timer = 300;
			}
		}
		else 
		{
			action = 0;
			action_timer = 300;
		}
	}
	
	//秒杀碰到的器械
	with (Weapon)
	{
		if (row == other.row and abs(x - other.x) < 80 and Theight+(bbox_bottom-bbox_top) >= other.Theight and Theight < other.Theight+(other.bbox_bottom-other.bbox_top))
		{
			if (!invincible)
			{
				behurt(maximum,1,0,1)
				audio_play_sound(sndSmash, 10, 0)
			}
			//冲锋过程中遇到无敌器械则停下
			else if (other.in_charge)
			{
				with (other)
				{
					action_timer = 30;
					shake_time = 30;
					in_charge = 0;
					charging_speed = 0;
					audio_play_sound(choose(sndWitherHurt1,sndWitherHurt2,sndWitherHurt3,sndWitherHurt4),10,0)
					//产生粒子
					repeat(30)
					{
						var part_distance, part_x, part_y ,part_dir = random(360);
						part_type_color1(global.partDot, c_black);
						part_type_speed(global.partDot, 3, 18, 0, 0);
						part_type_life(global.partDot, 10, 10);
						part_type_direction(global.partDot, part_dir, part_dir, 0, 0);
						part_type_size(global.partDot, 3, 3, -3/10, 0);
						part_type_alpha2(global.partDot, 1, 0);
			
						part_particles_create(partSystem, x, y - sprite_height/2, global.partDot, 1)
			
						part_type_alpha1(global.partDot, 1);
						part_type_size(global.partDot, 1, 1, 0, 0);
						part_type_life(global.partDot, 30, 30);
						part_type_direction(global.partDot, 0, 0, 0, 0);
						part_type_speed(global.partDot, 0, 0, 0, 0);
						part_type_color1(global.partDot, c_white);
					}
				}
			}
		}
	}
	
	
	
	//回血
	if (LevelMain.difficulty != game_difficulty.Easy)
	{
		HP += 1/3;
	}
	HP = min(HP ,maxHP)
	
	//凋灵光环
	if (LevelMain.difficulty == game_difficulty.Hard)
	{
		with (Object)
		{
			if (isblown(other.x,other.y-other.sprite_height/2,other.z,other.party,200))
			{
				if (!invincible)
				{
					behurt(1,1,0,1)
				}
			}
		}
		halo_angle[0] += 3;
		halo_angle[1] += 1;
		halo_angle[2] += -3;
		halo_radius -= 1;
		if (halo_radius <= 150)
		{
			halo_radius += 50;
		}
	}
	
	//累积伤害发射凋零头颅
	hurt_accumulation -= 1;
	if (hurt_accumulation > 100)
	{
		hurt_accumulation -= 100;
		for (var head = 1; head < 3;head++)
		{
			var head_x = Lhead_x,head_y = Lhead_y;
				if (head == 2)
				{
					head_x = Rhead_x;
					head_y = Rhead_y;
				}
			fire_wither_skull(head_x, head_y, 1, 300, 3, party, z, ground - head_y, random_range(level_left_border + level_border_width,level_right_border), random_range(160,560), 32, random(360));
		}
	}
	
	//飞行轰炸
	if (action == 0)
	{
		//闭嘴
		if (main_head_sprite == sprWitherHeadOpen)
		{
			if (round(main_head_index) > 0)
			{
				main_head_index -= 0.5;
			}
			else
			{
				main_head_sprite = sprWitherHead;
			}
		}
	
		if (armored == 0){
			if (height < 80)
			{
				height += 7;
			}
		}
		mode=2
		
		
		for(var head = 0;head<3;head++)
		{
			//锁定目标
			if (!instance_exists(target_enemy[head]))
			{
				//搜寻物体，看是否有合格的敌人
				var obj_valid = 0;
				with (Object)
				{
					if (party != other.party and HP > 0)
					{
						obj_valid = 1;
						break;
					}
				}
				//若拥有合格的敌人，则随机选取一个
				if (obj_valid)
				{
					do
					{
						target_enemy[head] = instance_find(Object, irandom(instance_number(Object)- 1) )
						
					}until (party != target_enemy[head].party and target_enemy[head].HP > 0)
				}
			}
			else
			{
				//判断目标是否合格，否则取消锁定
				if !((party != target_enemy[head].party and target_enemy[head].HP > 0))
				{
					target_enemy[head] = noone;
				}
			}
			//当拥有护甲时回到原位
			if (armored == 1)
			{
				if (point_distance(x, z, level_left_border + level_border_width + 580, 392) > 15)
				{
					x += lengthdir_x(10, point_direction(x, z, level_left_border + level_border_width + 580, 392))
					z += lengthdir_y(10, point_direction(x, z, level_left_border + level_border_width + 580, 392))
				}
			}
			
			//锁定完毕，开始执行
			if (instance_exists(target_enemy[head])){
			
				//主头负责移动
				if (head == 0)
				{
					if (armored == 0){
						if (point_distance(x, z, level_left_border + level_border_width + 580, target_enemy[head].z) > 10)
						{
							x += lengthdir_x(10, point_direction(x, z, level_left_border + level_border_width + 580, target_enemy[head].z))
							//x += lengthdir_x(10, point_direction(x, z, target_enemy[head].x, target_enemy[head].z))
							z += lengthdir_y(10, point_direction(x, z, level_left_border + level_border_width + 580, target_enemy[head].z))
						}
					}
				}
				
				//发射凋灵之首
				skull_charge[head] += 1;
				var max_charge = 120;
				if (head == 0) max_charge = 180;
			
				skull_charge[head] = min(skull_charge[head], max_charge)
				if (skull_charge[head] >= max_charge)
				{
					var head_x = Mhead_x,head_y = Mhead_y;
						if (head == 1)
						{
							head_x = Lhead_x;
							head_y = Lhead_y
						}
						else if (head == 2)
						{
							head_x = Rhead_x;
							head_y = Rhead_y
						}
					fire_wither_skull(head_x, head_y, 0, 75, 9, party, z, ground - head_y, target_enemy[head].x, target_enemy[head].z, (target_enemy[head].bbox_bottom - target_enemy[head].bbox_top), head_direction[head]);
					skull_charge[head] = 0;
				}
				
				//转头
				var head_dir;
				switch (head)
				{
					case 0:
						head_dir = point_direction(Mhead_x,z,target_enemy[head].x ,target_enemy[head].z);
						break;
					case 1:
						head_dir = point_direction(Lhead_x,z,target_enemy[head].x ,target_enemy[head].z);
						break;
					case 2:
						head_dir = point_direction(Rhead_x,z,target_enemy[head].x ,target_enemy[head].z);
						break;
				}
				
				var angle_size = head_dir - head_direction[head];
		        if (abs(angle_size) < 180 xor sign(angle_size) == 1)
				{
					if (abs(angle_size) < 10)
					{
						head_direction[head] = head_dir
					}
					else
					{
						head_direction[head] -= 10
					}
				}
				else 
				{
					if (abs(angle_size) < 10)
					{
						head_direction[head] = head_dir
					}
					else
					{
						head_direction[head] += 10
					}
				}
				
			}else
			{

			
				//头角度还原
				var angle_size = 225 - head_direction[head];
		        if (abs(angle_size) < 180 xor sign(angle_size) == 1)
				{
					if (abs(angle_size) < 10)
					{
						head_direction[head] = 225
					}
					else
					{
						head_direction[head] -= 10
					}
				}
				else
				{
					if (abs(angle_size) < 10)
					{
						head_direction[head] = 225;
					}
					else
					{
						head_direction[head] += 10
					}
				}
			}
		}
	}
	//冲锋
	else if (action == 1)
	{
		//拉低高度
		height -= 2;
		
		//头角度还原
		for(var head = 0;head<3;head++)
		{
			target_enemy[head] = -4;
			var angle_size = 225 - head_direction[head];
			if (abs(angle_size) < 180 xor sign(angle_size) == 1)
			{
				if (abs(angle_size) < 10)
				{
					head_direction[head] = 225
				}
				else
				{
					head_direction[head] -= 10
				}
			}
			else
			{
				if (abs(angle_size) < 10)
				{
					head_direction[head] = 225;
				}
				else
				{
					head_direction[head] += 10
				}
			}
		}
		//移动
		if (charge_move_progress < 30)
		{
			
			charge_move_progress += 1;
			if (charge_move_progress == 30)
			{
				charging_darkness = 1;
			}
			x = lerp(charge_move_orginal_x, level_left_border + level_border_width + 720, ease_in_and_out(charge_move_progress / 30))
			z = lerp(charge_move_orginal_z, 160 - 8 + charging_row * 80, ease_in_and_out(charge_move_progress / 30))
		}
		//聚能
		if (charging_darkness)
		{
			//张嘴
			main_head_sprite = sprWitherHeadOpen;
			if ((main_head_index) < 2)
			{
				main_head_index += 0.5;
			}
		
			charging_charge += 1;
			
			//产生粒子
			repeat(5)
			{
				var part_distance, part_x, part_y ,part_dir = random(360);
				part_distance = random_range(30,180)
				part_x = x + lengthdir_x(part_distance, part_dir)
				part_y = y - sprite_height/2 + lengthdir_y(part_distance, part_dir)
				part_type_color1(global.partDot, c_black);
				part_type_speed(global.partDot, part_distance/10, part_distance/10, 0, 0);
				part_type_life(global.partDot, 10, 10);
				part_type_direction(global.partDot, 180+part_dir, 180+part_dir, 0, 0);
				part_type_size(global.partDot, 3, 3, -3/10, 0);
				part_type_alpha2(global.partDot, 0, 1);
			
				part_particles_create(partSystem, part_x, part_y, global.partDot, 1)
			
				part_type_alpha1(global.partDot, 1);
				part_type_size(global.partDot, 1, 1, 0, 0);
				part_type_life(global.partDot, 30, 30);
				part_type_direction(global.partDot, 0, 0, 0, 0);
				part_type_speed(global.partDot, 0, 0, 0, 0);
				part_type_color1(global.partDot, c_white);
			}
			//取消蓄能
			if (hurted >= 0)
			{
				audio_play_sound(choose(sndWitherHurt1,sndWitherHurt2,sndWitherHurt3,sndWitherHurt4),10,0)
				charging_darkness = 0;
				action_timer = 30;
				shake_time = 30
				//产生粒子
				repeat(30)
				{
					var part_distance, part_x, part_y ,part_dir = random(360);
					part_type_color1(global.partDot, c_black);
					part_type_speed(global.partDot, 3, 18, 0, 0);
					part_type_life(global.partDot, 10, 10);
					part_type_direction(global.partDot, part_dir, part_dir, 0, 0);
					part_type_size(global.partDot, 3, 3, -3/10, 0);
					part_type_alpha2(global.partDot, 1, 0);
			
					part_particles_create(partSystem, x, y - sprite_height/2, global.partDot, 1)
			
					part_type_alpha1(global.partDot, 1);
					part_type_size(global.partDot, 1, 1, 0, 0);
					part_type_life(global.partDot, 30, 30);
					part_type_direction(global.partDot, 0, 0, 0, 0);
					part_type_speed(global.partDot, 0, 0, 0, 0);
					part_type_color1(global.partDot, c_white);
				}
			}
			
			if (charging_charge > 90)
			{
				charging_darkness = 0;
				charging_speed = 0;
				in_charge = true;
			}
		}
		//冲锋
		if (in_charge)
		{
			charging_speed += 1;
			x -= charging_speed;
			if (x < level_left_border + level_border_width + 40)
			{
				x = level_left_border + level_border_width + 40
				charging_speed = 0;
				in_charge = 0;
				action_timer = 30;
			}
		}
		
		
		
		
		
	}
}
//死亡
else if	(dead)
{
	//产生粒子
	if (broken == 0)
	{
		var peStone;
		peStone=part_emitter_create(partSystem)
		part_emitter_region(partSystem,peStone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
		part_type_color1(global.partCrack,c_black)
		part_emitter_burst(partSystem,peStone,global.partCrack,3)
		part_type_color1(global.partCrack,c_white)
		part_emitter_destroy(partSystem,peStone)
	}

	//只执行一次
	if (died == false)
	{
		death_timer = 150;
		music_stop_all()
		main_head_sprite = sprWitherHeadShake;
		audio_play_sound(sndWitherDeath,10,0)
		died = true
		level_clear = get_next_level(3) > 11
		if (global.level == 3.11)
		{
			if (get_next_level(3) > 11)
			{
				item_create(x,z,max(1,height),ClearItem)
			}
			else
			{
				hide_gui()
	            global.Plot = 3.11
				LevelMain.clear = 1
				global.ClearedLevels = 34;
				save_write_user(userPath, UserSave.ClearedLevels,global.ClearedLevels)
	            EnemyController.open = 0
	            EnemyController.next_wave_timer = 30
			}
		}
		
		
		
	}
	shake_time = 1;
	
	death_timer = timer_go(death_timer);
	if (alarm_triggered(death_timer))
	{
		
		if (!level_clear and global.level == 3.11)
		{
			color_screen_set_color(1, c_white);
			color_screen_set_alpha(1, 0);
			color_screen_set_alpha_speed(1, 1/15);
			color_screen_set_time(1, true, 30);
		}
		else
		{
			audio_play_sound(sndWitherDeath,10,0)
			color_screen_set_color(1, c_white);
			color_screen_set_alpha(1, 1);
			color_screen_set_alpha_speed(1, 0);
			color_screen_set_time(1, false, 1);
			instance_destroy();
			var peFragment;
	        peFragment=part_emitter_create(partSystem)
	        part_emitter_region(partSystem,peFragment,x-64,x+64,y-sprite_height-73,y,ps_shape_ellipse,ps_distr_linear)
	        part_emitter_burst(partSystem,peFragment,global.partWitherFragment,20)
	        part_emitter_destroy(partSystem,peFragment)
		}
	}
	
	if (!level_clear and global.level == 3.11 and death_timer <= 0)
	{
		if (ColorScreen.alpha[1] >= 1 and broken == 0)
		{
			broken = 1;
			audio_play_sound(sndWitherDeath,10,0)
			with Character{
				character_init();
				sekibanki = 6;
			}
			character_start(3,11,51)
		}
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
	
	main_head_index += 0.5;
	if (round(main_head_index) >= 2)
	{
		main_head_index -= 2
	}
}

for(var i = 0; i < 3; i++)
{
	head_direction[i] = head_direction[i] mod 360;
	if (head_direction[i] < 0)
		head_direction[i] += 360;
}

//震动
if (shake_time > 0)
{
	shake_time --;
	shake_x = random_range(-3,3);
	shake_y = random_range(-3,3);
}
else
{
	shake_x = 0;
	shake_y = 0;
}


//if (halo_radius <= 150)
//{
	//halo_radius = 200
//}


armored = (HP <= maxHP/2 and !dead)

if (armored)
{
	armor_xspeed_a += 0.01
	armor_yspeed_a += 0.02
	armor_xspeed_a = armor_xspeed_a mod (2*pi);
	armor_yspeed_a = armor_yspeed_a mod (2*pi);
	armor_left -= sin(armor_xspeed_a)*3
	armor_top -= sin(armor_yspeed_a)*3
	armor_left = armor_left mod 128;
	armor_top = armor_top mod 60;
}


shadow_x = x+lengthdir_y(-15,image_angle)
shadow_y=ground
shadow_xscale=max((400-height)/200,0)*(abs(lengthdir_x(sprite_height,image_angle+90))/sprite_height+1)
shadow_yscale=max((400-height)/200,0)

position_update(0)