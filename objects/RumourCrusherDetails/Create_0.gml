/// @description
enum RumourDetailsType
{
	None = 0,
	NewspaperOfTheif = 1,
	TrueChisel = 2
}

clickable = false;
details_type = RumourDetailsType.None;
details_alpha = 0;
aim_scale = 0;
aim_clicked = false;
aim_x = 0;
aim_y = 0;
aim_frame = 0;

transition = 0;
mouse_clicked = false;
//报纸的调查
researched[0,0] = false;
researched[0,1] = false;
researched[0,2] = false;
//簪子的调查
researched[1,0] = false;
researched[1,1] = false;
researched[1,2] = false;

card_updating = false;
card_obtaining = false;