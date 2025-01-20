/// @param card
/// @param fuction
/// @param fuction_argument
if (RumourCrusher.have_card[argument0] == false){
	rumour_card_obtain(argument0,argument1,argument2);
	showBubble = false;
}else{
	if (script_exists(argument1))
	{
		script_execute(argument1, argument2);
	}
	return -4;
}