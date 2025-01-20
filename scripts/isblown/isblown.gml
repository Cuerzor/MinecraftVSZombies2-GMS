/// @param x
/// @param y
/// @param z
/// @param party
/// @param range
var allow,dis,Esphr,inRange,hitbox_top,hitbox_bottom,exp_x,exp_y,exp_z,exp_party,range,exp_row,obj_height,dvalue,i;
exp_x=argument0
exp_y=argument1
exp_z=argument2
exp_party=argument3
obj_height=800

hitbox_top = bbox_top;
hitbox_bottom = bbox_bottom;

if (object_index == Pistenser)
{
	hitbox_top -= Length;
}

//确定离爆炸中心最近的高度
for(i=0;i<=hitbox_bottom-hitbox_top;i+=1){
    
    dvalue = abs(z-hitbox_bottom+i-(exp_z-exp_y));
    if (dvalue<obj_height) 
		obj_height=dvalue
}
//如果不在范围内，则返回否
if sqr(argument4) < sqr(obj_height) 
	return false;
else //否则获取范围
	range=sqrt(max(0,sqr(argument4)-sqr(obj_height)))

exp_row=get_row(exp_z-39)

//碰撞测试
var in_row = (row<=exp_row+floor((range+40-1)/80) and row>=exp_row-floor((range+40-1)/80));

inRange = collision_ellipse(exp_x-range,exp_y-range,exp_x+range,exp_y+range,id,1,0) != noone and in_row;

if (object_index == Pistenser)
{
	var xsc = image_xscale, ysc = image_yscale;

	inRange = (rectangle_in_circle(x-20*xsc, y-(Length+28)*ysc, x+19*xsc, y-(Length-9)*ysc, exp_x, exp_y, range) != 0
	or rectangle_in_circle(x-5*xsc, y-(Length-9)*ysc, x+5*xsc, y+32*ysc, exp_x, exp_y, range) != 0)
	and in_row;
}


//确定结果
allow=0
if HP>=0 and inRange and party!=exp_party and spectral=0{
    allow=1
}
return allow;

