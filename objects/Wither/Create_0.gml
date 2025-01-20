event_inherited()

halo_surface = noone;
for (var i = 0;i < 3; i++)
{
	
	halo_angle[i] = 0;
	
}
halo_radius = 250;
level_clear = 0;
broken = 0;

died = 0
death_timer = 0;
action = 0

hurt_accumulation = 0;
cry_timer = 100;

armored = 0
armor_left = 0
armor_top = 0
armor_xspeed_a = 0
armor_yspeed_a = 0

action_timer = 300;

charging_row = 0;
charging_charge = 0;
charging_darkness = 0;
charge_move_progress = 0;
charge_move_orginal_x = x;
charge_move_orginal_z = z;
charging_speed = 0;
in_charge = 0;
main_head_sprite = sprWitherHead;
main_head_index = 0;

shake_time = 0;
shake_x = 0;
shake_y = 0;

debuted = 0;
debut_timer = 300;



drawing_surface = noone;
drawing_surface = sur_create(drawing_surface,200,200);
for(var i = 0;i<3;i++)
{
	head_direction[i] = 225
	skull_charge[i] = random(45)
	target_enemy[i] = noone;
}
/*
0: Main
1: Left
2: Right
*/


position_init(y,0)
row=get_row(z)

mode=0
HP=5000
maxHP=5000

texture=3
party=!global.OwnParty