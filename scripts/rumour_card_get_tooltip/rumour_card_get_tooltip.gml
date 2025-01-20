/// @param card
/// @param state
/// @param card
/// @param state

var card = argument0,
	state = argument1;
	
var card_string = string_zerofill(string(card), 2),
	state_string = "";

if (state != 0)
{
	state_string = "_" + string_zerofill(string(state), 2)
}

return ds_map_find_value(RumourCardTooltip, card_string + state_string);