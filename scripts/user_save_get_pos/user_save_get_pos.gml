/// @params save
var pos = 0;
enum UserSave
{
	Name,
	ClearedLevels,
	LevelLocked,
	Cards,
	CardSlots,  
	StarShardSlots,
	Money,
	ClearedCrushers,  
	ObsidianFirstAidGot,  
	Taboo1,
	Taboo2,
	Taboo3,
	Taboo4,
	Taboo5,
	Taboo6,
	Taboo7,
	Taboo8,
	Taboo9,
	Taboo10,
	Taboo11,
	Taboo12,
	Taboo13,
	Taboo14,
	Taboo15,
	Taboo16,
	CommandBlockGot,  
	ZombiesMet,
	RecordedZombies,
	MoneyFound,
	AlmanacFound,
	StoreFound,
	StoreLevel,
	StarShardFound,
	DriveFound,
	MinigameFound,
	FrankensteinFound,
	GensokyoEntered,
	KourindouEntered,
	ReadyToTeruharijou,
	TeruharijouVisited,
	KourindouPlot,
	TeruharijouLeft,
	MausoleumVisited,
	InstantActivation,
	LastMap,
	UnlockedMusics = 1024
}

if (argument0 <= 1024)
{
	switch (argument0)
	{
		case UserSave.Name: pos = 1; break;
		case UserSave.ClearedLevels: pos = 22; break;
		case UserSave.LevelLocked: pos = 24; break;
		case UserSave.Cards: pos = 26; break;
		case UserSave.CardSlots: pos = 28; break;
		case UserSave.StarShardSlots: pos = 30; break;
		case UserSave.Money: pos = 32; break;
		case UserSave.ClearedCrushers: pos = 36; break;
		case UserSave.ObsidianFirstAidGot: pos = 38; break;
		case UserSave.Taboo1: pos = 40; break;
		case UserSave.Taboo2: pos = 42; break;
		case UserSave.Taboo3: pos = 44; break;
		case UserSave.Taboo4: pos = 46; break;
		case UserSave.Taboo5: pos = 48; break;
		case UserSave.Taboo6: pos = 50; break;
		case UserSave.Taboo7: pos = 52; break;
		case UserSave.Taboo8: pos = 54; break;
		case UserSave.Taboo9: pos = 56; break;
		case UserSave.Taboo10: pos = 58; break;
		case UserSave.Taboo11: pos = 60; break;
		case UserSave.Taboo12: pos = 62; break;
		case UserSave.Taboo13: pos = 64; break;
		case UserSave.Taboo14: pos = 66; break;
		case UserSave.Taboo15: pos = 68; break;
		case UserSave.Taboo16: pos = 70; break;
		case UserSave.CommandBlockGot: pos = 72; break;
		case UserSave.ZombiesMet: pos = 74; break;
		case UserSave.RecordedZombies: pos = 76; break;
		case UserSave.MoneyFound: pos = 78; break;
		case UserSave.AlmanacFound: pos = 80; break;
		case UserSave.StoreFound: pos = 82; break;
		case UserSave.StoreLevel: pos = 84; break;
		case UserSave.StarShardFound: pos = 86; break;
		case UserSave.DriveFound: pos = 88; break;
		case UserSave.MinigameFound: pos = 90; break;
		case UserSave.FrankensteinFound: pos = 92; break;
		case UserSave.GensokyoEntered: pos = 94; break;
		case UserSave.KourindouEntered: pos = 96; break;
		case UserSave.ReadyToTeruharijou: pos = 98; break;
		case UserSave.TeruharijouVisited: pos = 100; break;
		case UserSave.KourindouPlot: pos = 102; break;
		case UserSave.TeruharijouLeft: pos = 104; break;
		case UserSave.MausoleumVisited: pos = 106; break;
		case UserSave.InstantActivation: pos = 108; break;
		case UserSave.LastMap: pos = 110; break;
	}
}
else
{
	pos = (argument0 - 1024)*2 + 1024
}
	
	
return pos;