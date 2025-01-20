/// @description Insert description here
// You can write your code in this editor
if (fading == false and image_alpha == 1)
{
	fading = true;
	switch (global.CrusherLevel)
	{
		case 1:
			music_play(mscRumourCrusherTeruharijou);
			break;
			
		case 2:
			switch (RumourCrusher.game_stage)
			{
				case 0:
					music_play(mscRumourCrusherMausoleum);
					break;
				case 1:
					music_play(mscRumourCrusherMausoleum2);
					break;
			}
			
			break;
	}
	
	RumourCrusher.running = true;
}
