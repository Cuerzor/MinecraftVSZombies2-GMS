/// @params save
enum UsersSave
{
	RunningPlayer,
	MusicVolume,
	SoundVolume,
	Fullscreen,
	DynamicEffect,
	AllowLighting,
	AntiAliasingLevel,
	Difficulty,
	OverwatchSoundOpen,
	TimeRoad
}
var pos = 0;
switch (argument0)
{
	case UsersSave.RunningPlayer: pos = 1; break;
	case UsersSave.MusicVolume: pos = 3; break;
	case UsersSave.SoundVolume: pos = 5; break;
	case UsersSave.Fullscreen: pos = 7; break;
	case UsersSave.DynamicEffect: pos = 9; break;
	case UsersSave.AllowLighting: pos = 11; break;
	case UsersSave.AntiAliasingLevel: pos = 13; break;
	case UsersSave.Difficulty: pos = 15; break;
	case UsersSave.OverwatchSoundOpen: pos = 17; break;
	case UsersSave.TimeRoad: pos = 19; break;
}
return pos;