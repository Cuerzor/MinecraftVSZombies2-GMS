event_inherited()
if pausing exit;

image_index=moving
if (moving=1){
    move_towards_point(Camera.x-320,Camera.y+225,point_distance(x,y,Camera.x-320,Camera.y+225)/10)
    NoShadow=1
}

