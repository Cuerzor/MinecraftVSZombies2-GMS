/// @description Insert description here
// You can write your code in this editor
if (pointing_clear)
{
	pointing_from_type = ChessPointingType.None;
	pointing_from = noone;
	pointing_type = ChessPointingType.None;
	pointing_clear = 0;
}

animation_playing = instance_exists(ChessAnimator)
if (!animation_playing)
{
	display_used_cards_count[current_side] = used_cards_count[current_side];
	display_used_cards_count[!current_side] = used_cards_count[!current_side];
	with (HeroImage)
	{
		hero_image_sync();
	}
	with (HeroPowerImage)
	{
		hero_power_image_sync();
	}
	with (FamiliarImage)
	{
		familiar_image_sync();
		debuted = 1;
	}
	for (var i = 0;i<=1;i++)
	{
		display_energy[i] = energy[i];
	}
	chess_cards_update()
	WeaponChess.display_current_side = WeaponChess.current_side;
}