if LevelMain.death or LevelMain.pausing or ( LevelMain.choosing) and pausable exit;
var mov;
mov=1
if !instance_exists(Pearl) {
    with SupernaturalPearl 
    if moving<=mov {
        other.Pearl=id
        mov=moving
    }
}
var upper_limit = 32+(bbox_bottom-bbox_top)/2,
	lower_limit = 632-(bbox_bottom-bbox_top)/2;
x=mouse_x
z=mouse_y+32
x=min(max(x,level_left_border + level_border_width),level_left_border +800)
z=min(max(z,upper_limit+height),lower_limit+height)

