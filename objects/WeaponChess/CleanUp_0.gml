/// @description Insert description here
// You can write your code in this editor
if (ds_exists(animation_queue, ds_type_queue))
{
	ds_queue_destroy(animation_queue);
}

if (ds_exists(reward_queue, ds_type_queue))
{
	ds_queue_destroy(reward_queue);
}

if (ds_exists(familiar_surface_list, ds_type_list))
{
	for (var i = 0; i < ds_list_size(familiar_surface_list); i++)
	{
		var sur = familiar_surface_list[| i];
		if (surface_exists(sur))
		{
			surface_free(sur);
		}
	}
	ds_list_destroy(familiar_surface_list)
}
if (ds_exists(hero_surface_list, ds_type_list))
{
	for (var i = 0; i < ds_list_size(hero_surface_list); i++)
	{
		var sur = hero_surface_list[| i];
		if (surface_exists(sur))
		{
			surface_free(sur);
		}
	}
	ds_list_destroy(hero_surface_list)
}

if (ds_exists(discount_list, ds_type_list))
{
	ds_list_destroy(discount_list)
}

music_set_volume(1,0);