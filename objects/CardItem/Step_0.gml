event_inherited()

clickable=1


if LevelMain.clear or pausing clickable=0


if pausing exit;

//Item Card
if twinkle>-1 and Picking.obj!=id 
{
	twinkle-=1
	duration-=1
}

if twinkle=0
{
	twinkle=15
	twinkling = !twinkling
}

if duration=1 instance_destroy()
    
image_index = 0;
if (type>100)
	image_index = 1;
