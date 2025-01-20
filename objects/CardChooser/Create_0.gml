number=0
moving=1
page=0
pointing=0
command_mode = false;
confirmed = 0;
view_field_button = -4;
if (LevelMain.endless and EnemyController.total_rounds > 1)
{
	view_field_button = button_create(x+154, y+ 490, Button2, id, depth - 1,ButtonType.ViewField, global.strViewField, 0, 0);
}
start_game_button = button_create(x + 104,y + 435,Button3,-4,-821,8, global.strLetsRock ,0,0)

//Whether there are the second page
var allow;
allow=0
for (var i = 5;i <= 12;i += 1) 
{
	if (get_level_cards(i) >= 1)
	{
		allow = 1;
	}
}
for (var i=0;i<16;i+=1) 
{
	if (global.Taboo[i] == 1)
	{
		allow = 1;
	}
}

if (allow)
{
	with (instance_create_depth(x+340,y+440,depth-1,PageButton))
	{
		turnto=-1
		page_type=0
	}
	with (instance_create_depth(x+360,y+440,depth-1,PageButton))
	{
		turnto=1
		page_type=0
	}
}

viewing_field = false;