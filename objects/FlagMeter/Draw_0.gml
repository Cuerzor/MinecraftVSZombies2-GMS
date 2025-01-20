if instance_exists(Blindness) exit;

x = camera_get_view_x(view_camera[0]) + 624
y = camera_get_view_y(view_camera[0]) + 570

draw_self()

var boss;
boss=0

if instance_exists(Frankenstein) boss=1
if instance_exists(Nightmare) if Nightmare.debuted = 1 boss=2
if instance_exists(Wakasagihime) boss=3
if instance_exists(Sekibanki) boss=4
if instance_exists(Kagerou) boss=5
if instance_exists(Seija) boss=6
if instance_exists(Wither) if Wither.debuted == 1 boss=7

image_index=boss
var i;

switch (boss){
    case 0:
        draw_sprite_part_ext(sprMeterBar,0,icon_x-4,1,124-icon_x,8,x+icon_x,y+6,image_xscale,image_yscale,image_blend,image_alpha)
        
        if LevelMain.stage!=13{
            for(i=0; i<huge_wave_count; i++){
                draw_sprite(sprFlagPole,0,x+banner_x[i],y+14)
                draw_sprite(sprBanner,0,x+banner_x[i],y+banner_y[i])
            }
        }
        draw_sprite(sprMeterIcon,0,x+icon_x,y+10)
    break;
    case 1:
        draw_sprite_part_ext(sprMeterBar,1,0,1,Frankenstein.HP/Frankenstein.maxHP*120,8,x+5,y+6,image_xscale,image_yscale,image_blend,image_alpha)
    break;
    case 2:
        draw_sprite_part_ext(sprMeterBar,2,0,1,Nightmare.HP/Nightmare.maxHP*120,8,x+5,y+6,image_xscale,image_yscale,image_blend,image_alpha)
    break;
    case 3:
        draw_sprite_part_ext(sprMeterBar,3,0,1,Wakasagihime.HP/Wakasagihime.maxHP*120,8,x+5,y+6,image_xscale,image_yscale,image_blend,image_alpha)
    break;
    case 4:
        draw_sprite_part_ext(sprMeterBar,4,0,1,Sekibanki.HP/Sekibanki.maxHP*120,8,x+5,y+6,image_xscale,image_yscale,image_blend,image_alpha)
        draw_sprite(sprMeterIcon,1,x+5+Sekibanki.HP/Sekibanki.maxHP*120,y+10)
    break;
	case 5:
        draw_sprite_part_ext(sprMeterBar,5,0,1,Kagerou.HP/Kagerou.maxHP*120,8,x+5,y+6,image_xscale,image_yscale,image_blend,image_alpha)
    break;
	case 6:
        draw_sprite_part_ext(sprMeterBar,6,0,1,Seija.HP/Seija.maxHP*120,8,x+5+(1-Seija.HP/Seija.maxHP)*120,y+6,image_xscale,image_yscale,image_blend,image_alpha)
    break;
	case 7:
        draw_sprite_part_ext(sprMeterBar,7,0,0,Wither.HP/Wither.maxHP*120,11,x+4,y+4,image_xscale,image_yscale,image_blend,image_alpha)
    break;
}

draw_set_alpha(1)

