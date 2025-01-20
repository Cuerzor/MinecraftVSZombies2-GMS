if Picking.type>0 or Picking.type == -2 {
        picking_reset();
        audio_play_sound(sndTap,10,0)
        exit;
}
if Picking.type == -1 and LevelMain.pausing=0 and LevelMain.choosing=0 and LevelMain.energy>0
{
    picking_set(-2,0,noone,false);
}
else if LevelMain.energy<=0 {
    audio_play_sound(sndBuzzer,10,0)
    var suc=show_text_box(2,0,150);
    if suc LevelMain.NOME=1
}

