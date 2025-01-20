with (Familiar)
{
	buffed_attack = 0;
	buffed_health = 0;
	mirror_shield = mirror_shield_granted;
	taunt = taunt_granted;
	pounce = pounce_granted;

	for (var i = 0; i < ds_list_size(buffers);i++)
	{
		var list = ds_list_find_value(buffers,i),
			type = ds_list_find_value(list,0),
			val = ds_list_find_value(list,1);
		switch (type)
		{
			case ChessAttribute.Attack:
				buffed_attack += val;
				break;
			case ChessAttribute.Health:
				buffed_health += val;
				break;
			case ChessAttribute.MirrorShield:
				mirror_shield = mirror_shield_granted or val;
				break;
			case ChessAttribute.Taunt:
				taunt = taunt_granted or val;
				break;
			case ChessAttribute.Pounce:
				pounce = pounce_granted or val;
				break;
		}
	}
}
with (ChessActionRunner)
{
	if (event = ChessEvent.Ongoing)
	{
		event_user(0);
	}
}

with (Chess)
{
	chess_animate(0,ChessAnimation.AttributeUpdate, image, 0, ChessAttribute.Attack, buffed_attack);
	chess_animate(0,ChessAnimation.AttributeUpdate, image, 0, ChessAttribute.Health, buffed_health);
	chess_animate(0,ChessAnimation.AttributeUpdate, image, 0, ChessAttribute.MirrorShield, mirror_shield);
	chess_animate(0,ChessAnimation.AttributeUpdate, image, 0, ChessAttribute.Taunt, taunt);
	chess_animate(0,ChessAnimation.AttributeUpdate, image, 0, ChessAttribute.Stealth, stealth);
	if (object_index != Hero)
	{
		chess_animate(0,ChessAnimation.AttributeUpdate, image, 0, ChessAttribute.Pounce, pounce);
	}
}