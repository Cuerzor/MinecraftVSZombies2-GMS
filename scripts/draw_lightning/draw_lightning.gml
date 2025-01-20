/// @param x1
/// @param y1
/// @param x2
/// @param y2
/// @param seed
/// @param amplitude

var x1,y1,x2,y2,seed,original_seed,amp;
x1 = argument0
y1 = argument1
x2 = argument2
y2 = argument3
seed = argument4
amp = argument5

//original_seed = random_get_seed()
random_set_seed(seed)

var xx,x_prev,yy,y_prev,offset,line_x,line_y;


offset = 0
xx= x1
x_prev = xx
yy = y1
y_prev = yy
line_x = x1
line_y = y1
surface_set_target(global.lightSurface)
for(var i = 0;i <= point_distance(x1,y1,x2,y2);i++){
	var value;
	if (i<=point_distance(x1,y1,x2,y2)/2){

		value = random_range(-amp/2,amp/2);
	}else{
		var fraction = power((i-(point_distance(x1,y1,x2,y2)/2))/(point_distance(x1,y1,x2,y2)/2),8);
		value = random_range(-amp/2*(1-fraction),amp/2*(1-fraction))-offset*fraction;
	}
	
	line_x = x1+lengthdir_x(i,point_direction(x1,y1,x2,y2))
	line_y = y1+lengthdir_y(i,point_direction(x1,y1,x2,y2))
	offset += value
	xx = line_x+rotary_x(0,offset,point_direction(x1,y1,x2,y2),1,1)
	yy = line_y+rotary_y(0,offset,point_direction(x1,y1,x2,y2),1,1)
	
	if i+1>point_distance(x1,y1,x2,y2){
		draw_line(x2,y2,xx,yy)
	}else if i>0{
		draw_line(xx,yy,x_prev,y_prev)
	}else{
		draw_point(xx,yy)
	}
	x_prev = xx
	y_prev = yy
}
surface_reset_target()

//random_set_seed(original_seed)
randomize()