/// @param place
/// @param order
var place = argument0*100,
	order = argument1,
	str = string_zerofill(string(place + order),4);
	
return ds_map_find_value(DialogsPlot, str);