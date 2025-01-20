event_inherited()
type=0
flying=1

if (LevelMain.difficulty == game_difficulty.Easy) damage=150
else damage=300

audio_play_sound(sndMissile,10,0)
position_init(y+48,48)
shadow_init(1,1,1,x,y+32)
row=get_row(z)
target=x
targetg=z
range=80
explodable=0
trg=-4
explosive = true;
hasPS =1

directional = false;