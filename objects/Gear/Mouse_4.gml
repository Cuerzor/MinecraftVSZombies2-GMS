if Picking.type>0 or Picking.type == -2 {
        picking_reset();
        audio_play_sound(sndTap,10,0)
        exit;
    }
if Picking.type == -1 and LevelMain.pausing=0 and LevelMain.choosing=0 
{
    picking_set(-2,0,noone,false);
}

