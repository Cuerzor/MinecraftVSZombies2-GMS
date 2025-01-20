if (animation != ChessAnimation.None)
{
	if (playing)
	{
		var spd = WeaponChess.animation_speed,
		frm = frame,
		sub = subject,
		obj = object,
		val0 = value0,
		val1 = value1,
		allowed = true;
		with (ChessAnimator)
		{
			if (id != other.id and inserted_animator == other.id and is_skip_over(frm,spd,insert_time)
				and !playing)
			{
				playing = true;
				if (insert_stop_animation)
				{
					other.playing = false;
					allowed = false;
				}
				break;
			}
		}
		
		if (allowed)
		{
			switch (animation)
			{
				case ChessAnimation.PlayingFamiliarCard:
					#region 打出随从牌
					var total_frames = 45;
					sub.depth = depth;
					
					if (is_skip_over(frm,spd,0))
					{
						with (sub)
						{
							if (val0)
							{
								if (origin_x < camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])/2)
								{
									WeaponChess.placing_tip_x = camera_get_view_x(view_camera[0]) + camera_get_view_width(view_camera[0])-64 - 256;
									
								}
								else
								{
									WeaponChess.placing_tip_x = camera_get_view_x(view_camera[0]) + 64;
								}
								WeaponChess.placing_tip_y = 144;
								WeaponChess.placing_tip_type = type;
								WeaponChess.placing_tip_cost = val1;
								WeaponChess.placing_tip_attack = attack;
								WeaponChess.placing_tip_attack_mode = attack_mode;
								WeaponChess.placing_tip_health = current_health;
							}
						}
					}
					if (frm <= 30)
					{
						with (sub)
						{
							x += (origin_x - x) /5* spd;
							z += (origin_z - z) /5* spd;
							scale_summon_modifier = min(1.2, 48/80 + frm /5)
						}
					}
					if (frm > 30 and frm<=35)
					{
						with (sub)
						{
							scale_summon_modifier -= (frm - 30)/75
							scale_summon_modifier = max(1, scale_summon_modifier)
						}
					}
					if (is_skip_over(frm,spd,35))
					{
						
						audio_play_sound(sndChessFamiliarDrop,10,0)
						repeat(30 * global.ParticleModifier)
						{
							var dir = random(360);
							chess_particle_create(sub.x+lengthdir_x(32,dir),sub.y+lengthdir_y(32,dir), depth, ChessParticleType.Dust,lengthdir_x(2,dir),lengthdir_y(2,dir),0.5,0.5)
						}
						sub.debuted = 1
					}
					if (frm > total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
						with (ChessActionRunner)
						{
							if (owner == other.id and event = ChessEvent.Ongoing)
							{
								event_user(1);
							}
						}
						with (WeaponChess)
						{
							placing_tip_x = 0;
							placing_tip_y = 0;
							placing_tip_type = ChessType.None;
							placing_tip_cost = 0;
							placing_tip_attack = 0;
							placing_tip_attack_mode = ChessAttackMode.None;
							placing_tip_health = 0;
						}
					}
					break;
					#endregion 
				case ChessAnimation.ShowCardPreview:
					#region 显示卡牌预览
					var total_frames = 45;
					
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndChessPlayCard,10,0)
						with (instance_create_depth(400-144,0,-900,ChessCardPreview))
						{
							cost = val0;
							type = val1;
							if (instance_exists(obj))
							{
								if (obj.x < 400)
								{
									direct = 1;
								}
							}
						}
					}
					if (frm > total_frames)
					{
						with (ChessCardPreview)
						{
							instance_destroy()
						}
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.ShowHeroPowerPreview:
					#region 显示英雄技能预览
					var total_frames = 45;
					
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndChessPlayCard,10,0)
						with (instance_create_depth(400-144,0,-900,ChessCardPreview))
						{
							is_hero_power = true;
							cost = val0;
							type = val1;
							if (instance_exists(obj))
							{
								if (obj.x < 400)
								{
									direct = 1;
								}
							}
							else if (instance_exists(sub))
							{
								if (sub.x > 400)
								{
									direct = 1;
								}
							}
						}
					}
					if (frm > total_frames)
					{
						with (ChessCardPreview)
						{
							instance_destroy()
						}
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.AttackRanger:
					#region 远程攻击
					if (frm < 20)
					{
						sub.in_attacking = true;
					}
					if (is_skip_over(frm,spd,20))
					{
						audio_play_sound(sndChessFamiliarAttackLaunch,10,0);
						var bullet_spr = sprArrow;
						switch (sub.type)
						{
							case ChessType.SmallDispenser:
								bullet_spr = sprSnowBall;
								break;
							case ChessType.SoulForge:
								bullet_spr = sprFireBall;
								break;
						}
						with (instance_create_depth(sub.x,sub.y,-200,ChessAnimationBullet))
						{
							target_x = obj.x;
							target_y = obj.y;
							time = 5;
							sprite_index = bullet_spr;
						}
					}
			
					if (frm >20 and frm <=25)
					{
						sub.x = sub.origin_x + lengthdir_x((frm - 20)*15, point_direction(obj.x,obj.z,sub.x,sub.z))
						sub.z = sub.origin_z + lengthdir_y((frm - 20)*15, point_direction(obj.x,obj.z,sub.x,sub.z))
					}
			
					if (is_skip_over(frm,spd,25))
					{
						if (val0 < 6)
						{
							audio_play_sound(sndChessFamiliarAttack,10,0);
						}
						else if (val0 > 7)
						{
							audio_play_sound(sndChessFamiliarAttackLarge,10,0);
						}
						else
						{
							audio_play_sound(sndChessFamiliarAttackMiddle,10,0);
						}
						repeat(30 * global.ParticleModifier)
						{
							var dir = point_direction(sub.x,sub.z,obj.x,obj.z) + random_range(-30,30),
								len = random(3) * max(1, min(10, max(0, val0-2) * 10/6));
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Crack,lengthdir_x(len,dir),lengthdir_y(len,dir),3,3)
							dir = point_direction(sub.x,sub.z,obj.x,obj.z) + random_range(-30,30);
							len = random(3) * max(1, min(10, max(0, val0-2) * 10/6));
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Dust,lengthdir_x(len,dir),lengthdir_y(len,dir),0.5,0.5)
							dir = point_direction(sub.x,sub.z,obj.x,obj.z) + random_range(-30,30);
							len = random(3) * max(1, min(10, max(0, val0-2) * 10/6));
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Spark,lengthdir_x(len,dir),lengthdir_y(len,dir),2,2)
							dir = random(360);
							len = max(1, min(10, max(0, val0-2) * 10/6));
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Dust,lengthdir_x(len,dir),lengthdir_y(len,dir),0.5,0.5)
						}
						WeaponChess.shake_time = 15;
						WeaponChess.shake_size = max(0, min(32, power(3,max(0, val0*(3.183/8))-1)))
						
						chess_hurt_image_create(obj,val0)
						obj.current_health -= val0;
						chess_animation_end(id);
					}
			
					if (frm > 25)
					{
						with (sub)
						{
							in_attacking = false;
							x = origin_x + (x - origin_x) /2*1.5* spd;
							z = origin_z + (z - origin_z) /2*1.5* spd;
						}
					}
				
			
					if (frm > 35)
					{
						with (obj)
						{
							familiar_image_update_dead()
						}
						with (sub)
						{
							familiar_image_update_dead()
						}	
					}
					if (frm > 45)
					{
						animation = ChessAnimation.None;
					}
					break;
					#endregion
				case ChessAnimation.AttackMelee:
					#region 近身攻击
					if (frm < 20)
					{
						sub.in_attacking = true;
					}
					if (is_skip_over(frm,spd,20))
					{
						audio_play_sound(sndChessFamiliarAttackLaunch,10,0);
					}
			
					if (frm >20 and frm <=25)
					{
						sub.x = sub.origin_x + lengthdir_x((frm - 20)*(point_distance(sub.origin_x,sub.origin_z,obj.origin_x,obj.origin_z)-40)/5, point_direction(sub.x,sub.z,obj.x,obj.z))
						sub.z = sub.origin_z + lengthdir_y((frm - 20)*(point_distance(sub.origin_x,sub.origin_z,obj.origin_x,obj.origin_z)-40)/5, point_direction(sub.x,sub.z,obj.x,obj.z))
					}
			
					if (is_skip_over(frm,spd,25))
					{
						if (val0 < 6)
						{
							audio_play_sound(sndChessFamiliarAttack,10,0);
						}
						else if (val0 > 7)
						{
							audio_play_sound(sndChessFamiliarAttackLarge,10,0);
						}
						else
						{
							audio_play_sound(sndChessFamiliarAttackMiddle,10,0);
						}
						repeat(30 * global.ParticleModifier)
						{
							var dir = point_direction(sub.x,sub.z,obj.x,obj.z) + random_range(-30,30),
								len = random(3) * max(1, min(10, max(0, val0-2) * 10/6));
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Crack,lengthdir_x(len,dir),lengthdir_y(len,dir),3,3)
							dir = point_direction(sub.x,sub.z,obj.x,obj.z) + random_range(-30,30);
							len = random(3) * max(1, min(10, max(0, val0-2) * 10/6));
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Dust,lengthdir_x(len,dir),lengthdir_y(len,dir),0.5,0.5)
							dir = point_direction(sub.x,sub.z,obj.x,obj.z) + random_range(-30,30);
							len = random(3) * max(1, min(10, max(0, val0-2) * 10/6));
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Spark,lengthdir_x(len,dir),lengthdir_y(len,dir),2,2)
						}
						WeaponChess.shake_time = 15;
						WeaponChess.shake_size = max(0, min(32, power(3,max(0, val0*(3.183/8))-1)))
						chess_hurt_image_create(obj,val0)
						obj.current_health -= val0;
						if (val1 != 0.01)
						{
							chess_hurt_image_create(sub,val1)
							sub.current_health -= val1;
						}
						chess_animation_end(id);
					}
			
					if (frm > 25)
					{
						with (sub)
						{
							in_attacking = false;
							x = origin_x + (x - origin_x) /2*1.5* spd;
							z = origin_z + (z - origin_z) /2*1.5* spd;
						}
					}
				
			
					if (frm > 35)
					{
						with (obj)
						{
							familiar_image_update_dead()
						}
						with (sub)
						{
							familiar_image_update_dead()
						}	
					}
					if (frm > 45)
					{
						animation = ChessAnimation.None;
					}
					break;
					#endregion
				case ChessAnimation.MeleeMotion:
					#region 近战移动
					var total_frames = 10;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndChessFamiliarAttackLaunch,10,0)
					}
					if (frm <=total_frames)
					{
						sub.x = sub.origin_x + lengthdir_x((frm)*(point_distance(sub.origin_x,sub.origin_z,val0,val1))/total_frames, point_direction(sub.origin_x,sub.origin_z,val0,val1))
						sub.z = sub.origin_z + lengthdir_y((frm)*(point_distance(sub.origin_x,sub.origin_z,val0,val1))/total_frames, point_direction(sub.origin_x,sub.origin_z,val0,val1))
						sub.scale_summon_modifier = -1/sqr(total_frames/2)*sqr(frm-total_frames/2)+2
					}
					if (is_skip_over(frm,spd,total_frames))
					{
						audio_play_sound(sndChessCancelAttack,10,0)
						repeat(30 * global.ParticleModifier)
						{
							var dir = random(360);
							chess_particle_create(sub.x + lengthdir_x(32,dir),sub.y + lengthdir_y(32,dir), depth, ChessParticleType.Dust,lengthdir_x(3,dir),lengthdir_y(3,dir),0.5,0.5)
						}
					}
					if (frm > total_frames)
					{
						sub.origin_x = val0
						sub.origin_z = val1
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.Trigger:
					#region 触发
					var total_frames = 30;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndChessTriggerCast,10,0)
					}
					if (frm <= 10)
					{
						sub.trigger_light_scale += 0.03;
						sub.trigger_light_scale = min(sub.trigger_light_scale, 0.3)
					}
					if (is_skip_over(frm,spd,20))
					{
						chess_animation_end(id);
						with (val0)
						{
							event_user(1);
						}
					}
					if (frm >= 20)
					{
						sub.trigger_light_scale -= 0.03;
						sub.trigger_light_scale = max(sub.trigger_light_scale, 0)
					}
					if (frm > total_frames)
					{
						sub.origin_x = val0
						sub.origin_z = val1
					
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.MoonPhase:
					#region 月相
					var total_frames = 30;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndChessLunar,10,0)
					}
					if (frm <= 10)
					{
						sub.moon_alpha += 0.1;
						sub.moon_alpha = min(sub.moon_alpha, 1)
					}
					if (is_skip_over(frm,spd,20))
					{
						chess_animation_end(id);
						with (sub)
						{
							moon_phase ++;
						}
					}
					if (frm >= 20)
					{
						sub.moon_alpha -= 0.1;
						sub.moon_alpha = max(sub.moon_alpha, 0)
					}
					if (frm > total_frames)
					{
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.LayingMine:
					#region 埋地雷
					var total_frames = 20;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndDirtRise,10,0)
					}
					if (frm <= total_frames)
					{
						var dir = random(360)
						chess_particle_create(sub.x+40,sub.y+40, depth, ChessParticleType.Dust,lengthdir_x(2,dir),lengthdir_y(2,dir),0.5,0.5)
					}
					if (frm > total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.MineExplosion:
					#region 地雷爆炸
					var total_frames = 10;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndMineExplosion,10,0)
						repeat(30 * global.ParticleModifier)
						{
							var dir = random(360);
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Dust,lengthdir_x(10,dir),lengthdir_y(10,dir),0.5,0.5)
							var dir = random(360),
								len = random_range(5,10);
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Crack,lengthdir_x(len,dir),lengthdir_y(len,dir),2,2)
						}
						WeaponChess.shake_time = 15;
						WeaponChess.shake_size = 32;
					}
					if (frm > total_frames)
					{
						with (obj)
						{
							familiar_image_update_destroyed();
						}
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion
				case ChessAnimation.MechanismUpgrade:
					#region 机械升级
					var total_frames = 0;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndMechanism,10,0)
						repeat(20 * global.ParticleModifier)
						{
							var dir = random(360),
								len = random(3);
							chess_particle_create(sub.x,sub.y, depth, ChessParticleType.Gear,lengthdir_x(len,dir),lengthdir_y(len,dir),2,2)
						}
					}
					if (frm >= total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.DoubleSaw:
					#region 双锯
					var total_frames = 55;
					if (is_skip_over(frm,spd,0))
					{
						chess_particle_create(obj.x - 15-32,obj.y, depth, ChessParticleType.CircularSaw,2,0,-0.8,0.8)
						chess_particle_create(obj.x + 15+32,obj.y, depth, ChessParticleType.CircularSaw,-2,0,0.8,0.8)
					}
					if (is_skip_over(frm,spd,10))
					{
						audio_play_sound(sndMetalSawFull,10,0)
						WeaponChess.shake_time = total_frames-20;
						WeaponChess.shake_size = 3;
					}
					if (frm > 10 and frm <= total_frames-10)
					{
						
						repeat(30 * global.ParticleModifier)
						{
							var dir = random_range(225,305),
								len = random_range(3,6),
								scale = random_range(1,3);
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Spark,lengthdir_x(len,dir),lengthdir_y(len,dir),scale,scale)
						}
					}
					if (frm > total_frames)
					{
						with (obj)
						{
							familiar_image_update_destroyed();
						}
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.TNTExplosion:
					#region TNT爆炸
					var total_frames = 55;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndFuse,10,0)
						
					}
					if (frm <= 30)
					{
						if (chance(global.ParticleModifier * 0.6,1))
						{
							chess_particle_create(sub.x,sub.y-32, depth, ChessParticleType.WhiteSmoke,0,-1,0.25,0.25)
						}
					}
					if (is_skip_over(frm,spd,30))
					{
						audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
						repeat(30 * global.ParticleModifier)
						{
							var dir = random(360);
							chess_particle_create(sub.x,sub.y, depth, ChessParticleType.Dust,lengthdir_x(10,dir),lengthdir_y(10,dir),0.5,0.5)
							var dir = random(360),
								len = random_range(5,10);
							chess_particle_create(sub.x,sub.y, depth, ChessParticleType.Crack,lengthdir_x(len,dir),lengthdir_y(len,dir),2,2)
						}
						if (is_array(obj))
						{
							for (var i = 0;i < array_length_1d(obj);i++)
							{
								with (obj[i])
								{
									current_health -= val0;
									chess_hurt_image_create(id,val0)
								}
							}
						}
						WeaponChess.shake_time = 15;
						WeaponChess.shake_size = 32;
					}
					if (frm > total_frames)
					{
						with (sub)
						{
							familiar_image_update_destroyed()
						}
						if (is_array(obj))
						{
							for (var i = 0;i < array_length_1d(obj);i++)
							{
								with (obj[i])
								{
									familiar_image_update_dead()
								}
							}
						}
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.YourTurnStart:
					#region 你的回合开始
					var total_frames = 20;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndChessYourTurn,10,0)
						chess_particle_create(400,300,-900,ChessParticleType.YourTurn,0,0,0,0)
						//WeaponChess.display_current_side = WeaponChess.current_side;
					}
					if (frm > total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.AttributeUpdate:
					#region 属性更新
					var total_frames = 0;
					if (is_skip_over(frm,spd,0))
					{
						switch (val0)
						{
							case ChessAttribute.Attack:
								with (sub) buffed_attack = val1;
								break;
							case ChessAttribute.Health:
								with (sub) buffed_health = val1;
								break;
							case ChessAttribute.MirrorShield:
								with (sub) mirror_shield = val1;
								break;
							case ChessAttribute.Stealth:
								with (sub) stealth = val1;
								break;
							case ChessAttribute.Taunt:
								with (sub) taunt = val1;
								break;
							case ChessAttribute.Pounce:
								with (sub) pounce = val1;
								break;
						}
					}
					if (frm >= total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.EnergyCost:
					#region 消耗机械能
					var total_frames = 0;
					if (is_skip_over(frm,spd,0))
					{
						with (WeaponChess)
						{
							display_energy[display_current_side] -= val0;
						}
					}
					if (frm >= total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.IronPickaxe:
					#region 铁镐
					var total_frames = 10;
					if (is_skip_over(frm,spd,0))
					{
						audio_play_sound(sndAnvil,10,0)
						repeat(10 * global.ParticleModifier)
						{
							var dir = random(360),
								len = random(5);
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.Crack,lengthdir_x(len,dir),lengthdir_y(len,dir),2,2)
						}
						WeaponChess.shake_time = 15;
						WeaponChess.shake_size = 16;
					}
					if (frm > total_frames)
					{
						with (obj)
						{
							familiar_image_update_destroyed();
						}
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.HeroPowerSwitch:
					#region 切换英雄技能开关
					var total_frames = 0;
					if (is_skip_over(frm,spd,0))
					{
						with (sub)
						{
							closed = val0;
							if (val0 == false)
							{
								used = false;
							}
						}
					}
					if (frm > total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.Fatigue:
					#region 疲劳
					var total_frames = 0;
					if (is_skip_over(frm,spd,0))
					{
						obj.current_health -= val0;
						chess_hurt_image_create(obj,val0);
						audio_play_sound(sndChessFatigueStrike,10,0);
						audio_play_sound(sndChessFatigueSmokeDamage,10,0);
						audio_play_sound(sndChessFatigueBladeShing,10,0);
						repeat(10 * global.ParticleModifier)
						{
							var dir = random(360),
								len = random(5);
							chess_particle_create(obj.x,obj.y, depth, ChessParticleType.BlackSmoke,lengthdir_x(len,dir),lengthdir_y(len,dir),2,2)
						}
					}
					if (frm > total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				case ChessAnimation.AddCardsCount:
					#region 增加使用卡牌数量
					var total_frames = 0;
					if (is_skip_over(frm,spd,0))
					{
						with (WeaponChess)
						{
							display_used_cards_count[val0] ++;
						}
					}
					if (frm >= total_frames)
					{
						chess_animation_end(id);
						animation = ChessAnimation.None;
					}
					break;
					#endregion 
				
			}
			frame += spd;
		}
	}
}
else
{
	instance_destroy()
}