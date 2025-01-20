/// @description Insert description here
// You can write your code in this editor
event_inherited()
PartSurface=sur_create(PartSurface,72,56)

surface_set_target(PartSurface)
draw_clear_alpha(c_black,0)

var f,imga,lega,xsc,ysc,heda,ox,oy;

xsc=1
ysc=1
f = sign(xsc)*sign(ysc);
imga= image_angle*f
lega= imga+leg_angle*f
heda= imga+head_angle*f
ox = 36
oy = 56
var ax,ay,la;
    la=90-lega

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

if (!dead){

    
    //Right Legs
    ax=xsc*lengthdir_x(-11,imga)-ysc*lengthdir_y(-23,imga)
    ay=ysc*lengthdir_x(-23,imga)+xsc*lengthdir_y(-11,imga)
    //first
    draw_sprite_ext(sprCaveSpiderLegLong,1,ox+ax,oy+ay,xsc,ysc,la*f+imga,image_blend, image_alpha)
    //Second
    draw_sprite_ext(sprCaveSpiderLegShort,1,ox+ax,oy+ay,xsc,ysc,(4*la+562.5)/11*f+imga,image_blend, image_alpha)
    //Third
    draw_sprite_ext(sprCaveSpiderLegShort,1,ox+ax,oy+ay,xsc,ysc,180-(4*la+562.5)/11*f+imga,image_blend, image_alpha)
    //fourth
    draw_sprite_ext(sprCaveSpiderLegLong,1,ox+ax,oy+ay,xsc,ysc,180-la*f+imga,image_blend, image_alpha)
    
    //a=45 b=67.5
    //a=56 b=71.5
    //a=34 b=63.5
    //y=4*a/11+562.5/11
    
    
    //Body
    ax=xsc*lengthdir_x(-4,imga)-ysc*lengthdir_y(-9,imga)
    ay=ysc*lengthdir_x(-9,imga)+xsc*lengthdir_y(-4,imga)
    draw_sprite_ext(sprCaveSpiderBody,body_index,ox+ax,oy+ay,xsc,ysc,imga,image_blend, image_alpha)
    //Head
    ax=xsc*lengthdir_x(-7,imga)-ysc*lengthdir_y(-21,imga)
    ay=ysc*lengthdir_x(-21,imga)+xsc*lengthdir_y(-7,imga)
    draw_sprite_ext(sprCaveSpiderHead,1,ox+ax,oy+ay,xsc,ysc,heda,image_blend, image_alpha)
    
    //Left Legs
    ax=xsc*lengthdir_x(-3,imga)-ysc*lengthdir_y(-23,imga)
    ay=ysc*lengthdir_x(-23,imga)+xsc*lengthdir_y(-3,imga)
    //first
    draw_sprite_ext(sprCaveSpiderLegLong,1,ox+ax,oy+ay,xsc,ysc,lega,image_blend, image_alpha)
    //Second
    draw_sprite_ext(sprCaveSpiderLegShort,1,ox+ax,oy+ay,xsc,ysc,(4*leg_angle+562.5)/11*f+imga,image_blend, image_alpha)
    //Third
    draw_sprite_ext(sprCaveSpiderLegShort,1,ox+ax,oy+ay,xsc,ysc,180-(4*leg_angle+562.5)/11*f+imga,image_blend, image_alpha)
    //fourth
    draw_sprite_ext(sprCaveSpiderLegLong,1,ox+ax,oy+ay,xsc,ysc,180-leg_angle*f+imga,image_blend, image_alpha)
    
}
else 
	draw_sprite_ext(sprite_index,image_index,ox,oy,xsc,ysc,imga,image_blend,image_alpha)

shader_reset();

surface_reset_target()
