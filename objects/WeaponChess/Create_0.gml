playing = 0;
animation_playing = false;
animation_queue = ds_queue_create()
playing_animator = noone;
time = 1;
row_count = 5;

shake_time = 0;
shake_size = 0;

pausing = 0;
pointable = false;
game_over = false;
victory = true;
game_over_timer = 0;
show_game_over_screen = false;
game_over_screen_scale = 0;

rewarded = false;
reward_queue = ds_queue_create();
enum ChessRewardType
{
	None = 0,
	Necrotombstone = 1
}
showing_reward = ChessRewardType.None;
reward_scale = 0;
exiting = false;

unable_advice = ChessAdvice.Unknown;
advice_timer = 0;


enum ChessPointingType
{
	None,
	Familiar,
	Spell,
	Attack,
	HeroPower
}

enum ChessCardType
{
	None,
	Familiar,
	Spell,
	Weapon
}
pointing_from_type = ChessPointingType.None;
pointing_from = noone;
pointing_type = ChessPointingType.None;
pointing_clear = 0;
operable = 1;
slow_timer = 0;

turns = 0;
enum ChessSide
{
	Left = false,
	Right = true
}

current_side = choose(ChessSide.Left,ChessSide.Right);
display_current_side = current_side;
own_side = ChessSide.Left;

//current_side = ChessSide.Left;


show_tooltip_time = 30;

familiar_surface_list = ds_list_create()
hero_surface_list = ds_list_create()

animation_speed = 1;

arrow_line_offset = 0;
energy[current_side] = 50;
energy[!current_side] = 100;
//energy[current_side] = 9990;
//energy[!current_side] = 9990;

discount_list = ds_list_create();

display_energy[current_side] = energy[current_side];
display_energy[!current_side] = energy[!current_side];

previous_display_energy[current_side] = display_energy[current_side];
previous_display_energy[!current_side] = display_energy[!current_side];

energy_scale_a[current_side] = 3*pi;
energy_scale_a[!current_side] = 3*pi;

used_cards_count[current_side] = 0;
used_cards_count[!current_side] = 0;
fatigue_limit = 50;
//used_cards_count[current_side] = 47;
//used_cards_count[!current_side] = 47;

display_used_cards_count[current_side] = used_cards_count[current_side];
display_used_cards_count[!current_side] = used_cards_count[!current_side];

showing_tooltip = false;
tooltip_scale = 1;
showing_obj = noone;
showing_affix = false;
affix_alpha = 0;

max_card_number_in_hand = 20
for (var i = 0;i<max_card_number_in_hand;i++)
{
	for (var card_side = 0; card_side <= 1; card_side ++)
	{
		chess_card_type[card_side,i] = ChessType.None;
		chess_card_load_progress[card_side,i] =0;
	
		chess_card_buffed_attack[card_side,i] = 0;
		chess_card_buffed_health[card_side,i] = 0;
		chess_card_buffed_price[card_side,i] = 0;
		chess_card_buffed_load_time[card_side,i] = 0;
		chess_card_command[card_side,i] = 0;
		/*chess_card_original_price = 0;
		chess_card_base_attack = 0;
		chess_card_base_health = 0;
		chess_card_base_load_time = 0;
		chess_card_price=0
		chess_card_attack = 0;
		chess_card_weapon_health = 0;
		chess_card_load_time = 0;*/
	}
}
chess_card_type[own_side,0] = ChessType.Dispenser;
chess_card_type[own_side,1] = ChessType.Obsidian;
chess_card_type[own_side,2] = ChessType.MineTNT;
chess_card_type[own_side,3] = ChessType.SmallDispenser;
chess_card_type[own_side,4] = ChessType.MoonlightSensor;
chess_card_type[own_side,5] = ChessType.Glowstone;
chess_card_type[own_side,6] = ChessType.Impiston;
chess_card_type[own_side,7] = ChessType.TNT;
chess_card_type[own_side,8] = ChessType.Drivenser;
chess_card_type[own_side,9] = ChessType.Devourer;
chess_card_create(48*1,72*0,0)
chess_card_create(48*2,72*0,1)
chess_card_create(48*3,72*0,2)
chess_card_create(48*4,72*0,3)
chess_card_create(48*5,72*0,4)
chess_card_create(48*6,72*0,5)
chess_card_create(48*7,72*0,6)
chess_card_create(48*8,72*0,7)
chess_card_create(48*9,72*0,8)
chess_card_create(48*10,72*0,9)

chess_card_type[!own_side,0] = ChessType.Dispenser;
chess_card_type[!own_side,1] = ChessType.Obsidian;
chess_card_type[!own_side,2] = ChessType.MineTNT;
chess_card_type[!own_side,3] = ChessType.SmallDispenser;
chess_card_type[!own_side,4] = ChessType.MoonlightSensor;
chess_card_type[!own_side,5] = ChessType.Glowstone;
chess_card_type[!own_side,6] = ChessType.Impiston;
chess_card_type[!own_side,7] = ChessType.TNT;
chess_card_type[!own_side,8] = ChessType.Drivenser;
chess_card_type[!own_side,9] = ChessType.Devourer;

placing_tip_x = 0;
placing_tip_y = 0;
placing_tip_type = ChessType.None;
placing_tip_cost = 0;
placing_tip_attack = 0;
placing_tip_attack_mode = ChessAttackMode.None;
placing_tip_health = 0;

var hero = hero_create(own_side,ChessHeroType.SteveUnknown);
hero_image_create(hero)
hero_power_image_create(hero_power_create(ChessHeroPowerType.IronPickaxe,hero))
var hero = hero_create(!own_side,ChessHeroType.Villager);
hero_image_create(hero)
hero_power_image_create(hero_power_create(ChessHeroPowerType.Knowledge,hero))
chess_cards_update()

with (HeroImage)
{
	if (side == WeaponChess.own_side)
	{
		x = 400-160
	}
	else
	{
		x = 400+160
	}
	debuted = false;
}


level = 1;
instance_create_depth(600,0,-780,Button4)

if (global.level == 4.06 and get_next_level(4) <= 6)
{
	timeline_running = false;
	Character.villager = 1;
	character_start(4,6,0)
}
else
{
	timeline_running = true;
}
timeline_index = tlChessStart;
black_alpha = 0;
hero_name_alpha = 0;


var text = strEndTurn;
if current_side != own_side text = strOpponentTurn;
button_create(400-100,600,Button3,id,-780,17,text,0,0)