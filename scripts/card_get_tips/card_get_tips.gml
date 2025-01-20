var tips;
tips=""

if ((argument0=4 or argument0=15 or argument0=22 or argument0=23 or argument0=24 or argument0=103 or argument0=115) and LevelMain.stage=7) 
or (argument0=7 and LevelMain.time=1) 
or ((argument0=13 or argument0=16) and LevelMain.stage!=7 and LevelMain.stage!=2 and LevelMain.stage!=9)
or (argument0=32 and LevelMain.stage != 4) {    
    tips=strNotRecommendedForLevel
}else if ((argument0=5 or argument0=6 or argument0=10 or argument0=25) and LevelMain.time=1)
tips=strNocturnalWarning

return tips;
