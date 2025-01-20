/// @description Insert description here
// You can write your code in this editor
event_inherited()

if !pausing {

for (var i=15;i>=0;i--){
	if i >0{
		phantom_x[i] = phantom_x[i-1]
		phantom_y[i] = phantom_y[i-1]
	}else{
		phantom_x[0] = x
		phantom_y[0] = y
	}
}
}

if charging{
phantom_sur = surface_create(room_width,room_height)
surface_set_target(phantom_sur)
draw_clear_alpha(c_white,0)
shader_set_pure_color(c_blue)
for (var j=0;j<=15;j++){
	var alp;
	alp = -j/15+1
	
	if j>0{
		var dis = point_distance(phantom_x[j],phantom_y[j],phantom_x[j-1],phantom_y[j-1]),
		dir = point_direction(phantom_x[j],phantom_y[j],phantom_x[j-1],phantom_y[j-1]);
	}else{
		var dis = point_distance(phantom_x[j],phantom_y[j],x,y),
		dir = point_direction(phantom_x[j],phantom_y[j],x,y);
		
	}
	if dis>8{
		for(var k = 1;k<=dis/8;k++){
			var ang = point_direction(x,z,charging_x,charging_z)-180;
			draw_sprite_ext(sprChargingKagerou,wolf_index,phantom_x[j]+lengthdir_x(8*k,dir),phantom_y[j]+lengthdir_y(8*k,dir)-46,image_xscale,image_yscale-(ang>90 or ang<-90)*2,ang,c_white,alp)
		}
	}
	
	var ang = point_direction(x,z,charging_x,charging_z)-180;
	draw_sprite_ext(sprChargingKagerou,wolf_index,phantom_x[j],phantom_y[j]-46,image_xscale,image_yscale-(ang>90 or ang<-90)*2,ang,c_white,alp)
}
shader_reset()
surface_reset_target()

}