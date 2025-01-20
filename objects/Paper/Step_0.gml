event_inherited()
if exe=1{
    switch global.PaperType{
        case 1:{
            a+=0.02
            if once1{
                Button3.stop=1
                alarm[1]=90
                once1=0
                audio_play_sound(sndTravel,10,0)
                global.portaling=1
            }
        }break;
    }
    
}
if exe = 0 and global.PaperType = 14 alarm[0]=2

mask_index=sprEmpty
if global.PaperType=0 and page=0{
    mask_index=sprPaper1
    x=160
    y=30
}

var layer_id,background_id;
layer_id = layer_get_id("Background")
background_id = layer_background_get_id(layer_id)
switch global.PaperType{
    case -1:case 0:case 1:
		layer_background_change(background_id,bgPaper1)
    break;
    case 2:
        layer_background_change(background_id,bgPaper2)
    break;
    case 3:
        layer_background_change(background_id,bgPaper3)
    break;
	case 4:
        layer_background_change(background_id,bgPaper4)
    break;
    case 14:
        layer_background_change(background_id,bgPaper14)
    break;
}