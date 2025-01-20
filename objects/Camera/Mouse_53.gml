/// @description
if (viewing_field and mouse_y > 100)
{
	stage =1
	camera_move(0,CameraMode.ViewField);
	viewing_field = false;
}