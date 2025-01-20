#region	初始化变量
var f,imga,hnda,lega,lega2,xsc,ysc;

xsc=image_xscale
ysc=image_yscale
f = sign(xsc)*sign(ysc);
imga= image_angle*f
hnda= imga+hand_angle*f
lega= imga+leg_angle*f
lega2= imga-leg_angle*f

#endregion

#region 反射壁位置调整
if (instance_exists(reflection_barrier))
{	
	reflection_barrier.image_angle = hnda;
	var fulcrum_x,fulcrum_y;
	fulcrum_x = x + rotary_x(14,-66,imga,xsc,ysc)
	fulcrum_x += rotary_x(-36,0,hnda,xsc,ysc)
	
	fulcrum_y = y + rotary_y(14,-66,imga,xsc,ysc)
	fulcrum_y += rotary_y(-36,0,hnda,xsc,ysc)
	
	reflection_barrier.x = fulcrum_x + rotary_x(0,66,hnda,xsc,ysc);
	reflection_barrier.y = fulcrum_y + rotary_y(0,66,hnda,xsc,ysc);
	reflection_barrier.z = z;
}

#endregion

shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

if armor_type = 3{
    var armor_y,armor_x;
    armor_x=x+xsc*lengthdir_x(10,imga)-ysc*lengthdir_y(-66,imga)+xsc*lengthdir_x(-34,hnda)
    armor_y=y+ysc*lengthdir_x(-66,imga)+xsc*lengthdir_y(10,imga)+xsc*lengthdir_y(-34,hnda)
    draw_sprite_ext(sprFlag,1-(HP-1) div (100),armor_x,armor_y,xsc,ysc,hnda,image_blend,image_alpha)
}
if swimming and dead 
	draw_sprite_part_ext(sprZombie,1,0,0,abs(sprite_width),sprite_height+height,x-sprite_width/2,y-sprite_height,xsc,ysc,image_blend,image_alpha) 
else
{
	var ax,ay;

	if (boat)
	{
		shader_reset();
		draw_sprite_ext(sprBoat,0,x,y,xsc,ysc,imga,c_white,image_alpha)
		shader_set_enemy(hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);
	}
	
	ax=rotary_x(10,-70,imga,xsc,ysc)
	ay=rotary_y(10,-70,imga,xsc,ysc)
	draw_sprite_ext(sprZombieArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)
	if !swimming {
		ax=rotary_x(7,-40,imga,xsc,ysc)
		ay=rotary_y(7,-40,imga,xsc,ysc)
		draw_sprite_ext(sprZombieLeg,1,x+ax,y+ay,xsc,ysc,lega,image_blend,image_alpha)
		ax=rotary_x(10,-36,imga,xsc,ysc)
		ay=rotary_y(10,-36,imga,xsc,ysc)
		draw_sprite_ext(sprZombieLeg,1,x+ax,y+ay,xsc,ysc,lega2,image_blend,image_alpha)
	}
	ax=rotary_x(8,-36,imga,xsc,ysc)
	ay=rotary_y(8,-36,imga,xsc,ysc)
	draw_sprite_ext(sprZombieBody,body_index,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
	ax=rotary_x(10,-73,imga,xsc,ysc)
	ay=rotary_y(10,-73,imga,xsc,ysc)
	draw_sprite_ext(sprZombieHead,0,x+ax,y+ay,xsc,ysc,imga,image_blend,image_alpha)
	ax=rotary_x(14,-66,imga,xsc,ysc)
	ay=rotary_y(14,-66,imga,xsc,ysc)
	draw_sprite_ext(sprZombieArm,1,x+ax,y+ay,xsc,ysc,hnda,image_blend,image_alpha)

	shader_reset();
	
	if boat 
	{
		draw_sprite_ext(sprBoat,1,x,y,xsc,ysc,imga,-1,image_alpha)
	}
}

shader_set_enemy(armor_hurt_alpha, shard_alpha, frozen_alpha, charm_alpha);

//draw armor
switch armor_type{
    case 1:
		draw_sprite_ext(sprCap,2-(armor_health*3-1) div 370,x-7*xsc,y-95*ysc,xsc,ysc,imga,armor_blend,image_alpha)
		break;
    case 2:
		draw_sprite_ext(sprHelmet,2-(armor_health*3-1) div 1110,x-7*xsc,y-95*ysc,xsc,ysc,imga,armor_blend,image_alpha)
		break;
}

shader_reset();

event_inherited()

