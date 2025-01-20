VortexSurface = sur_create(VortexSurface,240,240)

if !instance_exists(hopper) 
    angleAcceleration = -1
angleSpeed += angleAcceleration

if angleSpeed < -180 angleSpeed =-180
if angleSpeed > 180 angleSpeed = 180

image_alpha = angleSpeed/30

if !instance_exists(hopper) and angleSpeed <=0 instance_destroy()

image_angle += angleSpeed
image_xscale = size;
image_yscale = size;

if sizeExpanding{
    size += (maxSize -size)/3
}

surface_set_target(VortexSurface){
    draw_clear_alpha(c_black,0)
    draw_sprite_ext(sprite_index,0,120,120,1,1,image_angle,c_white,image_alpha)
}surface_reset_target()

