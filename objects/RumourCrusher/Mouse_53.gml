/// @description 确认获得卡牌
// You can write your code in this editor
if (pausing or researching)exit;

if (card_updating)
{
	if (obtained_card >= 0){
		if (action_frame[obtained_card]) >= 50 {
			rumour_card_operate(obtained_card, RumourCardAction.PlaceBack);
			obtained_card = noone;
			Character.showBubble = true;
			if (script_exists(card_update_fuction))
			{
				script_execute(card_update_fuction, card_update_fuction_argument);
			}
			card_update_to = 0;
			card_updating = false;
			card_update_fuction = noone;
			card_update_fuction_argument = 0;
		}
	}
}
else if (obtained_card >= 0)
{
	if (action_frame[obtained_card]) >= 30 {
		var num = instance_number(RumourCard);
		with (instance_create_depth(-400,0,-821,RumourCard))
		{
			type = other.obtained_card;
			order = num;
			depth += order;
		}
		if (script_exists(card_obtain_fuction))
		{
			script_execute(card_obtain_fuction, card_obtain_fuction_argument);
		}
	}
}