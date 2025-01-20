/// @description Insert description here
// You can write your code in this editor
event_inherited()

if (!bean)
{
	if (!audio_exists(saw_sound))
	{
		saw_sound = audio_play_sound(sndMetalSaw,10,1)
	}
	if audio_exists(saw_sound)
	{
		if (stopped)
		{
			audio_pause_sound(saw_sound)
		}
		else 
		{
			audio_resume_sound(saw_sound);
			audio_sound_gain(saw_sound, saw_sound_gain, 0);
			audio_sound_pitch(saw_sound, saw_sound_pitch);
		}
	}
}
if audio_exists(ghost_sound)
{
	if (stopped)
	{
		audio_pause_sound(ghost_sound)
	}
}


depth = -z-3

if pausing exit;




if (bean)
{
	if (!pacman)
	{
		height -= 6;
	}
	
}else
{
	height-=48/135
}
saw_sound_gain += 1/30;
saw_sound_pitch += 1/30;
saw_sound_gain = min(saw_sound_gain, 1)
saw_sound_pitch = min(saw_sound_pitch, 1)
with (spawner)
{
	var pe = part_emitter_create(partSystem);
	part_emitter_region(partSystem, pe, x-24,x+24, other.y+24,other.y+24,ps_shape_line, ps_distr_gaussian)
	part_type_color1(global.partDotGravity,c_orange)
	part_type_speed(global.partDotGravity,3,6,0,0)
	part_type_direction(global.partDotGravity,225,315,0,0)
	part_type_life(global.partDotGravity,5,10)
	part_type_size(global.partDotGravity,0.5,0.5,0,0)
	part_emitter_burst(partSystem, pe, global.partDotGravity, 10*global.ParticleModifier)
	part_type_color1(global.partDotGravity,c_white)
	part_type_speed(global.partDotGravity,0,0,0,0)
	part_type_direction(global.partDotGravity,0,0,0,0)
	part_type_life(global.partDotGravity,30,30)
	part_type_size(global.partDotGravity,1,1,0,0)
	
	part_type_color1(global.partCrack,make_color_rgb(33,49,61))
    part_emitter_burst(partSystem,pe,global.partCrack,6*global.ParticleModifier)
    
}
if (height <= 0)
{
	height = 0;
	with (spawner)
	{
		instance_destroy()
		reward_item_create(x,z,max(height,1),1)
	}
	if (!bean)
	{
		deathReason = 2;
		instance_destroy()
	}
	else
	{
		if (!pacman)
		{
			audio_destroy_fall(saw_sound,0,30)
			audio_play_sound(sndPacManStart,10,0)
			pacman = true;
			moved_distance = 80;
			pacman_timer = 450;
		}
	}
}

if (pacman)
{
	
	invincible = true;
	if (!audio_exists(ghost_sound))
	{
		ghost_sound = audio_play_sound(sndPacManGhost,10,1)
	}
	if audio_exists(ghost_sound)
	{
		if audio_is_paused(ghost_sound)
		audio_resume_sound(ghost_sound);
	}
	
	
	#region 重置移动目标
	if (!instance_exists(aiming_object))
	{
		aiming_object = noone;
	}
	else
	{
		with (aiming_object)
		{
			if !(party != other.party and Theight <= 48 + other.Theight and !invisible and x < level_left_border + 800 - level_border_width - 40)
			{
				aiming_object = noone;
			}
		}
	}
	#endregion
	
	#region 确定移动目标
	with (Object)
	{
		if (party != other.party and Theight <= 48 + other.Theight and !invisible and x < level_left_border + 800 - level_border_width - 40)
		{
			if (!instance_exists(other.aiming_object))
			{
				other.aiming_object = id;
			}
			else
			{
				if (point_distance(other.x,other.z,x,z) < point_distance(other.x,other.z,other.aiming_object.x,other.aiming_object.z))
				{
					other.aiming_object = id;
				}
			}
		}
	}
	#endregion

	#region 确定移动方向
	if (moved_distance >= 80)
	{
		moving_direction = 0;
		if (instance_exists(aiming_object))
		{
			if (aiming_object.row < row)
			{
				if (row > 1)
				{
					moving_direction = 1;
				}
			}
			else if (aiming_object.row > row)
			{
				if (row < LevelMain.row_count)
				{
					moving_direction = 3;
				}
			}
			else if (aiming_object.x > x)
			{
				if (x < level_left_border + 800 - level_border_width - 40)
				{
					moving_direction = 0;
				}
			}
			else
			{
				if (x > level_left_border + level_border_width + 40)
				{
					moving_direction = 2;
				}
			}
		}
		else
		{
			var allowed;
			do
			{
				allowed = false;
				moving_direction = irandom(3);
				if (moving_direction == 0)
				{
					if (x < level_left_border + 800 - level_border_width - 40)
					{
						allowed  = true;
					}
				}
				if (moving_direction == 1)
				{
					if (row > 1)
					{
						allowed  = true;
					}
				}
				if (moving_direction == 2)
				{
					if (x > level_left_border + level_border_width + 40)
					{
						allowed  = true;
					}
				}
				if (moving_direction == 3)
				{
					if (row < LevelMain.row_count)
					{
						allowed  = true;
					}
				}
			}
			until allowed;
		}
		moved_distance = 0;
	}
	#endregion

	#region 移动
	switch (moving_direction)
	{
		case 0:
			x += 4;
			moved_distance += 4;
			break;
			
		case 1:
			z -= 4;
			moved_distance += 4;
			break;
			
		case 2:
			x -= 4;
			moved_distance += 4;
			break;
			
		case 3:
			z += 4;
			moved_distance += 4;
			break;
	}
	#endregion

	#region 造成伤害
	with (Object)
	{
		if (place_meeting(x,y,other.id))
		{
			if (party != other.party and Theight <= 48 + other.Theight and !spectral and row == other.row)
			{
				if (!audio_exists(other.attack_sound))
				{
					other.attack_sound = audio_play_sound(sndPacManAttack,10,0);
				}
				behurt(5,2,0,1)
				if (dead)
				{
					audio_play_sound(sndPacManKill,10,0)
				}
			}
		}
	}
	#endregion

	pacman_timer = alarm_go(pacman_timer);
	if alarm_triggered(pacman_timer)
	{
		deathReason = 1;
		instance_destroy()
	}
}