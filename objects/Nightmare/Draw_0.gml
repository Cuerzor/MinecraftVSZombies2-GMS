event_inherited()

shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);

var i;
for (i = 1;i<=6;i+=1){
    
        if i==1 {
            if pulling_mouse and (LevelMain.difficulty != game_difficulty.Easy) {
                draw_sprite_ext(sprNightmareTentacle,tentacle_index[i],x,y-sprite_height/2,point_distance(x,y-sprite_height/2,mouse_x,mouse_y)/100,
                    image_yscale,point_direction(mouse_x,mouse_y,x,y-sprite_height/2),image_blend,image_alpha)
            }else
            draw_sprite_ext(sprNightmareTentacle,tentacle_index[i],x,y-sprite_height/2,image_xscale,image_yscale,tentacle_angle[i]+i*60,image_blend,image_alpha)
            
        }else if i== 6{
            if HP< maxHP/2 
            draw_sprite_ext(sprNightmareTentacle,tentacle_index[i],x,y-sprite_height/2,point_distance(x,y-sprite_height/2,camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/2)/100,
                image_yscale,point_direction(camera_get_view_x(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/2,x,y-sprite_height/2),image_blend,image_alpha)
            else 
                draw_sprite_ext(sprNightmareTentacle,tentacle_index[i],x,y-sprite_height/2,image_xscale,image_yscale,tentacle_angle[i]+i*60,image_blend,image_alpha)
        }else if i== 3{
            if HP< maxHP/2 
            draw_sprite_ext(sprNightmareTentacle,tentacle_index[i],x,y-sprite_height/2,point_distance(x,y-sprite_height/2,camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/2)/100,
                image_yscale,point_direction(camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0]),camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/2,x,y-sprite_height/2),image_blend,image_alpha)
            else 
                draw_sprite_ext(sprNightmareTentacle,tentacle_index[i],x,y-sprite_height/2,image_xscale,image_yscale,tentacle_angle[i]+i*60,image_blend,image_alpha)
        }else draw_sprite_ext(sprNightmareTentacle,tentacle_index[i],x,y-sprite_height/2,image_xscale,image_yscale,tentacle_angle[i]+i*60,image_blend,image_alpha)
    
}
draw_self()

shader_reset();