if LevelMain.choosing=1 {
    depth=-820
    x=camera_get_view_x(view_camera[0])
    if y<0 y+=9.6
    else y=0
}else {
    vspeed=0
    depth=0
}
x=Camera.x-400