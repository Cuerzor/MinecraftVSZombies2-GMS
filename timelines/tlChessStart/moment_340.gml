playing = true;
timeline_running = false;
chess_start_turn(current_side);
with (HeroImage)
{
	debuted = true;
}
switch (room)
{
	case roomMausoleumChess:
		music_play(mscMausoleumChess);
		break;
}