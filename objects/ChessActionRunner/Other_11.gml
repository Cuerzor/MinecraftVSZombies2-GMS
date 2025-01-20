/// @description 触发显示
// You can write your code in this editor
if (animation == ChessAnimation.None)
{
switch (action)
{
	case ChessAction.GainEnergy:
		#region 获得机械能
		if (target_modifier = ChessTargetModifier.Self)
		{
			WeaponChess.display_energy[owner.side] += previous_value[0];
		}
		else if (target_modifier = ChessTargetModifier.Enemy)
		{
			WeaponChess.display_energy[!owner.side] += previous_value[0];
		}else
		{
			WeaponChess.display_energy[owner.side] += previous_value[0];
			WeaponChess.display_energy[!owner.side] += previous_value[0];
		}
		#endregion
		break;
		
	case ChessAction.SensorYieldUp:
		var val0 = previous_value[0];
		with (owner)
		{
			with (image)
			{
				moon_phase++;
			}
		}
		break;	
		
}
}
