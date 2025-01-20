/// @param point_x
/// @param point_y
/// @param center_x
/// @param center_y
/// @param hradius
/// @param vradius

var point_x,point_y,center_x,center_y,hradius,vradius,
longer_radius,shorter_radius,quotient;
point_x = argument0;
point_y = argument1;
center_x = argument2;
center_y = argument3;
hradius = argument4;
vradius = argument5;

longer_radius = max(hradius,vradius);
shorter_radius = min(hradius,vradius);

quotient = longer_radius / shorter_radius;

if shorter_radius = hradius{
    point_x *= quotient
    center_x *= quotient
}else{
    point_y *= quotient
    center_y *= quotient
}

return point_distance(point_x,point_y,center_x,center_y) <= longer_radius;
