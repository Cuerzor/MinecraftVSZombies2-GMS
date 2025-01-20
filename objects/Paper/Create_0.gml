event_inherited()
audio_stop_all()
audio_play_sound(sndPaper,10,0)
opa=1
button=instance_create_depth(300,540,0,Button3)
switch global.PaperType{
    case 0:case -1:
        button.txt=strBackToTheMainmenu
        button.type = 4
        button.returnRoom = roomMainMenu
    break;
    case 1:{
        button.txt = strContinue
        button.type = 13
        button.stop = 1
        alarm[0]=90
    }
    break;
    case 2:case 3:case 4:{
        button.txt = strBackToTheMap
        button.type = 4
        button.stop = 1
        button.returnRoom = get_last_map()
        alarm[0]=90
    }
    break;
    case 14:{
        button.txt = strContinue
        button.type = 13
        button.stop = 0
        music_play(mscTrapofAppointment)
        musicVolumeModifier=1
        musicVolumeSpeed=0
    }
    break;
}
once1=1
a=0
exe=0
page=0

