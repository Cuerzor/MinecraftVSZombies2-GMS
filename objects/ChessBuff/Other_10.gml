/// @description Insert description here
// You can write your code in this editor
var type = buff_type, val = value;
with (owner)
{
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