/// @description Insert description here
// You can write your code in this editor
	var rad=radius;
	
	gpu_set_blendmode_ext(bm_inv_dest_color,bm_zero)
	draw_set_color(c_white)
	rad = max(0,radius*2)
	draw_ellipse(x-rad,y-rad,x+rad,y+rad,0)
	rad = max(0,radius*2)
	draw_ellipse(x-50-rad,y-rad,x-50+rad,y+rad,0)
	draw_ellipse(x+50-rad,y-rad,x+50+rad,y+rad,0)
	draw_ellipse(x-rad,y-50-rad,x+rad,y-50+rad,0)
	draw_ellipse(x-rad,y+50-rad,x+rad,y+50+rad,0)
	rad = max(0,radius*2-300)
	draw_ellipse(x-rad,y-rad,x+rad,y+rad,0)
	gpu_set_blendmode(bm_normal)
