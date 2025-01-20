var spr;
spr=sprQuestion
if (argument0 > 0 and argument0 < 121)
{
	spr = card_get_sprite(argument0);
}
switch argument0{
	case 121: spr=sprQuestion break;
}
return spr;
