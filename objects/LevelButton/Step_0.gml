var i;
i= 1

switch room{
    case roomHalloweenMap:i = 1;break;
    case roomDreamlandMap:i = 2;break;
    case roomTeruharijouMap:i = 3;break;
	case roomMausoleumMap:i = 4;break;
}


if level<get_next_level(i) image_index=1
if level=get_next_level(i) image_index=0
if level<=get_next_level(i){
	if level=6 image_index=3
	if level=11 image_index=4
}
if level>get_next_level(i) or (level=get_next_level(i) and global.LevelLocked) image_index=2