event_inherited()

if stopped exit;

var pot = id;
with (Enemy)
{
	if (party != global.OwnParty and !dead and BEAN == true and x < level_right_border)
	{
		for (var i = 0; i < 16; i++)
		{
			var copiable = false;
			if (!instance_exists(other.copied_enemies[i]))
			{
				copiable = true;
			}
			else if (other.copied_enemies[i].dead)
			{
				copiable = true;
			}
			else
			{
				if (other.copied_enemies[i] == id)
				{
					copiable = false;
					break;
				}
			}
			
			if (copiable == true)
			{
				with (instance_create_depth(x,y - sprite_height / 2,depth - 1, DesireBolt))
				{
					owner = pot;
					position_init(other.z,other.height);
					height_start = height;
					zstart = z;
				}
				audio_play_sound(sndShadowCast,10,0);
				other.copied_enemies[i] = id;
				break;
			}
		}
	}
}

if (bean)
{
	bean = false;
	audio_play_sound(sndArcaneIntellect,10,0);
	repeat(2)
	{
		with (item_create(x,z,height + 32,CardItem))
		{
			if (instance_number(Card) > 0)
			{
				with (instance_find_randomly(Card))
				{
					other.type = type;
				}
			}
			else
			{
				type = WeaponType.DesirePot;
			}
			card_type_choose();
		}
	}
}