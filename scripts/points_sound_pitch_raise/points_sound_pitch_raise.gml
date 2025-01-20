/// @param audio
LevelMain.points_pitch_reset_timer = 60
audio_sound_pitch(argument0,LevelMain.points_pitch)
LevelMain.points_pitch = min(2,LevelMain.points_pitch+0.2)