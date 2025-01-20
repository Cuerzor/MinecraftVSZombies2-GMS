/// @param place
/// @param order
var time = argument0*100,
	order = argument1,
	str = string_zerofill(string(time + order),4);
	
return ds_map_find_value(DialogsStore, str);