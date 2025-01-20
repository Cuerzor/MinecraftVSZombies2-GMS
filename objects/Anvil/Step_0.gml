event_inherited()

if stopped exit;


row=get_row(z)
depth=-z

if falling{
    with Object{
        if place_meeting(x,y,other.id) and (party!=other.party or (object_index != GravityBlock and object_index != AntiGravityBlock and is_child_of(id,Weapon) )) and row=other.row{
            var is_smashed,i;
            is_smashed = 0             
            for (i=1;i<=other.smash_number;i+=1){
                if id == other.smash_object[i] is_smashed=1
            }
            if is_smashed = 0{
                other.smash_number += 1
                other.smash_object[other.smash_number] = id
                behurt(1800,1,3,1)
                if texture=3 or texture=6 or is_child_of(id,Weapon) HP=0
            }
        }
    }
}

if height>0 {
    height-=40
}else if falling=1 {
    falling=0
    audio_play_sound(sndAnvil,10,0)
}
position_set(0,-32*image_yscale)
if(HP>=1667 and HP<2501) image_index=0
if(HP>=833 and HP<1667) image_index=1
if(HP>=0 and HP<833) image_index=2
shadow_xscale=(3600-height)/3600
shadow_yscale=(3600-height)/3600
if HP<0 instance_destroy()

