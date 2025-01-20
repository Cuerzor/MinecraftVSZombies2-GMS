/// @description
if (LevelMain.choosing)
{
	if (choosing == 2) 
	{
		if instance_exists(CardChooser){
	        if (x>camera_get_view_x(view_camera[0])+order*48 and !CardChooser.viewing_field)
			{
	            x-=12
	        }
			else 
			{
				x=camera_get_view_x(view_camera[0])+order*48
			}
	    }
		else 
		{
			x=camera_get_view_x(view_camera[0])+order*48
		}
	}
}
