if (floor(global.Plot)==14) {
    stop=1
    character_init()
    with Character{
    switch global.Plot{
        case 14.01:
            if global.StoreBranch = 1{
                villager=1;tokiko=1;
            }else {
                villager=1;tokiko=4;
                if order< 14 order = 14
            }
        break;
        case 14.02:
            villager = 1;tokiko = 1;
        break;
		case 14.03:
            villager = 1;
        break;
    }
    }
}else {
    alarm[0]=30
}

if global.Plot = 0 image_alpha+=1/10
else image_alpha-=1/10

image_alpha = max(0,image_alpha)
image_alpha = min(1,image_alpha)

if (sx!=camera_get_view_x(view_camera[0]) and shake_x=0)sx=camera_get_view_x(view_camera[0])
if (sy!=camera_get_view_y(view_camera[0]) and shake_y=0)sy=camera_get_view_y(view_camera[0])

if (shake> 0){
    shake_x = random(shake_size/2)-shake_size
    shake_y = random(shake_size/2)-shake_size
    shake -= 1
    alarm[1] = 1
}
else
{
    shake_x = 0
    shake_y = 0
}
camera_set_view_pos(view_camera[0],sx+shake_x,sy+shake_x)
Button.image_alpha = image_alpha
Button.stop = stop

