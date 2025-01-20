/// @description 碰撞后
// You can write your code in this editor

//碰撞后伤害减小

xspeed = -xspeed
zspeed = -zspeed
yspeed = -yspeed
attacked_obj = other.id;

damage -= 0.1
if damage<=0 instance_destroy()

