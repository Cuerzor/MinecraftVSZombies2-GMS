/// @description 碰撞

event_inherited()
if pausing exit;

if (damage_sputter(id, other.id, damage/4, DamageType.Fire))
{
	part_particles_create(partSystem,other.x,y,global.partFire,1)
}
    
if abs(image_xscale)>1/4{
    var i;
    for (i=0;i<=1;i+=1){
		var fb;
        fb=instance_create_depth(x,y,0,FireBall)
        fb.atkrow=row
        with fb position_init(other.z,other.height)
		var bullet_dir;
        if xspeed > 0 
            bullet_dir=30-i*60
        else
            bullet_dir=210-i*60
		fb.xspeed=lengthdir_x(position_get_speed(), bullet_dir)
        fb.zspeed=lengthdir_y(position_get_speed(), bullet_dir)
        fb.image_xscale=image_xscale/2
        fb.image_yscale=image_yscale/2
        fb.row=row
        fb.damage=20*image_yscale
        fb.party = party
    }
}
