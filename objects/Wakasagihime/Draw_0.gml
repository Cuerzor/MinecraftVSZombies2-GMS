var imga,bodya,heada,Larma,Rarma,tail_a,xsc,ysc;
xsc=image_xscale
ysc=image_yscale
imga=image_angle
bodya=imga+body_angle
taila=imga+tail_angle
heada=bodya+head_angle

Larma=bodya+Larm_angle
Rarma=bodya+Rarm_angle

body_x=x+rotary_x(0,-22,imga,xsc,ysc)
body_y=y+rotary_y(0,-22,imga,xsc,ysc)

tail_x=x+rotary_x(12,-19,imga,xsc,ysc)
tail_y=y+rotary_y(12,-19,imga,xsc,ysc)

head_x=body_x+rotary_x(-19,-22,bodya,xsc,ysc)
head_y=body_y+rotary_y(-19,-22,bodya,xsc,ysc)

Larm_x=body_x+rotary_x(-7,-15,bodya,xsc,ysc)
Larm_y=body_y+rotary_y(-7,-15,bodya,xsc,ysc)

Rarm_x=body_x+rotary_x(-18,-17,bodya,xsc,ysc)
Rarm_y=body_y+rotary_y(-18,-17,bodya,xsc,ysc)




var imga,bodya,heada,Larma,Rarma,tail_a,;
imga=image_angle
bodya=imga+body_angle
taila=imga+tail_angle
heada=bodya+head_angle

Larma=bodya+Larm_angle
Rarma=bodya+Rarm_angle

shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);

//Right Arm
draw_sprite_ext(sprWakasagihimeArm,image_index,Rarm_x,Rarm_y,image_xscale,image_yscale,Rarma,image_blend,image_alpha)
//Tail
draw_sprite_ext(sprWakasagihimeTail,tail_index,tail_x,tail_y,image_xscale,image_yscale,taila,image_blend,image_alpha)     
//Body
draw_sprite_ext(sprWakasagihimeBody,image_index,body_x,body_y,image_xscale,image_yscale,bodya,image_blend,image_alpha)
//Head
draw_sprite_ext(sprWakasagihimeHead,head_index,head_x,head_y,image_xscale,image_yscale,heada,image_blend,image_alpha)


shader_reset();

//Water Gun
var i,left,width,end_x,start_x,gun_length;
start_x = water_x-30
gun_length = water_length-40

for(i=0;i<=gun_length div 32+1;i+=1){
    end_x = start_x-32*i-water_position
    
    if end_x >start_x-gun_length left = 0
    else left = start_x-gun_length - end_x
    
    left = max(0,left)
    left = min(32,left)
    
    width = gun_length
    if i == 0 width = min(gun_length,water_position)
    width = min(32-left,width)
    width = max(width,0)
    
    if end_x <start_x-gun_length
       end_x = start_x-gun_length
    draw_sprite_part(sprWaterGunMiddle,0,left,0,width,20,end_x,y-10-38)
}
draw_sprite_part(sprWaterGunEnd,0,0,0,min(water_length,20),32,water_x-water_length,y-16-38)

shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);
//Left Arm
draw_sprite_ext(sprWakasagihimeArm,image_index,Larm_x,Larm_y,image_xscale,image_yscale,Larma,image_blend,image_alpha)

shader_reset();