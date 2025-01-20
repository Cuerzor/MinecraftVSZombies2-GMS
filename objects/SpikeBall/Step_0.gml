event_inherited();

if pausing exit;


row=get_row(z)
image_angle+=10
//-4/5*sqr(g-10)+80
depth = -z-6
if height<=0 {
    with instance_create_depth(x,ground,depth,GiantNeedle){
        position_init(other.z,0)
        party=other.party
    }
    instance_destroy()
}


flytime+=1
height=-156.8*sqr(flytime/10)+400*(flytime/10)
position_set(1,0)

