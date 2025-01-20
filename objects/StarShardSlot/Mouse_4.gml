event_inherited()

if LevelMain.pausing exit;

if LevelMain.shard_count>0 and Picking.type == -1 {
    picking_set(-3,0,noone,false);
    exit;
}if LevelMain.shard_count<=0 audio_play_sound(sndBuzzer,10,0)
if (Picking.type == -3)
	picking_reset();

