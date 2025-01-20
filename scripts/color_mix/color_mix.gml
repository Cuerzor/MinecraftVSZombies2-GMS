/// @param color1
/// @param color2

var Rn,Gn,Bn,Rs,Gs,Bs,Rd,Gd,Bd,As;

Rd=color_get_red(argument0)
Gd=color_get_green(argument0)
Bd=color_get_blue(argument0)
Rs=color_get_red(argument1)
Gs=color_get_green(argument1)
Bs=color_get_blue(argument1)

Rn = round(Rs * Rd /255)
Gn = round(Gs * Gd /255)
Bn = round(Bs * Bd /255)
                 
return make_color_rgb(Rn,Gn,Bn)
