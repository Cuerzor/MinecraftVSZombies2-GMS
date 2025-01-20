/// @description Insert description here
// You can write your code in this editor
event_inherited();

if pausing exit;

if type = 0{

	if point_distance(x,y,target_x,target_y)>radius*sin(degtorad(abs(angle_speed)/2))*3.5{
		angle += angle_speed
		x = lengthdir_x(radius,angle)+center_x
		y = lengthdir_y(radius,angle)+center_y
	}else{
		x = target_x
		y = target_y
		image_alpha -= 0.1
		if image_alpha <= 0 instance_destroy()
	}

}else if type == 1{
	x += lengthdir_x(radius,angle)
	y += lengthdir_y(radius,angle)
	image_alpha -= 0.1
	if image_alpha <= 0 instance_destroy()
}