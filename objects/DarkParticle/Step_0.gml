hspeed -= lengthdir_x(3,point_direction(Nightmare.x,Nightmare.y,x,y))
vspeed -= lengthdir_y(3,point_direction(Nightmare.x,Nightmare.y,x,y))
if point_distance(Nightmare.x,Nightmare.y,x,y)<=10 or (xposition != sign(x-Nightmare.x) or yposition != sign(y-Nightmare.y)) {
    instance_destroy()
    Nightmare.debuted = 1
}

