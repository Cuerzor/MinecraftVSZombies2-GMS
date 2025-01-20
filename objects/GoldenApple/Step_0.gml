event_inherited()

if shining and !unable{
	draw_light(x,y,40+(LevelMain.difficulty == game_difficulty.Easy)*80,40+(LevelMain.difficulty == game_difficulty.Easy)*80,make_color_hsv(halo_hue,255,255),1)
}

if stopped exit;

if bean{
    if (magic == 0) {
        magic = 1
        audio_play_sound(sndSparkle,10,0)
    }
    shining =1
}
halo_scale+=0.01
if halo_scale >= 2
{
    halo_scale = 1.5
}
halo_hue+=2
halo_hue = halo_hue mod 255

