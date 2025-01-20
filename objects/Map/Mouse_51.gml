if !stop and room!=roomMainMap{
    moving=1
    if ox!=-4{
        hspeed=(mouse_x-camera_get_view_x(view_camera[0])-ox)/5
        vspeed=(mouse_y-camera_get_view_y(view_camera[0])-oy)/5
    }
}