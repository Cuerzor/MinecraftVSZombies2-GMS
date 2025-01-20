event_inherited();
if pausing exit;
position_set(1,0)

restore_timer = alarm_go(restore_timer);
if (alarm_triggered(restore_timer))
{
	if (!instance_exists(Pearl))
	{
		Pearl=instance_create_depth(x+40,y,0,SupernaturalPearl)
		Pearl.obj=id
	}
}

with Pearl {
    if moving=0 {
        z=other.z
        x=other.x+40
    }
}

if instance_exists(Pearl) 
	restore_timer = 150;
image_index=LengthAdded


