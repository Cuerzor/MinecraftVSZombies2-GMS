/// @param animator
var animator = argument0;
with (WeaponChess)
{
	if (instance_exists(animator.inserted_animator))
	{
		animator.inserted_animator.playing = true;
	}
	else
	{
		if (ds_queue_empty(animation_queue))
		{
			playing_animator = noone;
		}
		else
		{
			var anim = ds_queue_dequeue(animation_queue)
			if (anim == undefined)
				anim = noone;
			playing_animator = anim;
			if (instance_exists(playing_animator))
			{
				playing_animator.playing = true;
			}
		}
	}
	
}