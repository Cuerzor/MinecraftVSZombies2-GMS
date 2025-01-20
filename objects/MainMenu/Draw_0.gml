switch b{
    case 0:draw_sprite(bgMenuSunrise,0,0,0)
    break;
    case 1:draw_sprite(bgMenuDay,0,0,0)
    break;
    case 2:draw_sprite(bgMenuSunset,0,0,0)
    break;
    case 3:draw_sprite(bgMenuNight,0,0,0)
    break;
    case 4:draw_sprite(bgMenuDark,0,0,0)
    break;
    }
if global.Name!="" {
    draw_set_color(c_black)
    draw_text(260,111,global.Name)
    draw_set_color(c_white)
}

