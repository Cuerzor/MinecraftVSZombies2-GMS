/// @description Insert description here
// You can write your code in this editor

var width,height,factor,perspective,w,h,ortho,x1,y1,x2,y2,x3,y3,x4,y4;
for (var grid_y=0;grid_y<card_max_number;grid_y++){
	
	var i = ds_grid_get(card_depth_grid, 0, grid_y)
	if have_card[i] == false continue;
	w = 144
	h = 216
	factor = w/1.345
	perspective = card_perspective[i]
	ortho = 1-perspective
	
	
	
	x1 = card_x[i]
	y1 = card_y[i]
	
	height = (31/89 * y1 + 600)/618*factor*54/31
	x2 = x1 + (0.46/800 * y1 + 1)*factor*perspective + w*ortho
	y2 = y1
	var x_offset = (x2-400)*(height/(y2-(-1739)));
	x3 = x2 + x_offset *perspective
	y3 = y2 + height*perspective + h*ortho
	x4 = x3 - (0.46/800 * y3 + 1)*factor *perspective - w*ortho
	y4 = y3
	
	width = (0.46/800 * y1 + 1)*factor*perspective + w*ortho
	x1 = x1 + width/2 +lengthdir_x(width/2,card_xangle[i])
	x2 = x2 - width/2 -lengthdir_x(width/2,card_xangle[i])
	width = (0.46/800 * y3 + 1)*factor*perspective + w*ortho
	x3 = x3 - width/2 -lengthdir_x(width/2,card_xangle[i])	
	x4 = x4 + width/2 +lengthdir_x(width/2,card_xangle[i])	
	
	width = w/5*(abs(x1-400)+200)/600*perspective + w/5*ortho
	y1 = y1 -lengthdir_y(width,card_xangle[i])
	y2 = y2 +lengthdir_y(width,card_xangle[i])
	width = -w/5*(abs(x1-400)+200)/600*perspective + w/5*ortho
	y3 = y3 -lengthdir_y(width,card_xangle[i])	
	y4 = y4 +lengthdir_y(width,card_xangle[i])	
		
	var reverse = card_xangle[i] < 90 or card_xangle[i] >=270,
		tex = sprite_get_texture(sprRumourCardBack,0);
	
	var card_image = rumour_card_get_image(i, card_state[i]);
	
	shader_set_brighten_rgba(255,255,255,card_white_alpha[i]);
	if reverse 
		tex = sprite_get_texture(card_sprite[i], card_image)
	draw_primitive_begin_texture(pr_trianglestrip,tex)
	draw_vertex_texture(x1,y1,reverse,0)
	draw_vertex_texture(x2,y2,!reverse,0)
	var tex_width,tex_height;
	for (var j = 1;j<=64;j++){
		draw_vertex_texture(x1+j*(x4-x1)/64,y1+j*(y4-y1)/64,reverse,j/64)
		draw_vertex_texture(x2+j*(x3-x2)/64,y2+j*(y3-y2)/64,!reverse,j/64)
	}
	draw_primitive_end()
	
	shader_reset();
	//draw_sprite_pos(sprRumourCardBack,0,x1,y1,x2,y2,x3,y3,x4,y4,1)
}


var bottom_x,bottom_y;
bottom_x = 80
bottom_y = 500
draw_sprite(sprRumourCandleBottom,0,bottom_x,bottom_y)
for(var i = 0;i<=display_candle_length;i++){
	draw_sprite(sprRumourCandleMiddle,0,bottom_x,bottom_y-i)
}
draw_sprite(sprRumourCandleTop,0,bottom_x,bottom_y-display_candle_length)



if burning{

var fire_x,fire_y,fire_x2,fire_y2,fire_a=0;
for (var i=0;i<=13;i++){
	
	if i == 0{
		fire_a = fire_angle[0]
		fire_x[i] = bottom_x+rotary_x(-23,0,fire_a,fire_xscale[i],fire_yscale[i])
		fire_y[i] = bottom_y-display_candle_length+rotary_y(-23,0,fire_a,fire_xscale[i],fire_yscale[i])
		fire_x2[i] = bottom_x+rotary_x(23,0,fire_a,fire_xscale[i],fire_yscale[i])
		fire_y2[i] = bottom_y-display_candle_length+rotary_y(23,0,fire_a,fire_xscale[i],fire_yscale[i])
	}else{
		if i== 1{
			fire_a = fire_angle[0]
		}else{
			fire_a += fire_angle[i-1]
		}
		fire_x[i] = fire_x[i-1]+rotary_x(0,-50/12,fire_a,fire_xscale[i-1],fire_yscale[i-1])
		fire_y[i] = fire_y[i-1]+rotary_y(0,-50/12,fire_a,fire_xscale[i-1],fire_yscale[i-1])
		fire_x2[i] = fire_x2[i-1]+rotary_x(0,-50/12,fire_a,fire_xscale[i-1],fire_yscale[i-1])
		fire_y2[i] = fire_y2[i-1]+rotary_y(0,-50/12,fire_a,fire_xscale[i-1],fire_yscale[i-1])
	}
}

draw_primitive_begin_texture(pr_trianglestrip,sprite_get_texture(sprCandleFire,0))
for(var i=0;i<=13;i++){
	draw_vertex_texture(fire_x[i],fire_y[i],0,(13-i)/13)
	draw_vertex_texture(fire_x2[i],fire_y2[i],1,(13-i)/13)
}
draw_primitive_end()
}