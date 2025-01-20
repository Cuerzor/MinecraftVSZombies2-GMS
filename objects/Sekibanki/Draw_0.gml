var imga,bodya,heada,skirta,LUarma,RUarma,LLarma,RLarma,Lcapea,Rcapea,LcapeTa,RcapeTa,LUlega,LLlega,RUlega,RLlega,Rfoota,Lfoota,xsc,ysc;
xsc=image_xscale
ysc=image_yscale
imga=image_angle
bodya=imga+body_angle
heada=bodya+head_angle
skirta=bodya+skirt_angle

LUarma=bodya+LUarm_angle
LLarma=LUarma+LLarm_angle
RUarma=bodya+RUarm_angle
RLarma=RUarma+RLarm_angle
LcapeTa=bodya+LcapeT_angle
RcapeTa=bodya+RcapeT_angle
Lcapea=bodya+Lcape_angle
Rcapea=bodya+Rcape_angle

LUlega=bodya+LUleg_angle
LLlega=LUlega+LLleg_angle
RUlega=bodya+RUleg_angle
RLlega=RUlega+RLleg_angle
Rfoota=RLlega+Rfoot_angle
Lfoota=LLlega+Lfoot_angle

var leg_height;
leg_height = max(rotary_y(5,22.5,LUlega,xsc,ysc)+rotary_y(5,22.5,LLlega,xsc,ysc),rotary_y(5,22.5,RUlega,xsc,ysc)+rotary_y(5,22.5,RLlega,xsc,ysc),0)

var body_x,skirt_x,LUarm_x,RUarm_x,LLarm_x,RLarm_x,Lcape_x,Rcape_x,LcapeT_x,RcapeT_x,LUleg_x,LLleg_x,RUleg_x,RLleg_x,Lfoot_x,Rfoot_x,
    body_y,skirt_y,LUarm_y,RUarm_y,LLarm_y,RLarm_y,Lcape_y,Rcape_y,LcapeT_y,RcapeT_y,LUleg_y,LLleg_y,RUleg_y,RLleg_y,Lfoot_y,Rfoot_y;

body_x=x+rotary_x(0,-leg_height,imga,xsc,ysc)
body_y=y+rotary_y(0,-leg_height,imga,xsc,ysc)

head_x=body_x+rotary_x(0,-21,bodya,xsc,ysc)
head_y=body_y+rotary_y(0,-21,bodya,xsc,ysc)

skirt_x=body_x+rotary_x(0,0,bodya,xsc,ysc)
skirt_y=body_y+rotary_y(0,0,bodya,xsc,ysc)

LUarm_x=body_x+rotary_x(8,-18,bodya,xsc,ysc)
LUarm_y=body_y+rotary_y(8,-18,bodya,xsc,ysc)
LLarm_x=LUarm_x+rotary_x(0,10,LUarma,xsc,ysc)
LLarm_y=LUarm_y+rotary_y(0,10,LUarma,xsc,ysc)
RUarm_x=body_x+rotary_x(-8,-18,bodya,xsc,ysc)
RUarm_y=body_y+rotary_y(-8,-18,bodya,xsc,ysc)
RLarm_x=RUarm_x+rotary_x(0,10,RUarma,xsc,ysc)
RLarm_y=RUarm_y+rotary_y(0,10,RUarma,xsc,ysc)
LcapeT_x=body_x+rotary_x(0,-24,bodya,xsc,ysc)
LcapeT_y=body_y+rotary_y(0,-24,bodya,xsc,ysc)
RcapeT_x=body_x+rotary_x(-7,-24,bodya,xsc,ysc)
RcapeT_y=body_y+rotary_y(-7,-24,bodya,xsc,ysc)
Lcape_x=LcapeT_x+rotary_x(9,6,LcapeTa,xsc,ysc)
Lcape_y=LcapeT_y+rotary_y(9,6,LcapeTa,xsc,ysc)
Rcape_x=RcapeT_x+rotary_x(-4,5,RcapeTa,xsc,ysc)
Rcape_y=RcapeT_y+rotary_y(-4,5,RcapeTa,xsc,ysc)


LUleg_x=body_x+rotary_x(5,3,bodya,xsc,ysc)
LUleg_y=body_y+rotary_y(5,3,bodya,xsc,ysc)
LLleg_x=LUleg_x+rotary_x(0,19,LUlega,xsc,ysc)
LLleg_y=LUleg_y+rotary_y(0,19,LUlega,xsc,ysc)
RUleg_x=body_x+rotary_x(-3,3,bodya,xsc,ysc)
RUleg_y=body_y+rotary_y(-3,3,bodya,xsc,ysc)
RLleg_x=RUleg_x+rotary_x(0,19,RUlega,xsc,ysc)
RLleg_y=RUleg_y+rotary_y(0,19,RUlega,xsc,ysc)
Lfoot_x=LLleg_x+rotary_x(0,15,LLlega,xsc,ysc)
Lfoot_y=LLleg_y+rotary_y(0,15,LLlega,xsc,ysc)
Rfoot_x=RLleg_x+rotary_x(0,15,RLlega,xsc,ysc)
Rfoot_y=RLleg_y+rotary_y(0,15,RLlega,xsc,ysc)

shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);

