var text;
text="58忘了更新字典啦！";
switch argument0{

case -3: text = strBuyPearlTooltip;break;
case -2: text = strLengthenBoardTooltip;break;
case -1: text = strPearlReturnTooltip;break;

default : text = WeaponTooltip[argument0];
}
return text;
