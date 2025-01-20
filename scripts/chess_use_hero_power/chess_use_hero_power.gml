/// @fuction chess_play_spell(side, target)
/// @param power_obj
/// @param target
/// @param show_preview
var power_obj = argument0,target = argument1,show_preview = argument2,inserter = noone,
	target_image = noone;
if (WeaponChess.game_over)
	exit;

with (WeaponChess)
{
	
	var power_type = power_obj.type,
		original_price = power_obj.base_cost,
		chess_price = power_obj.cost;
	
	
	energy[current_side] -= chess_price;
	power_obj.used = true;
	
	if (instance_exists(target))
	{
		if (instance_exists(target.image))
		{
			target_image = target.image;
		}
	}
	
	chess_animate(0,ChessAnimation.EnergyCost,noone,noone,chess_price,current_side);
	if (show_preview)
	{
		inserter = chess_animate(-1100,ChessAnimation.ShowHeroPowerPreview,power_obj.image,target_image,chess_price,power_type);
	}
	
	
	switch (power_type) 
	{
		case ChessHeroPowerType.IronPickaxe:
			#region 铁镐
			if (instance_exists(inserter))
			{
				chess_animate_insert(inserter, 45,-210,ChessAnimation.IronPickaxe,noone,target_image,0,0)
			}
			else
			{
				chess_animate(-210,ChessAnimation.IronPickaxe,noone,target_image,0,0)
			}
			with (target)
			{
				chess_destroy(1);
			}
			break;
			#endregion 
			
		case ChessHeroPowerType.Knowledge:
			#region 广博
			if (instance_exists(inserter))
			{
				//chess_animate_insert(inserter, 45,-210,ChessAnimation.IronPickaxe,noone,target_image,0,0)
			}
			else
			{
				//chess_animate(-210,ChessAnimation.IronPickaxe,noone,target_image,0,0)
			}
			chess_discount_create(power_obj.owner.side, 25, false, true, true, true, 1, false, 1)
			break;
			#endregion 
	}

	chess_animate(0,ChessAnimation.HeroPowerSwitch,power_obj.image,noone,true,0);

}
chess_cards_update();
chess_ongoing_update();
chess_game_over_update();