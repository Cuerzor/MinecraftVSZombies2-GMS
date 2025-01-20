var i;
i= 3
open = 0
switch room{
    case roomTeruharijouMap:
		if (get_next_level(3)>9)
			open = true;
	break;
	case roomMausoleumMap:
		if (get_next_level(4)>9)
			open = true;
	break;
}

shake_timer = timer_go(shake_timer)
if shake_timer<=0{
	shake_timer = 3
	shake = irandom((2+1)*15-1)
}