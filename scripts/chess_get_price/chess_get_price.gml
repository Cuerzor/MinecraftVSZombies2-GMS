var prc;
prc=9990
if (argument0 > 0 and argument0 < 121)
{
	prc = card_get_price(argument0);
}
switch argument0{
	case 32: prc = 150; break;
}
return prc;
