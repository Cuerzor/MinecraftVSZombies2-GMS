pausable = 1
pausing = 0
position_init(y+32,0);

partSystem = noone;
partSystem = ps_create(partSystem ,depth-1);
party = !global.OwnParty
row=get_row(z)

shadow_init(1,1,1,x,ground)

image_speed=0;
zombie_speed = 0;
zombie_index = 0;

with (Weapon)
{ 
	if row=other.row and x>other.x-34 and x<other.x+36 
		instance_destroy()
}
roomPlace=-4
