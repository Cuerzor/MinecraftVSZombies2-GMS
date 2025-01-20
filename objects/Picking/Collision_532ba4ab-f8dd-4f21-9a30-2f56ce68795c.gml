if LevelMain.pausing or LevelMain.death exit;
var atkobj;
if mouse_check_button_pressed(mb_left) and col=0 and type=-4{
    atkobj=other.id
    atkobj.dead = 1
    if LevelMain.stage != 13{
        atkobj.deathReason=1
    }else{
        var sc;
        sc = round(max(0,50-max(0,(camera_get_view_x(view_camera[0])+185)-atkobj.x) div 7 *7))
        atkobj.deathReason=2
        LevelMain.dancing_score += sc
        with instance_create_depth(x,y,-740,BeatScore) 
			beat_score = sc
    }
    col=1
	var audio = audio_play_sound(sndBonk,10,0);
	audio_sound_pitch(audio,(5-atkobj.row)/10+1)
}

