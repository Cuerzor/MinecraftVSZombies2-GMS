musicVolumeModifier += musicVolumeSpeed
musicVolumeModifier = min(1,musicVolumeModifier)
musicVolumeModifier = max(0,musicVolumeModifier)
mm_set_volume(music,global.MusicVolume/100 * musicVolumeModifier)
audio_master_gain(global.SoundVolume/100)
mm_set_pitch(music,music_pitch)

if (room == roomDreamlandMap or room == roomDreamland) and (get_next_level(2) == 7 or get_next_level(2) == 8) {
	if get_next_level(2) == 7 music_pitch += random_range(-0.1,0.1)
	if get_next_level(2) == 8 music_pitch += random_range(-0.2,0.2)
}
else
{
	music_pitch = 0;
}

if muted mm_set_volume(music,0)

if mm_get_position(mscMinigame2_)>=mm_get_length(mscMinigame2_)-1/30 music_play(mscMinigame2)

if mm_get_position(mscKagerou)>=mm_get_length(mscKagerou)-1/30 mm_set_position(mscKagerou,16.82)

