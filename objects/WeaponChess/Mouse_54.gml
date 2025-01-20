/// @description Insert description here
// You can write your code in this editor
if (pointing_type != ChessPointingType.None and instance_exists(pointing_from))
{
	pointing_clear = 1;
	if (pointing_type == ChessPointingType.Attack and instance_exists(pointing_from))
	{
		audio_play_sound(sndChessCancelAttack,10,0)
	}
	else
	{
		audio_play_sound(sndTap,10,0)
	}
}
