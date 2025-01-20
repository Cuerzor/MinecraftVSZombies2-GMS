/// @description 播放音乐
// You can write your code in this editor
switch(room)
{
	case roomHalloweenMap : 
		music_play(mscHalloweenMap)
		break;
	case roomDreamlandMap :
		if !nightmare
			music_play(mscDreamlandMap)
		else
			music_play(mscTheBindingofIsaac)
		break;
	case roomTeruharijouMap :
		music_play(mscTeruharijouMap)
		break;
	case roomMausoleumMap :
		music_play(mscMausoleumMap)
		break;
}