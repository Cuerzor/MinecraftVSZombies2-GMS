depth=-target
if y>target or y>600 {
	instance_destroy()
	var ps;
	ps = part_system_create();
	part_system_depth(ps,depth);
	part_particles_create(ps,x,y,global.partDroplet,3)
	ps_destroy(ps)
}
if LevelMain.pausing {
    speed = 0
}else speed=target/7

