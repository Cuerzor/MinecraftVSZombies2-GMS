if (surface_exists(phantom_sur))
{
	draw_surface_ext(phantom_sur,0,0,1,1,0,c_white,0.5)
}


var xsc,ysc;
xsc = image_xscale;
ysc = image_yscale

shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);

draw_self()

shader_reset();


if (shooting_laser) {
    var laser_width,i,end_size,contact_enemy;
    laser_width = 800
    contact_enemy = noone;
    for (i = 0;i <= 800;i += 3){
        with Object if party != other.party and row == other. row and HP > 0{
            if id == instance_position(other.x+lengthdir_x(i,other.laser_angle),other.y+lengthdir_y(i,other.laser_angle),Object) {
                contact_enemy = id
                if !pausing behurt(10,1,1,0)    
            }
        }
        
        if get_eheight(x+lengthdir_x(i,laser_angle),z) >= Theight - lengthdir_y(i,laser_angle) or instance_exists (contact_enemy){
            laser_width  =i
            break;
        }
    }
    end_size = random_range(0.8,1.2)
    draw_sprite_ext(sprSekibankiLaser,0,x+rotary_x(-6,3,image_angle,xsc,ysc),y+rotary_y(-6,3,image_angle,xsc,ysc),laser_width,1,laser_angle,c_white,1)
    draw_sprite_ext(sprSekibankiLaserEnd,0,x+rotary_x(-6,3,image_angle,xsc,ysc)+lengthdir_x(laser_width,laser_angle),y+rotary_y(-6,3,image_angle,xsc,ysc)+lengthdir_y(laser_width,laser_angle),
        end_size,end_size,0,c_white,1)
    draw_sprite_ext(sprSekibankiLaser,0,x+rotary_x(-1,3,image_angle,xsc,ysc),y+rotary_y(-1,3,image_angle,xsc,ysc),laser_width,1,laser_angle,c_white,1)
    draw_sprite_ext(sprSekibankiLaserEnd,0,x+rotary_x(-1,3,image_angle,xsc,ysc)+lengthdir_x(laser_width,laser_angle),y+rotary_y(-1,3,image_angle,xsc,ysc)+lengthdir_y(laser_width,laser_angle),
        end_size,end_size,0,c_white,1)
}

