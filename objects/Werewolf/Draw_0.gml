var f,ax,ay,bx,xsc,ysc,imga,bdya,hnda,rhnda,lega,lega2,heda,Body_Abdomen,Body_Back;


shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

if global.AprilFool{
	Body_Abdomen=sprite_get_texture(sprQuinBody,1)
	Body_Back=sprite_get_texture(sprQuinBody,2)
}else{
	Body_Abdomen=sprite_get_texture(sprWerewolfBody,1)
	Body_Back=sprite_get_texture(sprWerewolfBody,2)
}

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
bdya=imga+body_angle*f
hnda=imga+hand_angle*f
rhnda=imga+rhand_angle*f
lega=imga+leg_angle*f
lega2= imga-leg_angle*f
heda=imga+head_angle*f

if !(wolf or changing) or HP>0{
    ax=xsc*lengthdir_x(16,imga)-ysc*lengthdir_y(-37,imga)
    ay=ysc*lengthdir_x(-37,imga)+xsc*lengthdir_y(16,imga)

    draw_sprite_ext(sprWerewolfLeg,0,x+ax,y+ay,xsc,ysc,imga+HP/20*3*f,image_blend,1)
}else if dead and (wolf or changing) draw_self()

if !(wolf or changing) {
    
    bx=xsc*lengthdir_x(15,imga)-ysc*lengthdir_y(-34,imga)
    by=ysc*lengthdir_x(-34,imga)+xsc*lengthdir_y(15,imga)
    
    ax=xsc*lengthdir_x(-8,bdya)-ysc*lengthdir_y(-36,bdya)+xsc*lengthdir_y(10,imga)
    ay=ysc*lengthdir_x(-36,bdya)+xsc*lengthdir_y(4,bdya)+xsc*lengthdir_y(-12,imga)
    draw_sprite_ext(sprWerewolfLeg,0,x+bx+ax,y+by+ay,xsc,ysc,rhnda,image_blend,image_alpha)
    
    ax=xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-40,imga)
    ay=ysc*lengthdir_x(-40,imga)+xsc*lengthdir_y(10,imga)
    draw_sprite_ext(sprWerewolfLeg,0,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
    
    ax=xsc*lengthdir_x(14,imga)-ysc*lengthdir_y(-36,imga)
    ay=ysc*lengthdir_x(-36,imga)+xsc*lengthdir_y(14,imga)
    draw_sprite_ext(sprWerewolfLeg,0,x+ax,y+ay,xsc,ysc,lega2,image_blend,image_alpha)
    
    draw_set_color(image_blend)
    if body_angle<=45{
        draw_primitive_begin_texture(pr_trianglestrip,Body_Abdomen)
        
        ax=xsc*lengthdir_x(body_angle*8/45-12,bdya)-ysc*lengthdir_y(-7,bdya)
        ay=ysc*lengthdir_x(-7,bdya)+xsc*lengthdir_y(body_angle*8/45-12,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,0,1)
        
        ax=xsc*lengthdir_x(-4,bdya)
        ay=ysc*lengthdir_y(-4,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,1,1)
        
        ax=xsc*lengthdir_x(body_angle*8/45-12,bdya)-ysc*lengthdir_y(-40,bdya)
        ay=ysc*lengthdir_x(-40,bdya)+xsc*lengthdir_y(body_angle*8/45-12,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,0,0)
        
        ax=xsc*lengthdir_x(-4,bdya)-ysc*lengthdir_y(-40,bdya)
        ay=ysc*lengthdir_x(-40,bdya)+xsc*lengthdir_y(-4,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,1,0)
        
        draw_primitive_end()
    }if body_angle>=45{
        draw_primitive_begin_texture(pr_trianglestrip,Body_Back)
        
        ax=xsc*lengthdir_x((body_angle-45)*8/45+5,bdya)-ysc*lengthdir_y(-7,bdya)
        ay=ysc*lengthdir_x(-7,bdya)+xsc*lengthdir_y((body_angle-45)*8/45+5,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,0,1)
        
        ax=xsc*lengthdir_x(4,bdya)
        ay=ysc*lengthdir_y(4,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,1,1)
        
        ax=xsc*lengthdir_x((body_angle-45)*8/45+5,bdya)-ysc*lengthdir_y(-40,bdya)
        ay=ysc*lengthdir_x(-40,bdya)+xsc*lengthdir_y((body_angle-45)*8/45+5,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,0,0)
        
        ax=xsc*lengthdir_x(4,bdya)-ysc*lengthdir_y(-40,bdya)
        ay=ysc*lengthdir_x(-40,bdya)+xsc*lengthdir_y(4,bdya)
        draw_vertex_texture(x+bx+ax,y+by+ay,1,0)
        
        draw_primitive_end()
    }
    if global.AprilFool{
		draw_sprite_ext(sprQuinBody,0,x+bx,y+by,xsc,ysc,bdya,image_blend,image_alpha)
	}else{
		draw_sprite_ext(sprWerewolfBody,0,x+bx,y+by,xsc,ysc,bdya,image_blend,image_alpha)
	}
    

    ax=xsc*lengthdir_x(8,bdya)-ysc*lengthdir_y(-36,bdya)+xsc*lengthdir_y(10,image_angle)
    ay=ysc*lengthdir_x(-46,bdya)+xsc*lengthdir_y(8,bdya)
	if global.AprilFool{
		draw_sprite_ext(sprQuinHead,0,x+bx+ax,y+by+ay,xsc,ysc,heda,image_blend,image_alpha)
	}else{
		draw_sprite_ext(sprWerewolfHead,0,x+bx+ax,y+by+ay,xsc,ysc,heda,image_blend,image_alpha)
	}
    
    
    ax=xsc*lengthdir_x(1,bdya)-ysc*lengthdir_y(-32,bdya)
    ay=ysc*lengthdir_x(-32,bdya)+xsc*lengthdir_y(1,bdya)
    draw_sprite_ext(sprWerewolfLeg,0,x+bx+ax,y+by+ay,xsc,ysc,hnda,image_blend,image_alpha)
    
}

