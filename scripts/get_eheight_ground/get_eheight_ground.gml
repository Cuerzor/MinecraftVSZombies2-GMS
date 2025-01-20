/// @param x
/// @param z

var e;
e=0
if LevelMain.stage = 3{
    if argument0<=level_left_border + level_border_width+400 and argument0>=level_left_border + level_border_width 
		e=-0.2*argument0 + 80 + 0.2*(level_left_border + level_border_width)
    else if argument0<=level_left_border + level_border_width e=80
}
return e;