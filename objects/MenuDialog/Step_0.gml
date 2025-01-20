event_inherited()

if (instance_exists(Map))
{
	image_xscale = camera_get_view_width(view_camera[0]) / ResolutionWidth;
	image_yscale = camera_get_view_height(view_camera[0]) / ResolutionHeight;
	x = camera_get_view_x(view_camera[0])+240* image_xscale
	y = camera_get_view_y(view_camera[0])+140* image_yscale
}


if (type == 0){
	if dragging{
		x=mouse_x-drag_x
		y=mouse_y-drag_y
	}


	x = max(x,camera_get_view_x(view_camera[0]))
	x = min(x,camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-320* image_xscale)
	y = max(y,camera_get_view_y(view_camera[0]))
	y = min(y,camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])-320* image_yscale)
	
	
	
}
//调整按钮位置
if (type == 0 or type == 1)
{
	for (var i = 1;i <= buttonNumber;i++)
	{
		if instance_exists(btn[i]) {
			var x_offset,y_offset;
			switch (i)
			{
				case 1: x_offset = 60; y_offset = 45; break;
				case 2: x_offset = 60; y_offset = 96; break;
				case 3: x_offset = 10; y_offset = 145; break;
				case 4: x_offset = 165; y_offset = 145; break;
				case 5: x_offset = 10; y_offset = 210; break;
				case 6: x_offset = 165; y_offset = 210; break;
				case 7: x_offset = 165; y_offset = 260; break;
				case 8: x_offset = 10; y_offset = 260; break;
			}
			btn[i].image_xscale = image_xscale;
			btn[i].image_yscale = image_yscale;
			btn[i].x=x+x_offset * image_xscale;
			btn[i].y=y+y_offset * image_yscale;
			btn[i].stop = stop;
		}
	}
}else if (type == 2)
{
	//选存档
	for (var i = 1;i <= 4;i++)
	{
		if instance_exists(btn[i]) {
			var x_offset,y_offset;
			switch (i)
			{
				case 1: x_offset = 165; y_offset = 270; break;
				case 2: x_offset = 10; y_offset = 270; break;
				case 3: x_offset = 10; y_offset = 220; break;
				case 4: x_offset = 165; y_offset = 220; break;
			}
			btn[i].image_xscale = image_xscale;
			btn[i].image_yscale = image_yscale;
			btn[i].x=x+x_offset * image_xscale;
			btn[i].y=y+y_offset * image_yscale;
			btn[i].stop = stop;
		}
	}
}

var bottom_y,i;


for (i=1;i<=buttonNumber;i+=1) if instance_exists(btn[i]) btn[i].stop=stop

if (!stop)
{
	if type=2 {
	    for(i=1;i<=global.TotalPlayers;i+=1){
	        if mouse_x>x+9 && mouse_x<x+310 && mouse_y>y+31+(i-1)*22.375 && mouse_y<y+31+i*22.375{
	            if mouse_check_button_pressed(mb_left) choosing=i
	            white=i
	        }else {
	            if handed=0 white=0
	        }
            
	        bottom_y=y+31+(i+1)*22.375
	        bottom_y=min(bottom_y,y+210)
            
	        if mouse_x>x+9 && mouse_x<x+310 && mouse_y>y+31 && mouse_y<bottom_y handed=1
	        else handed=0
            
	        if i!=8 {

	            if i=global.TotalPlayers and mouse_x>x+9 && mouse_x<x+310 && mouse_y>y+31+i*22.375 && mouse_y<y+31+(i+1)*22.375{
	                if mouse_check_button_pressed(mb_left) {
	                    write_name(1,0)
	                }
                
	                white=i+1
	            }else {
	                if handed=0 white=0
	            }
	        }
	    }
	}
}

