event_inherited()
var imga,bodya,heada,LUarma,RUarma,LLarma,RLarma,LUlega,RUlega,LLlega,RLlega,xsc,ysc;
xsc=image_xscale
ysc=image_yscale
imga=image_angle
bodya=imga+body_angle
heada=bodya+head_angle

LUarma=bodya+LUarm_angle
LLarma=LUarma+LLarm_angle

RUarma=bodya+RUarm_angle
RLarma=RUarma+RLarm_angle

LUlega=imga+LUleg_angle
LLlega=LUlega+LLleg_angle

RUlega=imga+RUleg_angle
RLlega=RUlega+RLleg_angle

body_x=x+xsc*lengthdir_x(0,imga)-ysc*lengthdir_y(-legheight,imga)+x_offset
body_y=y+ysc*lengthdir_x(-legheight,imga)+xsc*lengthdir_y(0,imga)

head_x=body_x+xsc*lengthdir_x(2,bodya)-ysc*lengthdir_y(-61,bodya)
head_y=body_y+ysc*lengthdir_x(-61,bodya)+xsc*lengthdir_y(2,bodya)

eye_x=head_x+xsc*lengthdir_x(-24,heada)-ysc*lengthdir_y(-26,heada)
eye_y=head_y+ysc*lengthdir_x(-26,heada)+xsc*lengthdir_y(-24,heada)


LUarm_x=body_x+xsc*lengthdir_x(14,bodya)-ysc*lengthdir_y(-54,bodya)
LUarm_y=body_y+ysc*lengthdir_x(-54,bodya)+xsc*lengthdir_y(14,bodya)

RUarm_x=body_x+xsc*lengthdir_x(-8,bodya)-ysc*lengthdir_y(-60,bodya)
RUarm_y=body_y+ysc*lengthdir_x(-60,bodya)+xsc*lengthdir_y(-8,bodya)

LLarm_x=LUarm_x+xsc*lengthdir_x(-35,LUarma)
LLarm_y=LUarm_y+xsc*lengthdir_y(-35,LUarma)

RLarm_x=RUarm_x+xsc*lengthdir_x(-35,RUarma)
RLarm_y=RUarm_y+xsc*lengthdir_y(-35,RUarma)

LUleg_x=body_x+xsc*lengthdir_x(8,imga)-ysc*lengthdir_y(8,imga)
LUleg_y=body_y+ysc*lengthdir_x(8,imga)+xsc*lengthdir_y(8,imga)

LLleg_x=LUleg_x-ysc*lengthdir_y(45,LUlega)
LLleg_y=LUleg_y+ysc*lengthdir_x(45,LUlega)

RUleg_x=body_x+xsc*lengthdir_x(0,imga)
RUleg_y=body_y+xsc*lengthdir_y(0,imga)

RLleg_x=RUleg_x-ysc*lengthdir_y(45,RUlega)
RLleg_y=RUleg_y+ysc*lengthdir_x(45,RUlega)




var imga,bodya,heada,LUarma,LLarma,RUarma,RLarma,LUlega,LLlega,RUlega,RLlega;
imga=image_angle
bodya=imga+body_angle
heada=bodya+head_angle

LUarma=bodya+LUarm_angle
LLarma=LUarma+LLarm_angle

RUarma=bodya+RUarm_angle
RLarma=RUarma+RLarm_angle

LUlega=imga+LUleg_angle
LLlega=LUlega+LLleg_angle

RUlega=imga+RUleg_angle
RLlega=RUlega+RLleg_angle

shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);
//Right
    //arms
        //Lower
        draw_sprite_ext(RLarm_sprite,image_index,RLarm_x,RLarm_y,image_xscale,image_yscale,RLarma,image_blend,image_alpha)
        //Upper
        draw_sprite_ext(sprFrankUpperArm,image_index,RUarm_x,RUarm_y,image_xscale,image_yscale,RUarma,image_blend,image_alpha)

    //Legs
        //Lower
        draw_sprite_ext(sprFrankLowerLeg,image_index,RLleg_x,RLleg_y,image_xscale,image_yscale,RLlega,image_blend,image_alpha)
        //Upper
        draw_sprite_ext(sprFrankUpperLeg,image_index,RUleg_x,RUleg_y,image_xscale,image_yscale,RUlega,image_blend,image_alpha)
//left
    //legs
        //Lower
        draw_sprite_ext(sprFrankLowerLeg,image_index,LLleg_x,LLleg_y,image_xscale,image_yscale,LLlega,image_blend,image_alpha)
        //Upper
        draw_sprite_ext(sprFrankUpperLeg,image_index,LUleg_x,LUleg_y,image_xscale,image_yscale,LUlega,image_blend,image_alpha)
    
        
//Body
draw_sprite_ext(sprFrankBody,image_index,body_x,body_y,image_xscale,image_yscale,bodya,image_blend,image_alpha)
if haveHead=1{

	//Head
	draw_sprite_ext(sprFrankHead,image_index,head_x,head_y,image_xscale,image_yscale,heada,image_blend,image_alpha)

	if eyelight 
		draw_sprite_ext(sprFrankEyelight,image_index,eye_x,eye_y,image_xscale,image_yscale,heada,image_blend,image_alpha)
}

        
//Left 
    //arms
        //Lower
        draw_sprite_ext(sprFrankLowerArm,image_index,LLarm_x,LLarm_y,image_xscale,image_yscale,LLarma,image_blend,image_alpha)
        //Upper
        draw_sprite_ext(sprFrankUpperArm,image_index,LUarm_x,LUarm_y,image_xscale,image_yscale,LUarma,image_blend,image_alpha)

shader_reset();
