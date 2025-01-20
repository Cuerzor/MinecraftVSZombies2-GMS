
usersPath = working_directory+"users.dat";

global.TotalPlayers = 0;
global.MaxNumber = 0;
for (var i = 1;i<=255;i+=1){
    if (file_exists("user_"+string(i)+".dat")) {
        global.TotalPlayers += 1;
        if (i > global.MaxNumber)
			global.MaxNumber = i;
    }
}


global.RunningPlayer=save_read_users(UsersSave.RunningPlayer,1)
userPath = working_directory+"user_"+string(global.RunningPlayer)+".dat";
if (!file_exists(userPath) )
{
	for (var i=1;i<=255;i+=1){
	    if file_exists("user_"+string(i)+".dat") {
	        global.RunningPlayer=i
	        break;
	    }
	}
}
userPath=working_directory+"user_"+string(global.RunningPlayer)+".dat"
global.MusicVolume = save_read_users(UsersSave.MusicVolume,100)
global.MusicVolume = max(0,min(100,global.MusicVolume))

global.SoundVolume = save_read_users(UsersSave.SoundVolume,100)
global.SoundVolume = max(0,min(100,global.SoundVolume))
audio_master_gain(global.SoundVolume/100)

global.Fullscreen = save_read_users(UsersSave.Fullscreen,1)
if window_get_fullscreen() != global.Fullscreen{
	window_set_fullscreen(global.Fullscreen)
	with Capiton alarm[0]=2
}
global.DynamicEffect = save_read_users(UsersSave.DynamicEffect,1)
global.AllowLighting = save_read_users(UsersSave.AllowLighting,1)
global.AntiAliasingLevel =save_read_users(UsersSave.AntiAliasingLevel,12)
global.Difficulty =save_read_users(UsersSave.Difficulty,game_difficulty.Normal)
global.OverwatchSoundOpen = save_read_users(UsersSave.OverwatchSoundOpen,0)

