if pausing or !instance_exists(StarShardSlot) exit;
if (moving=0 and Picking.type == -1) and LevelMain.clear=0 and LevelMain.shard_count<global.StarShardSlots
{
	moving=1
	gravity=0
	image_alpha=1
	depth=-800
	audio_play_sound(sndStarShardUse,10,0)
	LevelMain.shard_count+=1
}
if instance_exists(TxtBox)
{
    if TxtBox.order=5 and global.level=1.02 TxtBox.order=6
}

