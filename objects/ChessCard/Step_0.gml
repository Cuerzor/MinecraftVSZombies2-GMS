


#region 器械象棋下
if (instance_exists(WeaponChess))
{
	
	var prog = WeaponChess.chess_card_load_progress[side,order];
	
	depth = -821
	

	if (WeaponChess.display_current_side == WeaponChess.own_side)
	{
		clickable=1
		reloaded = 1

		if type>0 
			reloaded = prog >= load_time

		

		price = max(0,original_price + buffed_price)
		attack = max(0,base_attack + buffed_attack)
		weapon_health = max(0,base_health + buffed_health)
		load_time = max(0,base_load_time + buffed_load_time)
	
		energy_enough = (WeaponChess.energy[WeaponChess.own_side]>=price)
	
		if (!(energy_enough and reloaded))
			clickable = false;
		
	}
	

	image_index = 0;
	if (type>100)
		image_index = 1;
	if (command)
		image_index = 2;
	image_index = chess_get_card_index(type)
}
#endregion

y=max(y, 0);

