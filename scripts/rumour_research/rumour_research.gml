/// @param dialog_type
with (RumourCrusher)
{
	audio_play_sound(sndResearch, 10, 0);
	RumourCrusherDetails.aim_clicked = true;
	RumourCrusherDetails.aim_frame = 0;
	RumourCrusherDetails.aim_x = mouse_x;
	RumourCrusherDetails.aim_y = mouse_y;
	dialog_timer = 30;
	dialog_type = argument0;
	running = false;
}