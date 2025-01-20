click_to_continue = 1

if room == roomPlotRoom{
    position = 5
}else if room == roomRumourCrusher{
    position = 4
}else if room=roomStore{
    position = 3
	if floor(global.Plot)!=14 click_to_continue = 0
}else if room=roomPaper{
    position = 2
}else if instance_exists(Map){
    position = 1
}else 
    position = 0

if (text_gradual == 1)
{
	if (text_length < string_length(txt))
	{
		text_length += text_gradual_speed;
		click_to_continue = 0
	}
}


if (showing_background)
{
	background_alpha += 1/30;
	background_alpha = min(background_alpha, 1)
}
else
{
	background_alpha -= 1/30;
	background_alpha = max(background_alpha, 0)
	if (background_alpha = 0)
	{
		background_sprite = noone;
	}
}

chr_number=0
var i;
for(i=0;i<maxNumber-1;i+=1){
    if chr_exists[i] chr_number+=1// and chr_stat[i] != 2 
	
    if !chr_exists[i]{
        chr_image[i]=0      //ı
        chr_position[i]=-1  //λ
        chr_x[i]=0          //Xֵ
        chr_y[i]=0          //Yֵ
        chr_alpha[i]=1      //Ĳ͸
        chr_saying[i]=false //Ƿ˵
        chr_stat[i]=0       //״̬
        chr_xscale[i]=1
    }else{
        chr_xscale[i]=1
        if chr_position[i]=-1 chr_xscale[i]=-1
    }
	if !showBubble  chr_saying[i]=false
}
    
switch bubble_position{
    case -1:
        bubble_x=camera_get_view_x(view_camera[0])+200
        bubble_y=camera_get_view_y(view_camera[0])+200
    break;
    case 0:
        bubble_x=camera_get_view_x(view_camera[0])+400
        bubble_y=camera_get_view_y(view_camera[0])+600
    break;
    case 1:
        bubble_x=camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-200
        bubble_y=camera_get_view_y(view_camera[0])+200
    break;
    case 2:
        bubble_x=camera_get_view_x(view_camera[0])+400
        bubble_y=camera_get_view_y(view_camera[0])+200
    break;
	case 3:
        bubble_x=camera_get_view_x(view_camera[0])+400
        bubble_y=camera_get_view_y(view_camera[0])+600+22
    break;
}

if global.Plot <=0 {
    if global.KourindouPlot global.Plot = 14.01+global.KourindouPlot/100
}



if position == 3 {
    if global.Plot = 0{
        if Store.kourindou{
            if !chr_exists[3] character_create(3,0,-1)
            
        }
        else{
            if !chr_exists[0] character_create(0,0,-1)
        }
        
        if bubble_position = -1{
        
        with (Goods) 
		{	
			if (instance_position(mouse_x,mouse_y,id) and !stop) 
				goods=1
		}
        if goods==1 {
            if Store.kourindou
                txt = strTokikoInstruction[order]
            else
                txt = strVillagerInstruction[order]
            alarm[2]=600;
            alarm[3]=-1;
            showBubble=1;
            interval_timer = 600
            saying_timer = 0
        }else {
            order=0
            if interval_timer > 0 interval_timer -= 1
            if saying_timer > 0 saying_timer -= 1
    
    
            showBubble = saying_timer > 0
    
    
            if (interval_timer == 0){
                saying_timer = 150
                interval_timer = 300
                var text;
                text=irandom(6)
                if !Store.kourindou{
                    txt = strVillagerChat[text]
                    switch text{
                        case 0:audio_play_sound(sndShort3,10,0)break;
                        case 1:audio_play_sound(sndLong3,10,0)break;
                        case 2:case 5:audio_play_sound(sndLong2,10,0)break;
                        case 3:audio_play_sound(sndSc1,10,0)break;
                        case 4:audio_play_sound(sndElong2,10,0)break;
                        case 6:audio_play_sound(sndLong1,10,0)break;
                    }
                }else{
                    txt = strTokikoChat[text]
                    audio_play_sound(sndTalk,10,0)
                }
            }
            }
        }
    }
}


    


for(i=0;i<maxNumber-1;i+=1){
    if chr_exists[i]{
        if chr_stat[i]=0 or chr_stat[i]=2{

            var spx,spy,targetx,targety,originx,originy;
            
            
            if chr_position[i]=-1 
                originx=0
            if chr_position[i]=1 
                originx=camera_get_view_width(view_camera[0])
                    
            originy=337
            
            if chr_saying[i] and !(room==roomStore and floor(global.Plot) != 14){
                if chr_position[i]=-1 
                    targetx=min(sprite_get_width(chr_sprite[i]),300)+30
                else 
                    targetx=camera_get_view_width(view_camera[0])-min(sprite_get_width(chr_sprite[i]),300)-30
                
                targety=214-15
            }else{
                if chr_position[i]=-1 
                    targetx=min(sprite_get_width(chr_sprite[i]),300)
                else 
                    targetx=camera_get_view_width(view_camera[0])-min(sprite_get_width(chr_sprite[i]),300)
                
                targety=214
            }
                
            
            if chr_stat[i]=0{
                spx=(targetx-chr_relative_x[i])/3
                spy=(targety-chr_relative_y[i])/3
                if sqrt(sqr(spx)+sqr(spy))<0.001 chr_stat[i]=0
            }else{
                spx=(originx-chr_relative_x[i])/3
                spy=(originy-chr_relative_y[i])/3
                if sqrt(sqr(spx)+sqr(spy))<0.001 chr_exists[i]=0
            }
            chr_relative_x[i]+=spx
            chr_relative_y[i]+=spy
            chr_alpha[i]=point_distance(originx,originy,chr_relative_x[i],chr_relative_y[i])
                /point_distance(originx,originy,targetx,targety)
            
            chr_x[i] =camera_get_view_x(view_camera[0])+chr_relative_x[i]
            chr_y[i] =camera_get_view_y(view_camera[0])+chr_relative_y[i]
        }
        //Falling
        if chr_stat[i]==3 {
            chr_alpha[i]-=1/10
            if chr_alpha[i]<=0{
                character_effect(sndFallDown,0,15,0)
                chr_exists[i] = 0;
            }
        }
    }
}

if showBubble{
    if (bubble_position !=1){
        if bubble_xscale<1 bubble_xscale+=1/3
    }else {
        if bubble_xscale>-1 bubble_xscale-=1/3
    }
    if bubble_yscale<1 bubble_yscale+=1/3
}else{
    bubble_xscale=0
    bubble_yscale=0
}

if (talking)
{
	txt = character_dialogs(place,time,order);
}

