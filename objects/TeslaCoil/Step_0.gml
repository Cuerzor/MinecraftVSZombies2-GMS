event_inherited()



if audio_exists(discharge_sound){
	if bean{
		if stopped audio_pause_sound(discharge_sound)
		else audio_resume_sound(discharge_sound)
	}
}

if stopped exit;

lightning_seed = irandom_range(-65535,65535)
elec_index +=0.5
elec_index = elec_index mod 4

if !is_time_stopping() charging_progress += 1
charging_progress = min(charging_progress,90)

atkobj = -4

use_shader =0
if bean  and !unable use_shader = irandom(1)

if !bean{
with Object{
	if point_distance(x,z,other.x,other.z)<=200 and party !=other.party and Theight<=other.Theight+60 and !invisible and !dead{
		other.atkobj = id 
		if !other.shocking{
			other.shock_x = x
			other.shock_y = y
			other.shock_z = z
		}
	}
}
attacking = bool(atkobj)

if attacking and charging_progress > 65 and charging_progress < 70 and !charging{
	charging = 1
	atk_index = 0
	audio_play_sound(sndTeslaPower,10,0)
}

if charging{
	sprite_index = sprTeslaCoilAttack
	atk_index+=0.2
	atk_index = atk_index mod 5
	if round(atk_index) == 5
		charging = 0 
}else sprite_index = sprTeslaCoil

//攻击
if charging_progress == 90{
if attacking=1 and !unable{
	audio_play_sound(sndTeslaAttack,10,0)
	with Pool if other.shock_x>left_x and other.shock_x<=right_x and other.shock_z>=top_z and other.shock_z<=bottom_z{
		var pty,elec_x,elec_z;
		pty = other.party
		elec_x = other.shock_x
		elec_z = other.shock_z
		with Object{
			if party != pty and !spectral and x>other.left_x and x<=other.right_x and z>=other.top_z and z<=other.bottom_z and height<=20
			behurt(max(0,80-point_distance(x,z,elec_x,elec_z)/2),1,4,0)
		}
    }
	draw_electric_water(shock_x,shock_z,160,160)
	shocking =1
	shocking_timer = 15
    with Object{
		if isblown(other.shock_x,other.shock_y,other.shock_z,other.party,40)
			behurt(80,1,4,0)
	}
}
charging_progress = 0
}


}

shocking_timer = alarm_go(shocking_timer)
shocking = bool(shocking_timer)

if shocking{
	with Pool{
		if other.shock_x>left_x and other.shock_x<=right_x and other.shock_z>=top_z and other.shock_z<=bottom_z{
			charged=1
		}
	}
}

if bean=1{
	
	
	if discharging_timer == 90{
		discharge_sound = audio_play_sound(sndDischarge,10,1)
		if global.OverwatchSoundOpen audio_play_sound(sndDieDieDie,10,0)
		with instance_create_depth(x,ground,12,ElectricArea)
		{
			owner = other.id
			destroy_timer = 90;
		}
	}
    discharging_timer = timer_go(discharging_timer)
	if alarm_triggered(discharging_timer){
		bean = 0
		discharging_timer = 90;
		audio_stop_sound(discharge_sound)
	}
	with Object{
		if party!=other.party and point_distance(x,z,other.x,other.z)<=200 and height<=20 and !spectral and !dead{
			behurt(15,1,4,1)
		}
	}
	
	with Pool {
		if rectangle_in_circle(left_x,top_z,right_x,bottom_z,other.x,other.ground,200){
			var pty,elec_x,elec_z;
			pty = other.party
			elec_x = other.x
			elec_z = other.ground
			with Object{
				if party!=pty and point_in_rectangle(x,z,other.left_x,other.top_z,other.right_x,other.bottom_z) and height<=20 and !spectral and !dead{
					behurt(max(0,15-point_distance(x,z,elec_x,elec_z)/400*15),1,4,1)
				}
			}
		}
    }
	draw_electric_water(x,ground,400,400)
}

