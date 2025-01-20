event_inherited();
if pausing exit;

fade_timer = timer_go(fade_timer);
if (fade_timer <= 0)
{
	fading = true;
}

row = get_row(z);

image_alpha = min(1,image_alpha)

if !fading{
    image_alpha += 1/15
    with Object{
        if party == other.party and x > other.x-120 and x < other.x+120 and point_distance(x,z,other.x,other.z)>40
            and row<= other.row + 1 and row >= other.row - 1 and HP < maxHP{
            HP += 20
            var peFall;
            peFall = part_emitter_create(partSystem);
            part_emitter_region(partSystem,peFall,x-32,x+32,y-32,y+32,ps_shape_ellipse,ps_distr_gaussian)
            part_type_color1(global.partHealthStar,c_lime)
            part_emitter_burst(partSystem,peFall,global.partHealthStar,1)
            part_type_color1(global.partHealthStar,c_white)
            part_emitter_destroy(partSystem,peFall)
        }
    }
}else{
    image_alpha -= 1/15
    if image_alpha <= 0 instance_destroy()
}