//Cape Back
draw_set_color(c_white)
draw_primitive_begin_texture(pr_trianglestrip,sprite_get_texture(sprSekibankiCapeBackTile,0))
draw_vertex_texture(RcapeT_x,RcapeT_y,0,0)
draw_vertex_texture(Rcape_x+rotary_x(0,26,Rcapea,xsc,ysc),Rcape_y+rotary_y(0,26,Rcapea,xsc,ysc),0,1)
draw_vertex_texture(Lcape_x+rotary_x(0,26,Lcapea,xsc,ysc),Lcape_y+rotary_y(0,26,Lcapea,xsc,ysc),1,1)
draw_vertex_texture(LcapeT_x,LcapeT_y,1,0)
draw_primitive_end()

//Right Arm
draw_sprite_ext(sprSekibankiUpperArm,image_index,RUarm_x,RUarm_y,image_xscale,image_yscale,RUarma,image_blend,image_alpha)
draw_sprite_ext(sprSekibankiLowerArm,image_index,RLarm_x,RLarm_y,image_xscale,image_yscale,RLarma,image_blend,image_alpha)
draw_sprite_ext(sprSekibankiRightCapeCoverTop,image_index,RcapeT_x,RcapeT_y,image_xscale,image_yscale,RcapeTa,image_blend,image_alpha)
draw_sprite_ext(sprSekibankiRightCapeCover,image_index,Rcape_x,Rcape_y,image_xscale,image_yscale,Rcapea,image_blend,image_alpha)
//Legs
if right_leg_first == 0{
    draw_sprite_ext(sprSekibankiUpperLeg,image_index,RUleg_x,RUleg_y,image_xscale,image_yscale,RUlega,image_blend,image_alpha)
    draw_sprite_ext(sprSekibankiLowerLeg,image_index,RLleg_x,RLleg_y,image_xscale,image_yscale,RLlega,image_blend,image_alpha)
    draw_sprite_ext(sprSekibankiFoot,image_index,Rfoot_x,Rfoot_y,image_xscale,image_yscale,Rfoota,image_blend,image_alpha)
}

draw_sprite_ext(sprSekibankiUpperLeg,image_index,LUleg_x,LUleg_y,image_xscale,image_yscale,LUlega,image_blend,image_alpha)
    draw_sprite_ext(sprSekibankiLowerLeg,image_index,LLleg_x,LLleg_y,image_xscale,image_yscale,LLlega,image_blend,image_alpha)
    draw_sprite_ext(sprSekibankiFoot,image_index,Lfoot_x,Lfoot_y,image_xscale,image_yscale,Lfoota,image_blend,image_alpha)

if right_leg_first == 1{
    draw_sprite_ext(sprSekibankiUpperLeg,image_index,RUleg_x,RUleg_y,image_xscale,image_yscale,RUlega,image_blend,image_alpha)
    draw_sprite_ext(sprSekibankiLowerLeg,image_index,RLleg_x,RLleg_y,image_xscale,image_yscale,RLlega,image_blend,image_alpha)
    draw_sprite_ext(sprSekibankiFoot,image_index,Rfoot_x,Rfoot_y,image_xscale,image_yscale,Rfoota,image_blend,image_alpha)
}
//Head
if have_head == 1 draw_sprite_ext(sprSekibankiHead,0,head_x,head_y,image_xscale,image_yscale,heada,image_blend,image_alpha)
//Body
draw_sprite_ext(sprSekibankiBody,image_index,body_x,body_y,image_xscale,image_yscale,bodya,image_blend,image_alpha)
draw_sprite_ext(sprSekibankiSkirt,image_index,skirt_x,skirt_y,skirt_xscale,skirt_yscale,skirta,image_blend,image_alpha)
//Hair
if have_head == 1 draw_sprite_ext(sprSekibankiHair,0,head_x,head_y,image_xscale,image_yscale,heada,image_blend,image_alpha)
//Left Arm
draw_sprite_ext(sprSekibankiUpperArm,image_index,LUarm_x,LUarm_y,image_xscale,image_yscale,LUarma,image_blend,image_alpha)
draw_sprite_ext(sprSekibankiLowerArm,image_index,LLarm_x,LLarm_y,image_xscale,image_yscale,LLarma,image_blend,image_alpha)
draw_sprite_ext(sprSekibankiLeftCapeCoverTop,image_index,LcapeT_x,LcapeT_y,image_xscale,image_yscale,LcapeTa,image_blend,image_alpha)
draw_sprite_ext(sprSekibankiLeftCapeCover,image_index,Lcape_x,Lcape_y,image_xscale,image_yscale,Lcapea,image_blend,image_alpha)

//Cape
if (Lcape_angle<0){
    draw_set_color(image_blend)
    draw_primitive_begin_texture(pr_trianglestrip,sprite_get_texture(sprSekibankiCapeBackTile,1))
    draw_vertex_texture(Lcape_x,Lcape_y,0,0)
    draw_vertex_texture(Lcape_x+rotary_x(0,26,Lcapea,xsc,ysc),Lcape_y+rotary_y(0,26,Lcapea,xsc,ysc),0,1)
    draw_vertex_texture(Lcape_x+rotary_x(0,26,bodya,xsc,ysc),Lcape_y+rotary_y(0,26,bodya,xsc,ysc),1,1)
    draw_vertex_texture(Lcape_x,Lcape_y,1,0)
    draw_primitive_end()
}
draw_set_color(c_white)

shader_reset();