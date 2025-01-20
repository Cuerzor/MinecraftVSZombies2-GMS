pointing=0
//Choose Cards
var i,j,origin_x,origin_y,obj_x,obj_y,cardType,crd;
origin_x=26
origin_y=46 +40

if (page==0){
    
    for (i=1;i<=4;i+=1){
        obj_x=origin_x+(i-1)*48
        obj_y=origin_y
        cardType=i
        if mouse_x>=obj_x and mouse_y>=obj_y and mouse_x<obj_x+48 and mouse_y<obj_y+72{
                pointing=1
                if mouse_check_button_pressed(mb_left){
                    type=cardType
                    audio_play_sound(sndTap,10,0)
                }
            }
        }
    
    for (j=1;j<=4;j+=1){
        for (i=1;i<=8;i+=1){
            obj_x=origin_x+(i-1)*48
            obj_y=origin_y+72*j
            cardType=j*8+i-4
        
            if get_level_cards(j)>=i
            if mouse_x>=obj_x and mouse_y>=obj_y and mouse_x<obj_x+48 and mouse_y<obj_y+72{
                pointing=1
                //Pickup Cards
                if mouse_check_button_pressed(mb_left){
                    type=cardType
                    audio_play_sound(sndTap,10,0)
                }
            }
        }
    }
}
    
if (page==1){
    for (j=1;j<=5;j+=1){
        for (i=1;i<=8;i+=1){
            obj_x=origin_x+(i-1)*48
            obj_y=origin_y+72*(j-1)
            cardType=j*8+i+32-4
        
            if get_level_cards(j+6)>=i
            if mouse_x>=obj_x and mouse_y>=obj_y and mouse_x<obj_x+48 and mouse_y<obj_y+72{
                pointing=1
                //Pickup Cards
                if mouse_check_button_pressed(mb_left){
                    type=cardType
                    audio_play_sound(sndTap,10,0)
                }   
            }
        }
    }
}

if (page==2){
    for (j=1;j<=3;j+=1){
        for (i=1;i<=8;i+=1){
            obj_x=origin_x+(i-1)*48
            obj_y=origin_y+72*(j-1)
            cardType=j*8+i+72-4
        
            if get_level_cards(j+6)>=i
            if mouse_x>=obj_x and mouse_y>=obj_y and mouse_x<obj_x+48 and mouse_y<obj_y+72{
                pointing=1
                //Pickup Cards
                if mouse_check_button_pressed(mb_left){
                    type=cardType
                    audio_play_sound(sndTap,10,0)
                }   
            }
        }
    }
    
    for (j=1;j<=2;j+=1){
        for (i=1;i<=8;i+=1){
            obj_x=origin_x+(i-1)*48
            obj_y=origin_y+144+j*72
            cardType=i+100+(j-1)*8
        
            if global.Taboo[i-1+(j-1)*8]=1
            if mouse_x>=obj_x and mouse_y>=obj_y and mouse_x<obj_x+48 and mouse_y<obj_y+72{
                pointing=1
                //Pickup Cards
                if mouse_check_button_pressed(mb_left){
                    type=cardType
                    audio_play_sound(sndTap,10,0)
                }
            }
        }
    }
}
obj_x=origin_x+33-12
obj_y=origin_y+432-52
cardType=WeaponType.CommandBlock

if (global.CommandBlockGot)
{
    if mouse_x>=obj_x and mouse_y>=obj_y and mouse_x<obj_x+48 and mouse_y<obj_y+72{
        pointing=1
        //Pickup Cards
        if mouse_check_button_pressed(mb_left){
            type=cardType
            audio_play_sound(sndTap,10,0)
        }
    }
}