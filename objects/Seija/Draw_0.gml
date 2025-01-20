var imga,bodya,heada,skirta,LUarma,RUarma,LLarma,RLarma,LUlega,LLlega,RUlega,RLlega,xsc,ysc,f;
xsc=image_xscale
ysc=image_yscale
f= (sign(xsc)== sign(ysc))*2-1
imga=image_angle*f
bodya=imga+body_angle*f
heada=bodya+head_angle*f
skirta=bodya+skirt_angle*f

LUarma=bodya+LUarm_angle*f
LLarma=LUarma+LLarm_angle*f
RUarma=bodya+RUarm_angle*f
RLarma=RUarma+RLarm_angle*f

LUlega=imga+LUleg_angle*f
LLlega=LUlega+LLleg_angle*f
RUlega=imga+RUleg_angle*f
RLlega=RUlega+RLleg_angle*f

leg_height = max(rotary_y(5,27,LUlega,xsc,ysc)+rotary_y(5,27,LLlega,xsc,ysc),rotary_y(5,27,RUlega,xsc,ysc)+rotary_y(5,27,RLlega,xsc,ysc),0)

var head_x,body_x,skirt_x,LUarm_x,RUarm_x,LLarm_x,RLarm_x,LUleg_x,LLleg_x,RUleg_x,RLleg_x,
    head_y,body_y,skirt_y,LUarm_y,RUarm_y,LLarm_y,RLarm_y,LUleg_y,LLleg_y,RUleg_y,RLleg_y;
	
	//if dead{
	//	body_x=x+rotary_y(0,45,imga,xsc,ysc)+rotary_x(1,-27,imga,xsc,ysc)
	//	body_y=y+rotary_y(0,45,imga,xsc,ysc)+rotary_y(1,-27,imga,xsc,ysc)
	//}else{
		body_x=x+rotary_x(1,18,imga,xsc,ysc)
		body_y=y+rotary_y(1,18,imga,xsc,ysc)-15
	//}

	head_x=body_x+rotary_x(-1,-18,bodya,xsc,ysc)
	head_y=body_y+rotary_y(-1,-18,bodya,xsc,ysc)

	skirt_x=body_x+rotary_x(0,0,bodya,xsc,ysc)
	skirt_y=body_y+rotary_y(0,0,bodya,xsc,ysc)

	LUarm_x=body_x+rotary_x(/*-7*/alternation,-16,bodya,xsc,ysc)
	LUarm_y=body_y+rotary_y(/*-7*/alternation,-16,bodya,xsc,ysc)
	RUarm_x=body_x+rotary_x(/*7*/-alternation,-16,bodya,xsc,ysc)
	RUarm_y=body_y+rotary_y(/*7*/-alternation,-16,bodya,xsc,ysc)
	LLarm_x=LUarm_x+rotary_x(0,10,LUarma,xsc,ysc)
	LLarm_y=LUarm_y+rotary_y(0,10,LUarma,xsc,ysc)
	RLarm_x=RUarm_x+rotary_x(0,10,RUarma,xsc,ysc)
	RLarm_y=RUarm_y+rotary_y(0,10,RUarma,xsc,ysc)


	LUleg_x=body_x+rotary_x(/*-3*/alternation/7*3,7,bodya,xsc,ysc)
	LUleg_y=body_y+rotary_y(/*-3*/alternation/7*3,7,bodya,xsc,ysc)
	RUleg_x=body_x+rotary_x(/*3*/-alternation/7*3,7,bodya,xsc,ysc)
	RUleg_y=body_y+rotary_y(/*3*/-alternation/7*3,7,bodya,xsc,ysc)
	LLleg_x=LUleg_x+rotary_x(0,19,LUlega,xsc,ysc)
	LLleg_y=LUleg_y+rotary_y(0,19,LUlega,xsc,ysc)
	RLleg_x=RUleg_x+rotary_x(0,19,RUlega,xsc,ysc)
	RLleg_y=RUleg_y+rotary_y(0,19,RUlega,xsc,ysc)
	
shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);
	
if !body_back{


	//Right Arm
	draw_sprite_ext(sprSeijaUpperArm,0,RUarm_x,RUarm_y,image_xscale,image_yscale,RUarma,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaRightLowerArm,0,RLarm_x,RLarm_y,image_xscale,image_yscale,RLarma,image_blend,image_alpha)

	//Legs
	draw_sprite_ext(sprSeijaUpperLeg,0,RUleg_x,RUleg_y,image_xscale,image_yscale,RUlega,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaLowerLeg,0,RLleg_x,RLleg_y,image_xscale,image_yscale,RLlega,image_blend,image_alpha)

	draw_sprite_ext(sprSeijaUpperLeg,0,LUleg_x,LUleg_y,image_xscale,image_yscale,LUlega,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaLowerLeg,0,LLleg_x,LLleg_y,image_xscale,image_yscale,LLlega,image_blend,image_alpha)
	//Head
	draw_sprite_ext(sprSeijaHead,head_index,head_x,head_y,image_xscale,image_yscale,heada,image_blend,image_alpha)
	//Body
	draw_sprite_ext(sprSeijaSkirt,0,skirt_x,skirt_y,skirt_xscale,skirt_yscale,skirta,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaBody,0,body_x,body_y,image_xscale,image_yscale,bodya,image_blend,image_alpha)
	//Left Arm
	draw_sprite_ext(sprSeijaUpperArm,0,LUarm_x,LUarm_y,image_xscale,image_yscale,LUarma,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaLowerArm,0,LLarm_x,LLarm_y,image_xscale,image_yscale,LLarma,image_blend,image_alpha)
}else{

	
	
	//Right Arm
	draw_sprite_ext(sprSeijaUpperArm,0,RUarm_x,RUarm_y,image_xscale,image_yscale,RUarma,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaRightLowerArm,0,RLarm_x,RLarm_y,image_xscale,image_yscale,RLarma,image_blend,image_alpha)

	//Legs
	draw_sprite_ext(sprSeijaUpperLeg,0,RUleg_x,RUleg_y,image_xscale,image_yscale,RUlega,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaLowerLeg,0,RLleg_x,RLleg_y,image_xscale,image_yscale,RLlega,image_blend,image_alpha)

	draw_sprite_ext(sprSeijaUpperLeg,0,LUleg_x,LUleg_y,image_xscale,image_yscale,LUlega,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaLowerLeg,0,LLleg_x,LLleg_y,image_xscale,image_yscale,LLlega,image_blend,image_alpha)
	//Head
	draw_sprite_ext(sprSeijaHead,head_index,head_x,head_y,image_xscale,image_yscale,heada,image_blend,image_alpha)
	//Body
	draw_sprite_ext(sprSeijaSkirt,0,skirt_x,skirt_y,skirt_xscale,skirt_yscale,skirta,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaBody,1,body_x,body_y,image_xscale,image_yscale,bodya,image_blend,image_alpha)
	//Left Arm
	draw_sprite_ext(sprSeijaUpperArm,0,LUarm_x,LUarm_y,image_xscale,image_yscale,LUarma,image_blend,image_alpha)
	draw_sprite_ext(sprSeijaLowerArm,0,LLarm_x,LLarm_y,image_xscale,image_yscale,LLarma,image_blend,image_alpha)
}

draw_set_color(c_white)


shader_reset();
