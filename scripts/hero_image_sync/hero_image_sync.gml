if (instance_exists(obj))
{
	type = obj.type;
	//攻击力
	base_attack = obj.base_attack;
	attack_mode = obj.attack_mode;
	attack = obj.attack;

	origin_x = obj.x;
	origin_z = obj.z;

	base_max_health = obj.base_max_health;
	max_health = obj.max_health;
	current_health = obj.current_health;
	if (current_health <= 0)
	{
		dead = 1;
	}

	side = obj.side;

	//属性
	stealth = obj.stealth;
	pulse = obj.pulse;
	high_frequency_pulse = obj.high_frequency_pulse;
	mirror_shield = obj.mirror_shield;
	//异常状态
	petrified = obj.petrified;
	frozen = obj.frozen;
	
}
else
{
	dead = 1
}