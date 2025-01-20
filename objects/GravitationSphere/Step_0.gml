/// @description Insert description here
// You can write your code in this editor
event_inherited()

if pausing exit;

if (live_timer > 15){
	partSystem = ps_create(partSystem,depth)
	var pe = part_emitter_create(partSystem);
	repeat(round(30 * global.ParticleModifier)){
		var part_length, part_angle;
		part_length = random_range(0,120);
		part_angle = random_range(0,360);
		part_type_color1(global.partDot,c_blue)
		part_type_direction(global.partDot,180+part_angle,180+part_angle,0,0)
		part_type_speed(global.partDot,1,3,0,0)
		part_type_life(global.partDot,5,15)
		
		part_particles_create(partSystem, x+lengthdir_x(part_length,part_angle), y+lengthdir_y(part_length,part_angle), global.partDot,1)
		
		part_type_life(global.partDot,30,30)
		part_type_speed(global.partDot,0,0,0,0)
		part_type_direction(global.partDot,0,0,0,0)
		part_type_color1(global.partDot,c_white)
	}
}

circle_radius -= 24;
while (circle_radius <= 0 and live_timer > 15)
{
	circle_radius += 120;
} 
if live_timer <= 15 circle_radius = max(0,circle_radius)

for(var i=0; i< 10; i++)
{
	light_line_alpha_a[i] += 0.1;
	light_line_alpha_a[i] = light_line_alpha_a[i] mod (2*pi)
}

image_xscale = sin(live_timer) * 0.1 + 0.99
image_yscale = image_xscale
image_angle += 3;
ring_angle += 10;
for(var i=0; i< 3; i++)
{
	ring_xscale[i] -= 0.07;
	ring_yscale[i] -= 0.07;
	while (ring_xscale[i] <= 0 and live_timer >15 )
	{
		ring_xscale[i] += random_range(0.8,1);
	} 
	while (ring_yscale[i] <= 0 and live_timer >15 )
	{
		ring_yscale[i] += random_range(0.8,1);
	} 
	if live_timer <= 15 
	{
		ring_xscale[i] = max(0,ring_xscale[i])
		ring_yscale[i] = max(0,ring_yscale[i])
	}
}

if (type == 0)
{	
	#region 确认拉动的怪物和子弹
	if (enemy_confirmed == 0)
	{
		enemy_confirmed = 1;
		with (Enemy)
		{
			if (isblown(other.x,other.y,other.z,other.party,120))
			{
				other.pulling_enemy[other.enemy_number] = id;
				other.pulling_enemy_xspeed[other.enemy_number] = (other.x - x) / 5;
				other.pulling_enemy_yspeed[other.enemy_number] = (other.Theight - Theight) / 5;
				other.pulling_enemy_zspeed[other.enemy_number] = (other.z - z) / 5;
				other.enemy_number ++;
			}
		}

		with (Bullet)
		{
			if (point_distance_3d(x,y,z,other.x,other.y,other.z) < 120 and object_index!= GravitationSphere)
			{
				other.pulling_bullet[other.bullet_number] = id;
				other.pulling_bullet_xspeed[other.bullet_number] = (other.x - x) / 5;
				other.pulling_bullet_yspeed[other.bullet_number] = (other.Theight - Theight) / 5;
				other.pulling_bullet_zspeed[other.bullet_number] = (other.z - z) / 5;
				other.bullet_number ++;
			}
		}
	}
	#endregion
	
	#region 拉动怪物和子弹
	for (var i = 0; i < enemy_number; i++)
	{
		if (instance_exists(pulling_enemy[i])){
			pulling_enemy[i].x += pulling_enemy_xspeed[i];
			pulling_enemy[i].height += pulling_enemy_yspeed[i];
			pulling_enemy[i].z += pulling_enemy_zspeed[i];
		}
	}

	for (var i = 0; i < bullet_number; i++)
	{
		if (instance_exists(pulling_bullet[i])){
			pulling_bullet[i].x += pulling_bullet_xspeed[i];
			pulling_bullet[i].height += pulling_bullet_yspeed[i];
			pulling_bullet[i].z += pulling_bullet_zspeed[i];
		}
	}
	#endregion
}
else if (type == 1)
{
	with (Enemy)
	{
		if (isblown(other.x,other.y,other.z,other.party,120))
		{
			fallSpeed = 0;
			x += (other.x - x) * 0.2
			height += (other.height - height) * 0.2
			z += (other.z - z) * 0.2
			if (other.live_timer mod 15 == 0)
			{
				behurt(1,1,0,1)
			}
		}
	}

	with (Bullet)
	{
		if (point_distance_3d(x,y,z,other.x,other.y,other.z) < 120 and party == other.party and object_index != GravitationSphere)
		{
			x += (other.x - x) * 0.2
			height += (other.height - height) * 0.2
			z += (other.z - z) * 0.2
		}
	}
}
live_timer = timer_go(live_timer);
if (alarm_triggered(live_timer))
{
	instance_destroy()
}