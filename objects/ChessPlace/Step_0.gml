chess=noone;
chess_type=0

with Chess{
	place = noone;
    if x>=other.x and x<other.x+80 and row=other.row  and height<=80
	{
		place = other.id;
		{
            other.chess_type=type
            other.chess=id
        }
    }
}
/*
#region 地雷触发
if (mined)
{
	if (instance_exists(chess))
	{
		if (chess.height<=0)
		{
			chess_animate(-10,ChessAnimation.MineExplosion,noone,chess.image,0,0)
			with (chess)
			{
				chess_destroy(true);
			}
			
			mined = 0;
		}
	}
	
}
#endregion*/

able=1
unable_advice = ChessAdvice.Unknown;

var handing = WeaponChess.pointing_from_type,
	source = WeaponChess.pointing_from;
#region 放置象棋
if (WeaponChess.pointing_type == ChessPointingType.Familiar)
{
	if (chess_get_infiltration(handing) == 0)
	{
		if (WeaponChess.display_current_side == WeaponChess.own_side)
		{
			if(x >= 400)
			{
				able = 0
				unable_advice = ChessAdvice.ChooseYourPlace;
			}
		}
		else
		{
			if(x < 400)
			{
				able = 0
				unable_advice = ChessAdvice.ChooseYourPlace;
			}
		}
	}
	#region 驱动发射器
	if handing == ChessType.Drivenser{
		if (chess_type != 0 and chess_type != 14)
		{
			able=0
			unable_advice = ChessAdvice.ChooseAnEmptyPlace;
		}
	}
	#endregion 
	#region 美梦丝
	else if handing == ChessType.DreamSilk {
	    if chess_type>0
		{
			if (chess.sealed or chess.frozen) {
				able = 0
				unable_advice = ChessAdvice.InvaildTarget;
			}
	    }else 
		{
			able = 0
			unable_advice = ChessAdvice.InvaildTarget;
		}
	}
	#endregion  
	#region 紫卡
	else if handing>100 {
		var UpgradeBase;
		UpgradeBase = 0;
	    switch Picking.type{
	        case 101: UpgradeBase=1
	        break;
	        case 102: UpgradeBase=15
	        break;
	        case 103: UpgradeBase=21
	        break;
	        case 115: UpgradeBase=22
	        break;
	    }
	    if !(chess_type == UpgradeBase)
		{
			able = 0;
			unable_advice = ChessAdvice.InvaildTarget;
		}
	} 
	#endregion 
	#region 一般器械
	else{
		if chess_type!=0 
		{
			able=0
			unable_advice = ChessAdvice.ChooseAnEmptyPlace;
		}
	
		if instance_exists(chess) 
		{
			if chess.side != WeaponChess.own_side
			{
				able = 0
				unable_advice = ChessAdvice.ChooseAnEmptyPlace;
			}
		}
	
	}
	#endregion 

	//陆上
	if type=0{
	    if (chess_get_aquatic(handing)){
	        able=0
			unable_advice = ChessAdvice.Aquatic;
	    }
	}
	//水上
	else if type=1 {
	    if (!chess_get_aquatic(handing)){
	        if (chess_get_terrestrial(handing))
			{
				able=0
				unable_advice = ChessAdvice.Terrestrial;
			}
	    }
	}
}
#endregion

#region 近战移动
else if (WeaponChess.pointing_type == ChessPointingType.Attack)
{
	if (!chess_get_movable(source,rank,row))
	{
		able = 0;
		unable_advice = chess_get_immovable_reason(source,rank,row);
	}
}
#endregion

#region 使用法术
else if (WeaponChess.pointing_type == ChessPointingType.Spell)
{
	if (chess_spell_target(WeaponChess.pointing_from_type) == ChessSpellTarget.Place)
	{
		var spell_type = WeaponChess.pointing_from_type;
		#region 地雷TNT
		if spell_type == ChessType.MineTNT{
			if (chess_type != 0)
			{
				able = 0;
				unable_advice = ChessAdvice.ChooseAnEmptyPlace;
			}
			if (mined)
			{
				able = 0;
				unable_advice = ChessAdvice.InvaildTarget;
			}
		}
		#endregion 
	}
	else
	{
		able = 0;
	}
}
#endregion

else
{
	able = 0
}

if (WeaponChess.game_over)
{
	able = 0;
}


#region 显示自己
sprite_index = -4

show_self = false;
if (WeaponChess.pointing_type == ChessPointingType.Familiar) 
{
	show_self = true;
}
if (WeaponChess.pointing_type == ChessPointingType.Attack)
{
	if (source.range_shape != ChessRangeShape.Circle and !instance_exists(chess))
	{
		show_self = true;
	}
}
if (WeaponChess.pointing_type == ChessPointingType.Spell)
{
	if (chess_spell_target(WeaponChess.pointing_from_type) == ChessSpellTarget.Place)
	{
		show_self = true;
	}
}

var rm;
rm=instance_position(mouse_x,mouse_y,object_index)
if handing>0 and show_self{
	if id == rm {
        if able 
		{
            sprite_index = sprPlaceable 
			WeaponChess.pointable = true;
		}
        else 
            sprite_index = sprUnplaceable
    }
	else
	{
		if able 
            sprite_index = sprPlaceableFrame
        else 
            sprite_index = sprEmpty
	}
}
#endregion
rank = floor(x/80)
row = get_row(z)

