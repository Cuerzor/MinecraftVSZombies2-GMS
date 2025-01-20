/// @param place
/// @param time
/// @param order
var place = argument0*100000,
	time = argument1*1000,
	order = argument2,
	str = string_zerofill(string(place + time + order),7);
	
return ds_map_find_value(DialogsCrusher, str);