if LevelMain.death or LevelMain.pausing or (LevelMain.choosing) and pausable exit;
if !cooling and !LevelMain.clear
{
	if instance_exists(Pearl)
	{
	    if Pearl.moving=0 and Pearl.x<=x+40
		{
			Pearl.moving=1
			Pearl.xspeed=14
			Pearl.zspeed=0
	    }
	}
}

