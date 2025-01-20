
var lvl = global.level;

if instance_exists(EnemyController) if EnemyController.Bolt=1{
    draw_sprite(sprBolt,0,EnemyController.Boltx,EnemyController.Bolty)
    EnemyController.Bolt=0
    lightning=1
}
//if sprite_exists(deathPhoto) draw_sprite(deathPhoto,0,level_left_border,0)

if clear {
    
    
    if clear=2{
        warp_alpha+=1/90
        if warp_alpha>=1{
			if (lvl == 0) global.PaperType=1
            if (lvl == 1.10) global.PaperType=2
            if (lvl == 2.10) global.PaperType=3
			if (lvl == 3.10) global.PaperType=4
            room_goto(roomPaper)
        }
    }
}
if transition == 1 or transition == 2{
    warp_alpha-=1/60
    if warp_alpha<=0 transition =0
}

if portal=2{
    warp_alpha+=1/90
    if !travel_sound_played {
        audio_play_sound(sndTravel,10,0)
        travel_sound_played=1
    }
    if warp_alpha>=1{
        switch (code_to_chapter(lvl)){
            case 1:room_goto(roomHalloweenMap)break;
            case 2:room_goto(roomDreamlandMap)break;
            case 3:room_goto(roomTeruharijouMap)break;
			case 4:room_goto(roomMausoleumMap)break;
        }
    }
}
if showLevelName=1 and death=0 
{
	//Level Names
	var levelname = "";
	if lvl=-1 levelname="沙盒"
	if lvl=0{
	    if branch=0 levelname=strLevelNameTutorial
	    if branch=1 levelname=strLevelName[0]
	}
	if (code_to_chapter(lvl) > 0)
	{
		if !endless
		{
			levelname=strLevelName[code_to_chapter(lvl)]+string_replace(strLevelDays,"{LEVEL}",string(code_to_level(lvl)))
		}
		else
		{
			if EnemyController.total_rounds>0
			{
				levelname=strLevelName[code_to_level(lvl)]+string_replace(strLevelRounds,"{ROUNDS}",string(EnemyController.total_rounds))
			}
			else
			{
				levelname=strLevelName[code_to_level(lvl)]
			}
		}
	}

	draw_set_font(fntYahei18)
    var lnx,lny;
    if !instance_exists(FlagMeter) 
        lnx=camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-5
    else
        lnx=FlagMeter.x-5
        
    lny=camera_get_view_height(view_camera[0])-42+camera_get_view_y(view_camera[0])
    
    draw_set_halign(fa_right)
	draw_set_color(make_color_rgb(61,49,8))
    draw_text(lnx+1,lny+1,levelname)
	draw_set_color(make_color_rgb(165,120,20))
    draw_text(lnx,lny,levelname)
	
	var dif_text,dif_x,dif_y;
	dif_x = camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-5
	dif_y = 40+camera_get_view_y(view_camera[0])
	dif_text = ""
	if (LevelMain.difficulty == game_difficulty.Easy) dif_text = strEasy
	if (LevelMain.difficulty == game_difficulty.Normal) dif_text = strNormal
	if (LevelMain.difficulty == game_difficulty.Hard) dif_text = strHard
	
	draw_set_font(fntYahei16)
	draw_set_color(make_color_rgb(61,49,8))
    draw_text(dif_x+1,dif_y+1,dif_text)
	draw_set_color(make_color_rgb(165,120,20))
    draw_text(dif_x,dif_y,dif_text)
	
	
	draw_set_color(c_white)
    draw_set_font(fntArial12)
	
	
}

if lvl == -1 draw_text(level_left_border,100,"global.TimeStopping = "+string(is_time_stopping()))

