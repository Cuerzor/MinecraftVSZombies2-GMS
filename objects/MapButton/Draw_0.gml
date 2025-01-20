event_inherited()

show_arrow = (!global.GensokyoFound and !stop) or 
	(room == roomTeruharijouMap and !global.TeruharijouLeft and get_next_level(3) >= 12)
draw_self()

if show_arrow{
	black_a += pi/10
	black_a = black_a mod (2*pi)
	var black_alpha = (sin(black_a)+1)*0.25
	draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,c_black,black_alpha)
}

if show_arrow{
if arrow_direction = 1{
    arrow_y+=1
}else{
    arrow_y-=1
}
if arrow_y > 26 arrow_direction = 0
if arrow_y < 16 arrow_direction = 1

draw_sprite_ext(sprPointArrow,0,x+sprite_width/2,y+sprite_height+arrow_y,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
}

