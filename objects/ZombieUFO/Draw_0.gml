event_inherited()
var cblend;
cblend=color_mix(blend,image_blend)

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

draw_sprite_ext(sprUFOBall,window_index,x-27,y+17,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
draw_sprite_ext(sprUFOBody,image_index,x,y,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
draw_sprite_ext(sprUFOWindow,window_index,x-27,y-17,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
draw_sprite_ext(sprUFOLight,window_index,x-40,y-16,image_xscale,image_yscale,image_angle,cblend,image_alpha)

shader_reset();

window_index+=1
window_index=window_index mod 5