var f,ax,bx,xsc,ysc,imga,bdya,hnda,rhnda,lega,heda;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
bdya=imga+body_angle*f
hnda=imga+hand_angle*f
rhnda=imga+rhand_angle*f
lega=imga+leg_angle*f
lega2= imga-leg_angle*f
heda=imga+head_angle*f

if (wolf or changing) and HP>0{
    bx=xsc*lengthdir_x(15,imga)-ysc*lengthdir_y(-34,imga)
    by=ysc*lengthdir_x(-34,imga)+xsc*lengthdir_y(15,imga)
    
    ax=xsc*lengthdir_x(-8,bdya)-ysc*lengthdir_y(-36,bdya)+xsc*lengthdir_y(10,imga)
    ay=ysc*lengthdir_x(-36,bdya)+xsc*lengthdir_y(4,bdya)+xsc*lengthdir_y(-12,imga)
    draw_sprite_ext(sprWerewolfLeg,0,x+bx+ax,y+by+ay,xsc,ysc,rhnda,image_blend,image_alpha)
    
    ax=xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-40,imga)
    ay=ysc*lengthdir_x(-40,imga)+xsc*lengthdir_y(10,imga)
    draw_sprite_ext(sprWerewolfLeg,0,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
    
    ax=xsc*lengthdir_x(14,imga)-ysc*lengthdir_y(-36,imga)
    ay=ysc*lengthdir_x(-36,imga)+xsc*lengthdir_y(14,imga)
    draw_sprite_ext(sprWerewolfLeg,0,x+ax,y+ay,xsc,ysc,lega2,image_blend,image_alpha)
    
    draw_set_color(image_blend)
    ax=xsc*lengthdir_x(1,bdya)-ysc*lengthdir_y(-32,bdya)
    ay=ysc*lengthdir_x(-32,bdya)+xsc*lengthdir_y(1,bdya)
    draw_sprite_ext(sprWerewolfLeg,0,x+bx+ax,y+by+ay,xsc,ysc,hnda,image_blend,image_alpha)
    
    draw_primitive_begin_texture(pr_trianglestrip,Body_Back)
    
    ax=xsc*lengthdir_x((body_angle-45)*8/45+5,bdya)-ysc*lengthdir_y(-7,bdya)
    ay=ysc*lengthdir_x(-7,bdya)+xsc*lengthdir_y((body_angle-45)*8/45+5,bdya)
    draw_vertex_texture(x+bx+ax,y+by+ay,0,1)
    
    ax=xsc*lengthdir_x(4,bdya)
    ay=ysc*lengthdir_y(4,bdya)
    draw_vertex_texture(x+bx+ax,y+by+ay,1,1)
    
    ax=xsc*lengthdir_x((body_angle-45)*8/45+5,bdya)-ysc*lengthdir_y(-40,bdya)
    ay=ysc*lengthdir_x(-40,bdya)+xsc*lengthdir_y((body_angle-45)*8/45+5,bdya)
    draw_vertex_texture(x+bx+ax,y+by+ay,0,0)
    
    ax=xsc*lengthdir_x(4,bdya)-ysc*lengthdir_y(-40,bdya)
    ay=ysc*lengthdir_x(-40,bdya)+xsc*lengthdir_y(4,bdya)
    draw_vertex_texture(x+bx+ax,y+by+ay,1,0)
    
    
    draw_primitive_end()
    
    ax=0
    ay=0
    draw_sprite_ext(sprWerewolfBody,0,x+bx+ax,y+by+ay,xsc,ysc,bdya,image_blend,image_alpha)
    
    ax=xsc*lengthdir_x(8,bdya)-ysc*lengthdir_y(-36,bdya)+ysc*lengthdir_y(10,imga)
    ay=ysc*lengthdir_x(-46,bdya)+xsc*lengthdir_y(8,bdya)
	
	if global.AprilFool{
		draw_sprite_ext(sprQuinHead,0,x+bx+ax,y+by+ay,xsc,ysc,heda,image_blend,image_alpha)
	}else{
		draw_sprite_ext(sprWerewolfHead,0,x+bx+ax,y+by+ay,xsc,ysc,heda,image_blend,image_alpha)
	}
    
}
shader_reset();

event_inherited()

