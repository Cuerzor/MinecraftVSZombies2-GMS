/// @description 死亡特效
if times=3 or times=2{
    audio_play_sound(choose(sndHit1,sndHit2,sndHit3),10,0)
    alarm[4]=15
}
if times=1{
    audio_play_sound(sndScream,10,0)
    instance_create_depth(Camera.x,Camera.y,-850,LoseImage)
}
times-=1

