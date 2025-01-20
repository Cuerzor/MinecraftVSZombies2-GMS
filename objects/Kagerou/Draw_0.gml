shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);

if !charging{
	var imga,bodya,heada,skirta,LUarma,RUarma,LLarma,RLarma,xsc,ysc;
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


	var head_x,hair_x,body_x,skirt_x,LUarm_x,RUarm_x,LLarm_x,RLarm_x,
	    head_y,hair_y,body_y,skirt_y,LUarm_y,RUarm_y,LLarm_y,RLarm_y,;

	body_x=x+rotary_x(0,-leg_height,imga,xsc,ysc)
	body_y=y+rotary_y(0,-leg_height,imga,xsc,ysc)

	head_x=body_x+rotary_x(0,-20,bodya,xsc,ysc)
	head_y=body_y+rotary_y(0,-20,bodya,xsc,ysc)
	hair_x=head_x+rotary_x(0,-6,bodya,xsc,ysc)
	hair_y=head_y+rotary_y(0,-6,bodya,xsc,ysc)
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

	var larm_index = 0,uarm_index = 0;
	if transform_index >1 larm_index = transform_index-1
	if transform_index >3 uarm_index = transform_index-3

	

	//Hair
	draw_sprite_ext(sprKagerouHair,0,hair_x,hair_y,image_xscale,image_yscale,heada,image_blend,image_alpha)
	//Right Arm
	draw_sprite_ext(sprKagerouUpperArm,uarm_index,RUarm_x,RUarm_y,image_xscale,image_yscale,RUarma,image_blend,image_alpha)
	draw_sprite_ext(sprKagerouLowerArm,larm_index,RLarm_x,RLarm_y,image_xscale,image_yscale,RLarma,image_blend,image_alpha)

	//Body
	draw_sprite_ext(sprKagerouBody,image_index,body_x,body_y,image_xscale,image_yscale,bodya,image_blend,image_alpha)
	draw_sprite_ext(skirt_sprite,transform_index,skirt_x,skirt_y,skirt_xscale,skirt_yscale,skirta,image_blend,image_alpha)
	//Head
	draw_sprite_ext(head_sprite,transform_index,head_x,head_y,image_xscale,image_yscale,heada,image_blend,image_alpha)

	//Left Arm
	draw_sprite_ext(sprKagerouUpperArm,uarm_index,LUarm_x,LUarm_y,image_xscale,image_yscale,LUarma,image_blend,image_alpha)
	draw_sprite_ext(sprKagerouLowerArm,larm_index,LLarm_x,LLarm_y,image_xscale,image_yscale,LLarma,image_blend,image_alpha)

	var vortex_alp;
	vortex_alp = 0
	if transform_index >4 
		vortex_alp = 0.5*transform_index-2;
		
	draw_sprite_ext(sprKagerouVortex,0,x,y-46,image_xscale,image_yscale,image_angle,image_blend,vortex_alp)
}else {
	draw_surface_ext(phantom_sur,0,0,1,1,0,c_white,1)
	surface_free(phantom_sur)
	var dir = point_direction(x,z,charging_x,charging_z)-180;
	draw_sprite_ext(sprChargingKagerou,wolf_index,x,y-46,image_xscale,image_yscale-(dir>90 or dir<-90)*2,dir,image_blend,image_alpha)
}

shader_reset();