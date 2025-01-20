/// @param place
/// @param time
/// @param order
var place = argument0*10000,
	time = argument1*100,
	order = argument2,
	str = string_zerofill(string(place + time + order),6);
	
return ds_map_find_value(DialogsLevel, str);