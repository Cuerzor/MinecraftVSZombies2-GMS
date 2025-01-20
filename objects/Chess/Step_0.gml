/// @description Insert description here
// You can write your code in this editor

position_set(0,-32)

//攻击次数
max_attack_times = 1;
if (pulse)
{
	max_attack_times = 2;
}
if (high_frequency_pulse)
{
	max_attack_times = 4;
}



row = get_row(z);
rank = floor(x / 80);


attack = max(0,base_attack + buffed_attack);

max_health = max(1,base_max_health + buffed_health);
if (previous_max_health < max_health)
{
	current_health += max_health - previous_max_health;
}
current_health = min(max_health,current_health);
previous_max_health = max_health;
unable_attack = chess_get_unable_attack(id)