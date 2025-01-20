event_inherited()

if (instance_exists(Map))
{
	image_xscale = camera_get_view_width(view_camera[0]) / ResolutionWidth;
	image_yscale = camera_get_view_height(view_camera[0]) / ResolutionHeight;
	x = camera_get_view_x(view_camera[0])+240* image_xscale
	y = camera_get_view_y(view_camera[0])+140* image_yscale
}

x = max(x,camera_get_view_x(view_camera[0]))
x = min(x,camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-320)
y = max(y,camera_get_view_y(view_camera[0]))
y = min(y,camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])-320)
for (var i = 0;i < buttonNumber;i++)
{
	if instance_exists(btn[i]) {
		var x_offset,y_offset;
		switch (i)
		{
			case 0: x_offset = 10; y_offset = 10; break;
			case 1: x_offset = 170; y_offset = 270; break;
		}
		btn[i].image_xscale = image_xscale;
		btn[i].image_yscale = image_yscale;
		btn[i].x=x+x_offset * image_xscale;
		btn[i].y=y+y_offset * image_yscale;
		btn[i].stop = stop;
	}
}


var bottom_y,i;


for (i=0;i<buttonNumber;i+=1) with btn[i] stop=other.stop