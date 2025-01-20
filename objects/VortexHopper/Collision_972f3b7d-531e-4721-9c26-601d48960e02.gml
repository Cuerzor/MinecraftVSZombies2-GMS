if stopped exit;

if other.row=row and !bean and spinning = false 
    if other.inWater=1 and other.spinning = false{
    audio_play_sound(sndVortex,10,0)
    with instance_create_depth(x,y,19,Vortex){
        hopper = other.id
    }
    spinning=1
}

