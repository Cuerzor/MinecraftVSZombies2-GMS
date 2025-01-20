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
	

	side = obj.side;
	//位置
	row = obj.row;
	rank = obj.rank;

	//属性
	pounce = obj.pounce;
	taunt = obj.taunt;
	stealth = obj.stealth;
	in_dormancy = obj.in_dormancy;
	pulse = obj.pulse;
	high_frequency_pulse = obj.high_frequency_pulse;
	mirror_shield = obj.mirror_shield;
	//异常状态
	inactive = obj.inactive;
	petrified = obj.petrified;
	sealed = obj.sealed;
	frozen = obj.frozen;
	
	has_trigger = 0;
	have_moon = false;
	with (ChessActionRunner)
	{
		if (owner == other.obj)
		{
			if (event == ChessEvent.YourTurnStart or event == ChessEvent.EachTurnStart 
			or event == ChessEvent.YourTurnEnd or event == ChessEvent.EachTurnEnd
			or event == ChessEvent.DamageDealt or event == ChessEvent.DamageTaken)
			{
				other.has_trigger = true;
			}
			if (action = ChessAction.SensorYieldUp)
			{
				other.have_moon = true;
				other.moon_phase = value[0]
			}
		}
	}
}