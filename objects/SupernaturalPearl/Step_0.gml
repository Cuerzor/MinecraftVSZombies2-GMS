event_inherited();
if (pausing) exit;

if (moving == 1)
{
	var ball = id;
	//碰撞检测
	with BoundBoard
	{
		for(var i=0;i<= point_distance(x,y,xprevious,yprevious);i++)
		{
			var xx = xprevious+lengthdir_x(i,point_direction(xprevious,yprevious,x,y)),
				yy = yprevious+lengthdir_y(i,point_direction(xprevious,yprevious,x,y));
			if place_meeting(xx,yy,ball)
			{
				with (ball)
				{
					var dir = point_direction(xx,yy,x,y),
						spd = position_get_speed();
					xspeed = lengthdir_x(spd,dir);
					zspeed = lengthdir_y(spd,dir);
					if (x > xx)
					{
						x = other.x + 16;
					}
					else
					{
						x = other.x - 16;
					}
				}
				audio_play_sound(sndReflection,10,0);
				break;
			}
		}
	}
}


row=get_row(z)
depth = -z-6
if backing=1 {
    xspeed = 0
	yspeed = 0
	zspeed = 0
    x += (BoundBoard.x+39-x)/5
	z += (BoundBoard.z-z)/5
    if x<=BoundBoard.x+40 {
        moving=0
        backing=0
    }
}

if moving=0{
    z=BoundBoard.z
    x=BoundBoard.x+40
}

position_set(1,0)

if backing != 1{
if z<=88 {
    z=87
    zspeed=-zspeed
    if moving == 1 audio_play_sound(sndPearlTouch,10,0)
}
if y>=580 {
    z=579+Theight
    zspeed=-zspeed
    if moving == 1 audio_play_sound(sndPearlTouch,10,0)
}
if x>=1012 {
    xspeed=-xspeed
    x=1011
    if moving == 1 audio_play_sound(sndPearlTouch,10,0)
}

if x <= level_left_border -10 instance_destroy()

}
