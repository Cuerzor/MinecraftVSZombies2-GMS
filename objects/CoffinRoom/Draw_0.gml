shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);

if height < 0 
    draw_sprite_part(sprite_index,image_index,0,0,sprite_width,109+height,x-24,y-109)
else
    draw_self()

if height<0 draw_sprite(sprDirtGround,5,x,ground-24)

shader_reset()