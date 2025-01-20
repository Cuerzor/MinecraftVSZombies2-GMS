var source = WeaponChess.pointing_from;
pointed = 0;
if (instance_position(mouse_x,mouse_y,id) and WeaponChess.playing)
{
	if (/*source != obj and*/ WeaponChess.pointing_type == ChessPointingType.None)
	{
		pointed = 1;
	}
}

usable = !used and WeaponChess.display_current_side == WeaponChess.own_side 
			and WeaponChess.operable and !WeaponChess.game_over and WeaponChess.playing 
			and WeaponChess.energy[obj.owner.side] >= cost;

if (previous_cost != cost)
{
	cost_scale_a= 0;
	previous_cost = cost;
}
if (cost_scale_a < 3*pi)
{
	cost_scale_a += pi/7 * WeaponChess.animation_speed;
}

if (closed)
{
	close_progress += 5;
}
else
{
	close_progress -= 5;
}
close_progress = clamp(close_progress,0,24)