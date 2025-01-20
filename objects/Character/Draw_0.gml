var view_x = camera_get_view_x(view_camera[0]),
	view_y = camera_get_view_y(view_camera[0]),
	view_w = camera_get_view_width(view_camera[0]),
	view_h = camera_get_view_height(view_camera[0]);


if (background_sprite != noone and background_alpha > 0)
{
	draw_sprite_ext(background_sprite, 0, camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]),1,1,0,c_white, background_alpha)
}

var i,j,pri,blend;
blend = c_white

for(j=0;j<=maxNumber-1;j+=1){
    i = chr_order[maxNumber-1-j]
    if !chr_saying[i] blend = make_color_rgb(127,127,127)
    else blend=c_white
    
    if position == 3 and global.Plot < 14 blend = c_white
    if chr_exists[i] {
        draw_sprite_ext(chr_sprite[i],chr_image[i],chr_x[i],chr_y[i],chr_xscale[i],1,0,blend,chr_alpha[i])
        if (chr_sprite[i] = sprDoremy and (chr_image[i] = 4 or chr_image[i] = 5))
		{
            draw_sprite_ext(sprBlindnessCurse,0,chr_x[i]+186,chr_y[i]-73,chr_xscale[i],1,0,blend,chr_alpha[i])
        }
    }
}

if (is_showing_item)
{
	item_scale += 1/3;
	item_scale = min(1,item_scale);
}
else
{
	item_scale -= 1/3;
	item_scale = max(0,item_scale);
}

