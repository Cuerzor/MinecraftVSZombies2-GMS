var f,imga,lega,lega2,xsc,ysc,i;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
lega= imga+leg_angle*f
lega2= imga-leg_angle*f


shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

var ax,ay;
ax=xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-66,imga)
ay=ysc*lengthdir_x(-66,imga)+xsc*lengthdir_y(10,imga)
draw_sprite_ext(sprSkeletonArm,1,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
ax=xsc*lengthdir_x(11,imga)-ysc*lengthdir_y(-40,imga)
ay=ysc*lengthdir_x(-40,imga)+xsc*lengthdir_y(11,imga)
draw_sprite_ext(sprSkeletonLeg,1,x+ax,y+ay,image_xscale,image_yscale,lega,image_blend,image_alpha)
ax=xsc*lengthdir_x(15,imga)-ysc*lengthdir_y(-36,imga)
ay=ysc*lengthdir_x(-36,imga)+xsc*lengthdir_y(15,imga)
draw_sprite_ext(sprSkeletonLeg,1,x+ax,y+ay,image_xscale,image_yscale,lega2,image_blend,image_alpha)
ax=xsc*lengthdir_x(13,imga)-ysc*lengthdir_y(-33,imga)
ay=ysc*lengthdir_x(-33,imga)+xsc*lengthdir_y(13,imga)
draw_sprite_ext(sprSkeletonBody,body_index,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
ax=xsc*lengthdir_x(13,imga)-ysc*lengthdir_y(-68,imga)
ay=ysc*lengthdir_x(-68,imga)+xsc*lengthdir_y(13,imga)
draw_sprite_ext(sprSkeletonHead,0,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)

draw_set_color(image_blend)
draw_primitive_begin_texture(pr_trianglestrip,sprite_get_texture(sprSkeletonBow,0))
for (i=0;i<=36;i+=1){
    var A,Cx,Cy,R1,R2;
    A=image_angle-90-i*5
    Cx=x+(xsc*lengthdir_x(-14,imga)-ysc*lengthdir_y(-66,imga))
    Cy=y+(ysc*lengthdir_x(-66,imga)+xsc*lengthdir_y(-14,imga))
    Cx+=bow_warp/10*xsc
    Cy+=bow_warp/10*ysc
    
    R1=24+lengthdir_y(8,i*5)
    R2=16+lengthdir_y(5,i*5)
    
    R1=R1*(abs(lengthdir_y(1/5,i*5))+4/5)
    
    R1=R1/(1-abs(lengthdir_y(bow_warp,i*5)/1000))/(1+bow_warp*0.001)
    R2=R2/(1-abs(lengthdir_y(bow_warp,i*5)/1000))/(1+bow_warp*0.001)
    draw_vertex_texture(Cx+xsc*lengthdir_x(R1,A),Cy+ysc*lengthdir_y(R1,A),0,1-i/36)
    draw_vertex_texture(Cx+xsc*lengthdir_x(R2,A),Cy+ysc*lengthdir_y(R2,A),1,1-i/36)
}
draw_primitive_end()

draw_primitive_begin(pr_linestrip)
draw_vertex_texture(Cx+xsc*lengthdir_x(R2,A),Cy+ysc*lengthdir_y(R2,A),0,1-i/36)
draw_vertex_texture(Cx+xsc*lengthdir_x(bow_warp,image_angle),Cy+ysc*lengthdir_y(bow_warp,image_angle),1,1-i/36)
draw_vertex_texture(Cx-xsc*lengthdir_x(R2,A),Cy-ysc*lengthdir_y(R2,A),0,1-i/36)
draw_primitive_end()

if !shooting{
    ax=xsc*lengthdir_x(-30+bow_warp,imga)-ysc*lengthdir_y(-66,imga)
    ay=ysc*lengthdir_x(-66,imga)+xsc*lengthdir_y(-30+bow_warp,imga)
    draw_sprite_ext(sprArrow,1,x+ax,y+ay,-image_xscale,image_yscale,imga,image_blend,image_alpha)
}

ax=xsc*lengthdir_x(14,imga)-ysc*lengthdir_y(-62,imga)
ay=ysc*lengthdir_x(-62,imga)+xsc*lengthdir_y(14,imga)
draw_sprite_ext(sprSkeletonArm,1,x+ax,y+ay,image_xscale,image_yscale,imga,image_blend,image_alpha)
shader_reset();

event_inherited()