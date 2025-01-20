event_inherited();

image_speed=0
direction = random(360)
speed = 3
if LevelMain.stage=0 or LevelMain.stage=1 image_index=0
if LevelMain.stage=2 {
    image_index=1
}if LevelMain.stage=3 {
    image_index=2
}if LevelMain.stage=4 {
    image_index=3
	speed = 10
}
moving=0
twinkle_timer = 210;
destroy_timer = 300;
alp=pi
audio_play_sound(sndStarShardAppear,10,0)
shdw=-4
xsc=0
xsca=0
ysc=0
ysca=0
ring_angle=0
ring_angle2=0
ring_angle_out=90
ring_angle2_out=90


