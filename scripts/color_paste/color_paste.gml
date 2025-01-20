/// @param dest_color
/// @param source_color
/// @param source_alpha

var Rn,Gn,Bn,Rs,Gs,Bs,As,Rd,Gd,Bd;

Rd=color_get_red(argument0)
Gd=color_get_green(argument0)
Bd=color_get_blue(argument0)
Rs=color_get_red(argument1)
Gs=color_get_green(argument1)
Bs=color_get_blue(argument1)
As=argument2;


Rn = clamp(Rs * As + Rd * (1.0 - As), 0, 255);
Gn = clamp(Gs * As + Gd * (1.0 - As), 0, 255);
Bn = clamp(Bs * As + Bd * (1.0 - As), 0, 255);
                 
return make_color_rgb(Rn,Gn,Bn);
