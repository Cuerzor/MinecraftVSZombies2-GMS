globalvar WeaponName,WeaponTooltip,WeaponDescription,ZombieName,ZombieDescription,OtherName,
OtherDescription,CharacterName,CharacterDescription,strCost,strWaittime,strWaittimeShort,
strWaittimeLong,strWaittimeVeryLong,strPearlReturn,strPearlReturnTooltip,strLengthenBoard,
strLengthenBoardTooltip,strBuyPearl,strBuyPearlTooltip,RumourCardName,RumourCardTooltip;

for(i = 122;i >=1 ;i-=1){
    WeaponName[i] = "";
    WeaponTooltip[i] = "";
    WeaponDescription[i] = "";
}
RumourCardName = ds_map_create();
RumourCardTooltip = ds_map_create();
for(i = 27;i >= 1;i-=1){
    OtherName[i] = "";
    OtherDescription[i] = "";
}
for(i = 31;i >= 1;i-=1){
    CharacterName[i] = "";
    CharacterDescription[i] = "";
}
for(i = 66;i >= 1;i-=1){
    ZombieName[i] = "";
    ZombieDescription[i] = "";
}

strCost = "";
strWaittime = "";
strWaittimeShort = "";
strWaittimeLong = "";
strWaittimeVeryLong = "";
strPearlReturn = "";
strLengthenBoard = "";
strBuyPearl = "";
strPearlReturnTooltip = "";
strLengthenBoardTooltip = "";
strBuyPearlTooltip = "";


