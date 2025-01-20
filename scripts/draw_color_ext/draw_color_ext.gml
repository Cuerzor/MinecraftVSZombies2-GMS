/// @param sprite
/// @param subimg
/// @param x
/// @param y
/// @param xscale
/// @param yscale
/// @param rot
/// @param col
/// @param alpha
/// @param white_alpha
/// @param magenta_alpha


var alp,i;

for (i=0;i<4;i+=1){
    switch (i){
        case 0:
            alp=argument[8]
			if command == 1 shader_set(shdrCommandBlock)
        break;
		case 1:
            alp=argument[9]
            shader_set_pure_color(c_white)
        break;
        case 2:
            alp=argument[10]
            shader_set_pure_color(make_color_rgb(255,0,255))
        break;
		case 3:
            alp=curtain_alpha
            shader_set_pure_color(c_black)
        break;
    }
    if alp <=0 continue;
	
	draw_sprite_ext(argument[0],argument[1],argument[2],argument[3],argument[4],argument[5],argument[6],argument[7],alp)
	shader_reset();
}
shader_reset();