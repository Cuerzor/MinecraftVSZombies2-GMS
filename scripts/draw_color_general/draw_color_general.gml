/// @param sprite
/// @param subimg
/// @param left
/// @param top
/// @param width
/// @param height
/// @param x
/// @param y
/// @param xscale
/// @param yscale
/// @param rot
/// @param c1
/// @param c2
/// @param c3
/// @param c4
/// @param alpha
/// @param white_alpha
/// @param magenta_alpha

var alp,i;

for (i=0;i<4;i+=1){
    switch (i){
        case 0:
            alp=argument[12]
			if command == 1 shader_set(shdrCommandBlock)
        break;
        case 1:
            alp=argument[13]
            shader_set_pure_color(c_white)
        break;
        case 2:
            alp=argument[14]
            shader_set_pure_color(make_color_rgb(255,0,255))
        break;
		case 3:
            alp=curtain_alpha
            shader_set_pure_color(c_black)
        break;
    }
    if alp <=0 continue;
	
    draw_sprite_general(argument[0],argument[1],argument[2],argument[3],argument[4],argument[5],argument[6],argument[7],argument[8],argument[9],argument[10],argument[11],argument[11],argument[11],argument[11],alp)
}
shader_reset();
