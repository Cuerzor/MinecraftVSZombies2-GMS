if (ds_map_exists(DeathMessages, argument0))
{
	ds_map_set(DeathMessages, argument0, ds_map_find_value(DeathMessages, argument0) + argument1);
}
else
{
	ds_map_set(DeathMessages, argument0, argument1);
}