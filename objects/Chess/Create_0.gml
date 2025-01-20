/// @description Insert description here
// You can write your code in this editor
type = 0;
//攻击力
base_attack = 0;
buffed_attack = 0;;
attack = 0;
attack_mode = ChessAttackMode.None;
attack_times = 0;
max_attack_times = 1;
unable_attack = 1;
//生命
base_max_health = 0;
buffed_health = 0;
max_health = 0;
previous_max_health = 0;
current_health = 0;

range = 10;
enum ChessRangeShape
{
	None,
	OneInAll,
	Ahead,
	AheadOrRear,
	Rows,
	Ranks,
	OneInCircle,
	Circle
}
range_shape = ChessRangeShape.None;
position_init(y+32,0)
row = 0;
rank = 0;

side = 0;


race = ChessRace.None

image = noone;
//属性
stealth = 0;
pulse = 0;
high_frequency_pulse = 0;
mirror_shield = 0;
taunt = 0
mirror_shield_granted = 0;
taunt_granted = 0
//异常状态
petrified = 0;
sealed = 0;
frozen = 0;
wither = 0;
lifesteal = 0;
buffers = ds_list_create()