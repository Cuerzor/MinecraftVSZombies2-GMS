if (instance_exists(obj))
{
	type = obj.type;
	used = obj.used;
	base_cost = obj.base_cost;
	buffed_cost = obj.buffed_cost;
	cost = obj.cost;
}
else
{
	instance_destroy()
}