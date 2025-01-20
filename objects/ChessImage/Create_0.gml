/// @description Insert description here
// You can write your code in this editor

//攻击力
type = 0;
base_attack = 0;
attack = 0;
enum ChessAttackMode
{
	None,
	Ranger,
	Melee,
	Destruction,
	Special
}

attack_mode = ChessAttackMode.None;
unable_attack = 1;
dead = 0;
shake_x = 0;
shake_y = 0;
dead_timer = 15;

debuted = 0;


origin_x = 0;
origin_z = 0;

scale_modifier = 1;
scale_attack_modifier = 1;
scale_summon_modifier = 1;

in_attacking = 0;

pointed = 0;
can_be_attacked = 0;

attack_scale_a= 6*pi;
previous_attack = 0;
//生命
base_max_health = 0;
max_health = 0;
previous_max_health = 0;
current_health = 0;

previous_health = 0;
health_scale_a= 6*pi;

attackable_lime = 0;

side = 0;
//影子
position_init(y+32,0)

obj = noone;

taunt_scale= -12;
stealth_angle = 0;

pulse = 0;
high_frequency_pulse = 0;
taunt = 0;
stealth = 0;
previous_stealth = 0;
mirror_shield = 0;
mirror_light = 0;
//异常状态
petrified = 0;
frozen = 0;
image_surface = surface_create(80,80)

//位置
row = 0;
rank = 0;

