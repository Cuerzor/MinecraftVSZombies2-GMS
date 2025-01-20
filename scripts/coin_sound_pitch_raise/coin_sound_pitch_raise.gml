/// @param audio
LevelMain.coin_pitch_reset_timer = 15
audio_sound_pitch(argument0,LevelMain.coin_pitch)
LevelMain.coin_pitch = min(2,LevelMain.coin_pitch+0.2)