var action = ChessAction.DealDamage,
	target = ChessTarget.Familiars,
	target_modifier = ChessTargetModifier.Enemy,
	chess = argument0,
	pickingClear = 0,
	objects,
	object_number = 0,
	animator = noone;
objects[object_number] = noone;

if (WeaponChess.game_over)
	exit;

switch (chess.type)
{
	case ChessType.GravitationBomb:
		action = ChessAction.ChangeFamiliarPosition;
		target = ChessTarget.Familiars;
		target_modifier = ChessTargetModifier.All;
		break;
}


	
#region 造成伤害
if (action == ChessAction.DealDamage)
{
	switch (chess.range_shape)
	{
		case ChessRangeShape.Circle:
			with (Chess)
			{
				if (point_distance(x,y,chess.x,chess.y) < chess.range*80+40)
				{
					switch (target)
					{
						case ChessTarget.Familiars:
							switch (target_modifier)
							{
								case ChessTargetModifier.All:
									objects[object_number] = image;
									object_number ++;
									chess_deal_damage(chess,id,chess.attack,animator);
									break;
								case ChessTargetModifier.Self:
									if (side == chess.side)
									{
										objects[object_number] = image;
										object_number ++;
										chess_deal_damage(chess,id,chess.attack,animator);
									}
									break;
								case ChessTargetModifier.Enemy:
									if (side != chess.side)
									{
										objects[object_number] = image;
										object_number ++;
										chess_deal_damage(chess,id,chess.attack,animator);
									}
									break;
							}
						
					}
				}
				pickingClear = 1;
			}
			break;
	}
}
#endregion
	
	
#region 动画效果
switch (chess.type)
{
	case ChessType.TNT:
		animator = chess_animate(-200,ChessAnimation.TNTExplosion,chess.image,objects,attack,0)
		break;
}
#endregion

	
#region 自毁
if (chess.attack_mode == ChessAttackMode.Destruction)
{
	with (chess)
	{
		chess_destroy(true);
	}
}
#endregion

#region 清除拿取物品
if pickingClear{
	chess_pointing_clear()
	chess_ongoing_update()
}
#endregion

chess_game_over_update();