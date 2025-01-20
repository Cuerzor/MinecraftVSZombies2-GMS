/// @description
position_init(y + 32,0)
shadow_init(0.5,0.5,1,x,y+16)
pausable = 1
pausing = false;


falling_audio = audio_play_sound(sndFalling,10,0);

partSystem = part_system_create();
part_system_depth(partSystem, depth - 1);