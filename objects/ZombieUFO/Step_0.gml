event_inherited()

if pausing exit;

if color!=4 image_index=color

if color=4 image_speed=1/3
else image_speed=0


if image_index<=0.5 or image_index>2.5 blend=make_color_rgb(255,0,0)
else if image_index>0.5 and image_index<=1.5 blend=make_color_rgb(0,255,0)
else if image_index>1.5 and image_index<=2.5 blend=make_color_rgb(0,0,255)

shadow_xscale=max((600-height)/400,0)
shadow_yscale=max((600-height)/400,0)
height-=(height-80)/3
position_set(0,-32)
row=get_row(z)

if (!dead) NoGravity = true;

