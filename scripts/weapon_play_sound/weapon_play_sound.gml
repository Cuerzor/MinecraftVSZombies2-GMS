/// @param sound 1:Stone; 2:Grass; 3:Glass; 4:Wood; 5:Construction;
/// @param type 1:Create; 2:Dig; 3:Destroy;
switch (argument0){
	case 1: audio_play_sound(choose(sndStone1,sndStone2,sndStone3,sndStone4),10,0)
		break;
	case 2:
	    if argument1=1 or argument1=3 audio_play_sound(choose(sndGrass1,sndGrass2,sndGrass3),10,0)
	    if argument1=2 audio_play_sound(choose(sndGrassDig1,sndGrassDig2,sndGrassDig3,sndGrassDig4,sndGrassDig5,sndGrassDig6),10,0)
		break;
	case 3:
	    if argument1=3 audio_play_sound(choose(sndGlassBreak1,sndGlassBreak2,sndGlassBreak3),10,0)
	    if argument1=1 or argument1=2 audio_play_sound(choose(sndGlassDig1,sndGlassDig2,sndGlassDig3,sndGlassDig4,sndGlassDig5,sndGlassDig6),10,0)
		break;
	case 4:
	    if argument1=1 or argument1=3 audio_play_sound(choose(sndWood1,sndWood2,sndWood3,sndWood4),10,0)
	    if argument1=2 audio_play_sound(choose(sndWoodDig1,sndWoodDig2,sndWoodDig3,sndWoodDig4,sndWoodDig5,sndWoodDig6),10,0)
		break;
	case 5:
	    if argument1=1 audio_play_sound(sndConstruction,10,0)
		if argument1=2 audio_play_sound(choose(sndStone1,sndStone2,sndStone3,sndStone4),10,0)
		if argument1=3 audio_play_sound(sndTeslaDestroy,10,0)
		break;
	case 6:
	    if argument1=1 audio_play_sound(sndEnergyShield,10,0)
		if argument1=2 audio_play_sound(choose(sndEnergyShieldHit1,sndEnergyShieldHit2,sndEnergyShieldHit3,sndEnergyShieldHit4),10,0)
		if argument1=3 audio_play_sound(sndTeslaDestroy,10,0)
		break;
}