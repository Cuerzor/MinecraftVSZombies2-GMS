
var i;
global.Name=save_read_user(userPath, UserSave.Name,"")

global.ClearedLevels = save_read_user(userPath, UserSave.ClearedLevels,0)
global.AllCleared = (get_next_level(12)>=12);

global.LevelLocked=save_read_user(userPath, UserSave.LevelLocked,0)
global.Cards=save_read_user(userPath, UserSave.Cards,4)
global.CardSlots=save_read_user(userPath, UserSave.CardSlots,6)
global.StarShardSlots=save_read_user(userPath, UserSave.StarShardSlots,3)
global.Money=save_read_user(userPath, UserSave.Money,0)
global.ClearedCrushers=save_read_user(userPath, UserSave.ClearedCrushers,0)
global.ObsidianFirstAidGot=save_read_user(userPath, UserSave.ObsidianFirstAidGot,false)
for (i=0;i<16;i++) {
    global.Taboo[i]=save_read_user(userPath, UserSave.Taboo1 + i,0)
}
global.CommandBlockGot = save_read_user(userPath, UserSave.CommandBlockGot, false);
global.ZombiesMet = save_read_user(userPath, UserSave.ZombiesMet,4)
global.RecordedZombies=save_read_user(userPath, UserSave.RecordedZombies,4)



global.MoneyFound=save_read_user(userPath, UserSave.MoneyFound,0)
global.AlmanacFound=save_read_user(userPath, UserSave.AlmanacFound,0)
global.StoreFound=save_read_user(userPath, UserSave.StoreFound,0)
global.StoreLevel=save_read_user(userPath, UserSave.StoreLevel,0)
global.StarShardFound=save_read_user(userPath, UserSave.StarShardFound,0)

global.DriveFound=save_read_user(userPath, UserSave.DriveFound,0)
global.MinigameFound=save_read_user(userPath, UserSave.MinigameFound,0)
global.FrankensteinFound=save_read_user(userPath, UserSave.FrankensteinFound,0)

for (i=global.MusicCount;i>=1;i--){
	global.UnlockedMusic[i]=save_read_user(userPath, UserSave.UnlockedMusics + i,0)
	if i<=23 global.UnlockedMusic[i] = 1
}

global.GensokyoFound=save_read_user(userPath, UserSave.GensokyoEntered,0)
global.KourindouFound=save_read_user(userPath, UserSave.KourindouEntered,0)
global.ReadyToTeruharijou=save_read_user(userPath, UserSave.ReadyToTeruharijou,0)
global.TeruharijouVisited=save_read_user(userPath, UserSave.TeruharijouVisited,0)
global.KourindouPlot=save_read_user(userPath, UserSave.KourindouPlot,0)

global.TeruharijouLeft=save_read_user(userPath, UserSave.TeruharijouLeft,0)
global.MausoleumVisited=save_read_user(userPath, UserSave.MausoleumVisited,0)

/*
for (i=1;i<=4;i+=1) {
    for (j=1;j<=9;j+=1) {
        global.ItemSlot[(i-1)*9+j]=ini_read_real("Inventroy","Slot"+string((i-1)*9+j),0)
        global.ItemSlotCount[(i-1)*9+j]=ini_read_real("Inventroy","Count"+string((i-1)*9+j),0)
    }
}
*/
global.InstantActivation=save_read_user(userPath, UserSave.InstantActivation,0)

global.LastMap=save_read_user(userPath, UserSave.LastMap,MapRoom.Halloween)

if (global.LastMap < 0 or global.LastMap > MapRoom.Mausoleum)
	global.LastMap = MapRoom.Halloween
