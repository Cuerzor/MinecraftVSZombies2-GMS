var extra;
extra=""

switch argument0{
    case 101:extra=string_replace(strRequiresWeapon,"{WEAPON}",WeaponName[1])
    break;
    case 102:extra=string_replace(strRequiresWeapon,"{WEAPON}",WeaponName[15])
    break;
    case 103:extra=string_replace(strRequiresWeapon,"{WEAPON}",WeaponName[21])
    break;
    case 115:extra=string_replace(strRequiresWeapon,"{WEAPON}",WeaponName[22])
    break;
}

return extra;
