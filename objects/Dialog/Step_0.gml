if type == 7{
	var nobeater = 0;
		for(var i = 1;i<=4;i++){
			if NoBeater[i] {
				nobeater = 1
				subtype = 1
				category = i
				break;
			}
		}
		if !nobeater{
			if NoProducer subtype = 2
			else if NoSmallDispenser subtype = 3
			else {
				var nobase=0;
				for(var i = 1;i<=16;i++){
					if NoUpgradeBase[i] {
						nobase = 1
						subtype = 4
						category = i
						break;
					}
				}
				if !nobase{
					if NoWaterWeapon subtype = 5
					else if NoGlowstoneDust subtype = 6
					else {
						Button.stop=0
						Card.stop=0
						card_confirm();
						instance_destroy()
					}
				}
			}
		}
	switch subtype{
		case 1:
			if category = 1 EnemyName=ZombieName[6]
			else if category = 2 EnemyName=strLowEnemy
			else if category = 3 EnemyName=strFlyingEnemy
			else if category = 4 EnemyName=strBackAttacker
			txt=string_replace(strWeaponChooserStrikerWarning,"{ENEMY_NAME}",string(EnemyName))
		break;
		case 2:txt=strWeaponChooserRedstoneWarning
		break;
		case 3:txt=strWeaponChooserSmallDispenserWarning
		break;
		case 4:
			if category = 1 {UpgradeBase=WeaponName[1];UpgradeTo=WeaponName[101]}
			if category = 2 {UpgradeBase=WeaponName[15];UpgradeTo=WeaponName[102]}
			if category = 3 {UpgradeBase=WeaponName[21];UpgradeTo=WeaponName[103]}
			if category = 4 {UpgradeBase="";UpgradeTo=WeaponName[104]}
			if category = 5 {UpgradeBase="";UpgradeTo=WeaponName[105]}
			if category = 6 {UpgradeBase="";UpgradeTo=WeaponName[106]}
			if category = 7 {UpgradeBase="";UpgradeTo=WeaponName[107]}
			if category = 8 {UpgradeBase="";UpgradeTo=WeaponName[108]}
			if category = 9 {UpgradeBase="";UpgradeTo=WeaponName[109]}
			if category = 10 {UpgradeBase="";UpgradeTo=WeaponName[110]}
			if category = 11 {UpgradeBase="";UpgradeTo=WeaponName[111]}
			if category = 12 {UpgradeBase="";UpgradeTo=WeaponName[112]}
			if category = 13 {UpgradeBase="";UpgradeTo=WeaponName[113]}
			if category = 14 {UpgradeBase="";UpgradeTo=WeaponName[114]}
			if category = 15 {UpgradeBase=WeaponName[22];UpgradeTo=WeaponName[115]}
			if category = 16 {UpgradeBase="";UpgradeTo=WeaponName[116]}
			txt=string_replace(string_replace(strWeaponChooserTabooWarning,"{BASE_NAME}",string(UpgradeBase)),"{WEAPON_NAME}",string(UpgradeTo))
		break;
		case 5:txt=strWeaponChooserWaterWarning
		break;
		case 6:txt=strWeaponChooserNightWarning
		break;
	}
}


GoodName = "皇帝的新衣"
if type =9{
    if goods=1 GoodName=string_replace(strStoreCardSlot,"{SLOT_COUNT}",string(global.CardSlots+1))
    if goods=2 GoodName=string_replace(strStoreStarShardSlot,"{SLOT_COUNT}",string(global.StarShardSlots+1))
	if goods=3 GoodName=strObsidianFirstAid;
    if goods=5 GoodName=WeaponName[101]
    if goods=6 GoodName=WeaponName[102]
    if goods=7 GoodName=WeaponName[103]
    txt=string_replace(strPurchaseConfirm,"{GOOD_NAME}",GoodName)
}


