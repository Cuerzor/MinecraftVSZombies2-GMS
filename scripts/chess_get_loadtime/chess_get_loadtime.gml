var time;
time=10
if (argument0 > 0 and argument0 < 121)
{
	time = card_get_cooldown(argument0);
}
switch argument0{
	case 32: time = 3; break;
}
return time;
