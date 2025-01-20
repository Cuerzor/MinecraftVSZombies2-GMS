var f,imga,heada,xsc,ysc;

xsc=image_xscale
ysc=image_yscale

f = sign(xsc)*sign(ysc);
imga= image_angle*f
heada= imga+head_angle*f

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprDullahanHead,0,x,y,image_xscale,image_yscale,heada,image_blend,image_alpha)

shader_reset();

event_inherited()