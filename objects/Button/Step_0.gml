
image_index=0

if (id == instance_position(mouse_x,mouse_y,object_index))
{
	if (object_index!=Scroll and !stop) image_index=1
}


if (obj<100000) noobj=1

if instance_exists(LevelMain) 
{
	if LevelMain.clear=1 
		stop=1
}

if !instance_exists(obj) and noobj=0
{
    instance_destroy()
	exit;
}

//开始摇滚
if type == ButtonType.StartGame{
    if instance_exists(CardChooser) 
	{
		if (CardChooser.number<global.CardSlots or CardChooser.y > 72 or CardChooser.viewing_field)
		{
			image_index = 2;
		}
		depth = CardChooser.depth-1;
	}
}


if type == 10 or type == 11 or type == 12 and instance_exists(obj){
    if obj.choosing=0 image_index=2
}

if type == 12 and global.TotalPlayers=1 {
    image_index=2
}

if (type == 17)
{
	if (WeaponChess.playing)
	{
		y = 560+(y-560)*0.3
	}
	
	if (WeaponChess.display_current_side == WeaponChess.own_side)
	{
		txt = strEndTurn;
	}
	else
	{
		if !WeaponChess.free_operation 
			image_index = 2;
		txt = strOpponentTurn;
	}
}


if room == roomTitle{
    if y>512 y-=16
}
clickable = !(image_index == 2 or stop)