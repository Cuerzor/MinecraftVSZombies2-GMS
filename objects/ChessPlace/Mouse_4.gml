var pickingClear = 0,
	handing_type = WeaponChess.pointing_from_type,
	handing_from = WeaponChess.pointing_from;
#region 提示信息

if handing_type>0 and show_self and instance_position(mouse_x,mouse_y,id)
{
	if (!able)
	{
		chess_show_advice(unable_advice);
	}
}

#endregion

if (WeaponChess.pointing_type == ChessPointingType.Familiar)
{
	#region 放置器械

	if (able and handing_type>0) {
	
		chess_play_card(WeaponChess.own_side, handing_from.order, id, false);
		pickingClear=1
		
	}
	#endregion

	#region 清除拿取物品
	if pickingClear
	{
		chess_ongoing_update();
		chess_game_over_update();
	}

	#endregion
}
else if (WeaponChess.pointing_type == ChessPointingType.Attack)
{
	#region 移动位置
	if (able) 
	{
		familiar_move(handing_from, rank,row)
		pickingClear = true;
	}
	#endregion

	#region 清除拿取物品
	if pickingClear
	{
		chess_pointing_clear();
		chess_ongoing_update()
	}
	#endregion
}
#region 使用法术
else if (WeaponChess.pointing_type == ChessPointingType.Spell)
{
	if (able)
	{
		//var spell_type = WeaponChess.pointing_from_type;
		chess_play_card(WeaponChess.own_side, handing_from.order, id, false);
		pickingClear=1;
		/*#region 地雷TNT
		if spell_type == ChessType.MineTNT{
			mined = true;
			chess_animate(0, ChessAnimation.LayingMine,id,noone,0,0)
			pickingClear = true;
		}
		#endregion */
	}
	#region 清除拿取物品
	if pickingClear
	{
		chess_ongoing_update();
		chess_game_over_update();
	}
	#endregion
}
#endregion