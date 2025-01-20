var spr;
spr=sprQuestion
switch argument0{

case -3: spr=sprPearlAdd break;
case -2: spr=sprLengthAdd break;
case -1: spr=sprPearlBack break;

case 1: spr=sprDispenser break;
case 2: spr=sprFurnace break;
case 3: spr=sprObsidian break;
case 4: spr=sprMineTNT break;

case 5: spr=sprSmallDispenser break;
case 6: spr=sprMoonlightSensor break;
case 7: spr=sprGlowstone break;
case 8: spr=sprImpiston break;
case 9: spr=sprTNT break;
case 10: spr=sprSoulForge break;
case 11: spr=sprSilvenser break;
case 12: spr=sprMagichest break;

case 13: spr=sprLilyPad break;
case 14: spr=sprDrivenser break;
case 15: spr=sprGravityBlock break;
case 16: spr=sprVortexHopper break;
case 17: spr=sprPistenser break;
case 18: spr=sprTotenser break;
case 19: spr=sprDreamCrystal break;
case 20: spr=sprDreamSilk break;

case 21: spr=sprWoodenDropper break;
case 22: spr=sprSpikeBlock break;
case 23: spr=sprStoneDropper break;
case 24: spr=sprThunderDrum break;
case 25: spr=sprGoldenApple break;
case 26: spr=sprTeslaCoil break;
case 27: spr=sprStoneFence break;
case 28: spr=sprGiantBowl break;

case 29: spr=sprNoteBlock break;
case 30: spr=sprGravitationBomb break;
case 31: spr=sprDoublenser break;
case 32: spr=sprDevourer;break;
case 33: spr=sprNecrotombstone;break;
case WeaponType.LightningOrb: spr = sprLightningOrb; break;
case WeaponType.HellFire: spr = sprHellFire; break;
case WeaponType.DesirePot: spr = sprDesirePot; break;

case WeaponType.GunpowderBarrel: spr = sprGunpowderBarrel; break;

case 101: spr=sprSnipenser break;
case 102: spr=sprAntiGravityBlock break;
case 103: spr=sprGoldenDropper break;

case 115: spr=sprDiamondSpikes break;

case 122: spr=sprCommandBlock break;

}
return spr;
