depth = 1000-y
if waving{
    image_index+=1/10
    image_index = min(2.5,image_index)
    if image_index<2 alarm[0] = 60
    /*image_angle-=1
    image_angle = max(-10,image_angle)
    if image_angle>-10 alarm[0] = 30*/
}else{
    image_index-=1/10
    image_index = max(0.1,image_index)
    if image_index>1 alarm[0] = 60
    /*image_angle+=1
    image_angle = min(0,image_angle)
    if image_angle<0 alarm[0] = 30*/
    
}
image_alpha = layer_background_get_alpha(layer_background_get_id(layer_get_id("Background")))

surface_set_target(global.shadowSurface)
draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle-120,c_black,image_alpha*0.5)
surface_reset_target()

/* */
/*  */
