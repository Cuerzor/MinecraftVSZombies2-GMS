/// @description Insert description here
// You can write your code in this editor
event_inherited()
spawner = noone;
saw_sound = audio_play_sound(sndMetalSaw,10,1)
saw_sound_gain = 0;
saw_sound_pitch = 0;
audio_sound_gain(saw_sound, saw_sound_gain, 0);
audio_sound_pitch(saw_sound, saw_sound_pitch);
pacman = 0;
moved_distance = 0;
moving_direction = 0;
aiming_object = 0;
ghost_sound = noone;
attack_sound = noone;
pacman_timer = 0;