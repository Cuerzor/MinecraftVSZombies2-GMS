/// @description Insert description here
// You can write your code in this editor

if pausing exit;
if (RumourCrusher.running and (RumourCrusher.choosing_card_left == type or RumourCrusher.choosing_card_right == type)) 
{
	
	rumour_card_operate(type,2)
	if (RumourCrusher.choosing_card_left == type){
		RumourCrusher.choosing_card_left = RumourCrusher.choosing_card_right;
		RumourCrusher.choosing_card_right = noone;
		if (RumourCrusher.choosing_card_left >= 0)
			rumour_card_operate(RumourCrusher.choosing_card_left,1)
	}else {
		RumourCrusher.choosing_card_right = noone;
	}
}

if (clickable)
{
	rumour_card_operate(type,1)
	if (RumourCrusher.choosing_card_left >= 0){
		RumourCrusher.choosing_card_right = type;
	}else{
		RumourCrusher.choosing_card_left = type;
	}
}