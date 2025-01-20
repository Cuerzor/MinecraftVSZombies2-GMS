var snd;
//石头
snd=1
switch argument0{

//无
case 20:snd = 0;break;
//草
case 4:case 9:case 13:case 30:snd=2 break;
//玻璃
case 7:case 19:snd=3 break;
//木头
case 10:case 12:case 21:case 24:case 29: case WeaponType.GunpowderBarrel:
	snd=4 
	break;
//磁暴线圈
case 26: snd=5  break;
//闪电结界
case WeaponType.LightningOrb: snd=6; break;

}
return snd;
