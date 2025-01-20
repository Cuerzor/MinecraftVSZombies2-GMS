Mech=1
pro_fire=0
pro_water=0
pro_electricity = 0
sleepable=1
nightUse=0
waterproof = 0
loyal = false;
shining = false;
fire_resistance = 0
shield = 0

var i;
i=argument0


if i=2 or i=3 or i=4 
or i=7 or i=9 or i=10 or i=12 
or i=16 or i == 19 or i==20 
or i==22 or i==24 or i==25 or i == 27 or i == 28 
or i == 29 or i == 30 or i == 33 or i == WeaponType.LightningOrb or i == WeaponType.HellFire
or i == WeaponType.DesirePot
or i==115 or i==122 or i == WeaponType.GunpowderBarrel
    Mech=0

if i=2 or i=10 or i=18 or i == WeaponType.LightningOrb
    pro_fire=1
    
if i=10 or i == WeaponType.LightningOrb
    fire_resistance = 1

if i=13 or i=16 
    pro_water=1
	
if i=26 or i == WeaponType.LightningOrb
	pro_electricity = 1

if i==3 or i==4 
or i==7 or i==9 or i==12 
or i==13 or i=15 or i==19 or i==20 
or i==22 or i==24 or i==25 or i==27
or i==102 or i==115 or i==122 or i == WeaponType.LightningOrb{
    sleepable=0
}

if i=5 or i=6 or i=10 or i==25
    nightUse=1
    
if i == 4 
or i=7 or i=12 
or i=13 or i=15 or i == 16 or i==20 
or i==22 or i==24 or i==25 or i==28 or i==32
or i == 102 or i==115 or i==121 or i==122
    loyal = true;
    
if i == 2 or i == 7 or i == 10 or i == WeaponType.LightningOrb or i == WeaponType.HellFire
    shining = true;
	
if i == 3 or i == 19 or i == 27
	shield = 1
