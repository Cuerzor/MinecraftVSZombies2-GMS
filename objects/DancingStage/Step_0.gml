if LevelMain.pausing or !LevelMain.dancing_started exit;
loudspeaker_left_size = mm_get_level_left(music)*0.5
loudspeaker_right_size = mm_get_level_right(music)*0.5

// ȡƵϢ
//mm_get_data(mp3,0)//2048)
mm_get_data(music,4096)
var i;
for(i = 0;i < 110;i += 1) {
    data[i] -= 0.005
    data[i] = max(0,data[i])
    data[i] = max(mm_read_data_mes(i),data[i])
}

if light_y>160{
    if mm_get_position(music)>3224/30 and LevelMain.puzzle == 1{
        show_light = 1
        light_y -= 1
        light_alpha += 0.1
    }
}
light_alpha = min(1,light_alpha)
light_a += 0.1
light_a = light_a mod (2*pi)

