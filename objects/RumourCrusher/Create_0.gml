enum RumourCardAction
{
	None = 0,
	Show = 1,
	PlaceBack = 2,
	Combine = 3,
	Blown = 4,
	Update = 5
}

enum RumourCardType
{
	None = -4,
	Shady = 0,
	Sekibanki = 1,
	Seija = 2,
	ManOnThrone = 3,
	EmptyThrone = 4,
	SuspiciousStatue = 5,
	SeigaWithChisel = 6,
	SeigaWithoutChisel = 7,
	Chisel = 8,
	NewspaperOfTheif = 9,
	BrokenBeads = 10
}

enum RumourPresentType
{
	None = 0,
	FindOutChiselInNewspaper = 1
}
present_type = RumourPresentType.None;


enum RumourChoiceType
{
	None = 0,
	WitnessOfConflict = 1,
	LeakyWords = 2
}
current_choice = RumourChoiceType.None;
choice_alpha = 0;
choosing_choice = false;
choice_overlay = 0;
choice_count = 3;


game_stage = 0;
switches[0] = false;
switches[1] = false;

researchable = false;
if (global.CrusherLevel > 2)
{
	researchable = true;
}
researching = false;

card_updating = false;
card_update_to = 0;
card_update_fuction = noone;
card_update_fuction_argument = 0;

candle_length = 200;
display_candle_length = 200;
pausing = 0;
running = 0;
for (var i=0;i<=12;i++){
	fire_angle[i] = 0
	fire_xscale[i] = 1
	fire_yscale[i] = 1
}
part_system = part_system_create()
part_system_depth(part_system,depth-1)
choosing_card_left = noone;
choosing_card_right = noone;
card_max_number = 54;
card_have_number = 0;
dialog_type = 0
dialog_timer = 120;
dialog_continue_timer = 0;
dialog_continue_order = 1;
start = 0;
started = 0;
card_float_a = 0;
card_depth_grid = ds_grid_create(2,54);
obtained_card = noone;
last_obtained_card = 0;
card_obtain_fuction = noone;
card_obtain_fuction_argument = 0;


tips_alpha = 0;
tips_text = "";
game_over = false;
final_link = false;
smoke_yoffset = 0;
smoke_alpha = 1;
smoke_xscale = 0;
smoke_yscale = 0;
smoke_angle = 0;
exiting = 0;
for(var i =0;i<card_max_number;i++){
	ds_grid_add(card_depth_grid, 0, i, i);
	ds_grid_add(card_depth_grid, 1, i, 0);
	card_action[i] = 0
	have_card[i]=0
	action_frame[i] = 0
	card_x[i] = 100-i*0.1/2;
	card_y[i] = 100-i*0.1;
	card_original_x[i] = card_x[i];
	card_original_y[i] = card_y[i];
	card_perspective[i] = 1;
	card_original_perspective[i] = card_perspective[i];
	card_xangle[i] = 180;
	card_original_xangle[i] = card_xangle[i];
	card_sprite[i] = -4
	card_state[i] = 0;
	blow_direction[i] = 0;
	card_white_alpha[i] = 0;
	switch (i)
	{
		case RumourCardType.Shady: card_sprite[i] = sprRumourCardShady; break;
		case RumourCardType.Sekibanki: card_sprite[i] = sprRumourCardSekibanki; break;
		case RumourCardType.Seija: card_sprite[i] = sprRumourCardSeija; break;
		case RumourCardType.ManOnThrone: card_sprite[i] = sprRumourCardManOnThrone; break;
		case RumourCardType.EmptyThrone: card_sprite[i] = sprRumourCardEmptyThrone; break;
		case RumourCardType.SuspiciousStatue: card_sprite[i] = sprRumourCardSuspiciousStatue; break;
		case RumourCardType.SeigaWithChisel: card_sprite[i] = sprRumourCardSeigaWithChisel; break;
		case RumourCardType.SeigaWithoutChisel: card_sprite[i] = sprRumourCardSeigaWithoutChisel; break;
		case RumourCardType.Chisel: card_sprite[i] = sprRumourCardChisel; break;
		case RumourCardType.NewspaperOfTheif: card_sprite[i] = sprRumourCardNewspaper; break;
		case RumourCardType.BrokenBeads: card_sprite[i] = sprRumourCardBrokenBeads; break;
	}
}



switch (global.CrusherLevel)
{
	case 1:
		have_card[0] = true;
		have_card[1] = true;
		have_card[2] = true;
		break;
		
	case 2:
		have_card[6] = true;
		have_card[7] = true;
		have_card[8] = true;
		have_card[9] = true;
		break;
}
burning = 1
instance_create_depth(0,0,-710,Shader)
instance_create_depth(600,-40,-780,Button4)
color_screen_set_color(0, c_black);
color_screen_set_alpha(0, 1);
color_screen_set_alpha_speed(0, -1/60);
color_screen_set_time(0, false, 60);
shake = 0
shake_size = 5