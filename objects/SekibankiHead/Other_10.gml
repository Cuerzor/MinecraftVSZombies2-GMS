action_mode = 0
target_z = 552; 
move_xspeed = 0
audio_play_sound(sndBoon,10,0)
flying_frame = 30
spliting = 1
var i;
for(i = 0; i <= 3; i += 1){
    with(instance_create_depth(x,y,depth-1,SekibankiHead)){
        move_xspeed = 0
        stop  =1
        flying = 1;
        action_mode = 1;
        flying_frame = 29
        spliting = 1
        target_z = i*80+232
        position_init(other.z,other.height)
        shadow_init(0.5,0.5,1,other.x,other.ground)
        slowness_timer = other.slowness_timer
    }
}


