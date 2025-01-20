var f,imga,lega,xsc,ysc,heda;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
lega= imga+leg_angle*f
heda= imga+head_angle*f
var ax,ay,la;
    la=90-lega

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

if (!dead){

    
    //Right Legs
    ax=xsc*lengthdir_x(-17,imga)-ysc*lengthdir_y(-33,imga)
    ay=ysc*lengthdir_x(-33,imga)+xsc*lengthdir_y(-17,imga)
    //first
    draw_sprite_ext(sprMotherTerrorLegLong,1,x+ax,y+ay,xsc,ysc,la*f+imga,image_blend,image_alpha)
    //Second
    draw_sprite_ext(sprMotherTerrorLegShort,1,x+ax,y+ay,xsc,ysc,(4*la+562.5)/11*f+imga,image_blend,image_alpha)
    //Third
    draw_sprite_ext(sprMotherTerrorLegShort,1,x+ax,y+ay,xsc,ysc,180-(4*la+562.5)/11*f+imga,image_blend,image_alpha)
    //fourth
    draw_sprite_ext(sprMotherTerrorLegLong,1,x+ax,y+ay,xsc,ysc,180-la*f+imga,image_blend,image_alpha)
    
    //a=45 b=67.5
    //a=56 b=71.5
    //a=34 b=63.5
    //y=4*a/11+562.5/11
    
    
    //Body
    draw_sprite_ext(sprMotherTerrorBody,body_index,x,y,xsc,ysc,imga,image_blend,image_alpha)
    //Head
    ax=xsc*lengthdir_x(-9,imga)-ysc*lengthdir_y(-30,imga)
    ay=ysc*lengthdir_x(-30,imga)+xsc*lengthdir_y(-9,imga)
    draw_sprite_ext(sprMotherTerrorHead,1,x+ax,y+ay,xsc,ysc,heda,image_blend,image_alpha)
    
    //Left Legs
    ax=xsc*lengthdir_x(-5,imga)-ysc*lengthdir_y(-33,imga)
    ay=ysc*lengthdir_x(-33,imga)+xsc*lengthdir_y(-5,imga)
    //first
    draw_sprite_ext(sprMotherTerrorLegLong,1,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
    //Second
    draw_sprite_ext(sprMotherTerrorLegShort,1,x+ax,y+ay,xsc,ysc,(4*leg_angle+562.5)/11*f+imga,image_blend,image_alpha)
    //Third
    draw_sprite_ext(sprMotherTerrorLegShort,1,x+ax,y+ay,xsc,ysc,180-(4*leg_angle+562.5)/11*f+imga,image_blend,image_alpha)
    //fourth
    draw_sprite_ext(sprMotherTerrorLegLong,1,x+ax,y+ay,xsc,ysc,180-leg_angle*f+imga,image_blend,image_alpha)
    
}
else 
	draw_self()
	
shader_reset();
	
event_inherited()

