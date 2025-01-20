PartSurface=sur_create(PartSurface,room_width,room_height)
event_inherited()
if pausing exit;

image_angle-=4*xspeed

hoffset = -sprite_height/2

if aboveWater {


    if height < 0 {
        fallSpeed -= 1;
        fallSpeed *= 0.85;
        fallSpeed += 4*min(sprite_height*image_yscale,-height)/(sprite_height*image_yscale);
		position_set_speed(xspeed*0.98,yspeed*0.98,zspeed*0.98)
    }
        
    if height - fallSpeed >= 0  and height < 0{
            
            var water;
            water=part_emitter_create(partSystem)
            part_emitter_region(partSystem,water,other.x,other.x,other.ground - other.height,other.ground - other.height,ps_shape_ellipse,ps_distr_linear)
            part_type_life(global.partDotOutlineGravity,15,15)
            part_type_gravity(global.partDotOutlineGravity,0.5,270)
            part_type_speed(global.partDotOutlineGravity,10,20,0,0)
            part_type_color1(global.partDotOutlineGravity,c_aqua)
            part_type_direction(global.partDotOutlineGravity,60,120,0,5)
            part_emitter_burst(partSystem,water,global.partDotOutlineGravity,50)
            part_emitter_destroy(partSystem,water)
            audio_play_sound(sndSplash,10,0)
    }
}
if height<=0{
if get_eheight(x+1,z)>get_eheight(x,z){
    xspeed-=get_eheight(x+1,z)-get_eheight(x,z)
}
else if get_eheight(x-1,z)>get_eheight(x,z){
    xspeed+=get_eheight(x-1,z)-get_eheight(x,z)
}
}



