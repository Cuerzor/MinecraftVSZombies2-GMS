/// @params depth
/// @params animation
/// @params subject
/// @params object
/// @params value0
/// @params value1

var dep = argument0,
	anim = argument1,
	subject = argument2,
	object = argument3,
	value0 = argument4,
	value1 = argument5;
	
	
var animator = instance_create_depth(0,0,dep,ChessAnimator)
with (animator)
{
	animation = anim;
	self.subject = subject
	self.object = object;
	self.value0 = value0;
	self.value1 = value1;
}
with (WeaponChess)
{
	if (ds_queue_empty(animation_queue) and !instance_exists(playing_animator))
	{
		playing_animator = animator;
	}
	else
	{
		ds_queue_enqueue(animation_queue,animator);
		animator.playing = false;
	}
	
}
return animator;