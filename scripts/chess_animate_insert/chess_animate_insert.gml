/// @params inserter
/// @params insert_time
/// @params depth
/// @params animation
/// @params subject
/// @params object
/// @params value0
/// @params value1

var inserter = argument0,
	insert_time = argument1,
	dep = argument2,
	anim = argument3,
	subject = argument4,
	object = argument5,
	value0 = argument6,
	value1 = argument7,
	animator = instance_create_depth(0,0,dep,ChessAnimator)
with (animator)
{
	animation = anim;
	self.subject = subject
	self.object = object;
	self.value0 = value0;
	self.value1 = value1;
	playing = false;
	inserted_animator = inserter;
	self.insert_time = insert_time;
}
return animator;