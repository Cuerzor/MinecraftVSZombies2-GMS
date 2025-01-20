switch b{
    case 0: case 2: draw_sprite(bgStoreSun,0,0,0)
    break;
    case 1: draw_sprite(bgStoreDay,0,0,0)
    break;
    case 3: draw_sprite(bgStoreNight,0,0,0)
    break;
}
if kourindou draw_sprite(bgKourindou,0,0,0)

if floor(global.Plot)!=14 draw_sprite_ext(sprStore,0,386,172,1,1,0,c_white,image_alpha)

