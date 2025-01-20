/// @param side
/// @param value
/// @param is_percent
/// @param familiar_able
/// @param spell_able
/// @param weapon_able
/// @param turns
/// @param infinity
/// @param times

var side = argument0,
	value = argument1,
	is_percent = argument2,
	familiar_able = argument3,
	spell_able = argument4,
	weapon_able = argument5,
	turns = argument6,
	infinity = argument7,
	times = argument8;

with (WeaponChess)
{
	var map = ds_map_create();
	ds_map_add(map, "side", side);
	ds_map_add(map, "value", value);
	ds_map_add(map, "is_percent", is_percent);
	ds_map_add(map, "familiar_able", familiar_able);
	ds_map_add(map, "spell_able", spell_able);
	ds_map_add(map, "weapon_able", weapon_able);
	ds_map_add(map, "turns", turns);
	ds_map_add(map, "infinity", infinity);
	ds_map_add(map, "times", times);
	ds_list_add(discount_list, map);
	ds_list_mark_as_map(discount_list, ds_list_find_index(discount_list, map));
}