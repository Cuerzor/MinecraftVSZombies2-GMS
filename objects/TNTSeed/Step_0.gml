event_inherited()
if pausing exit;


position_set(1,0)
row=get_row(z)
depth=-z
yspeed-=2

if height<0{
    with instance_position(x,z,Room) {
	    if weaponType=0{
			var a;
			a=instance_create_depth(x+40,y+40,depth,MineTNT)
			a.row=row
			a.roomPlace=id
			a.type=4
			a.drill_out_timer=1
			weaponType=4
			with (a)
			{
				position_init(other.z,0)
			}
	    }
    }
    instance_destroy()

}

