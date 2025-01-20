if spectral exit;

var taken_damage;

taken_damage = other.damage;
behurt(taken_damage,1,other.damage_type,0)
weapon_play_sound(sound,2)

with other{
    if !infinite_pierce and !nonexpendable and pierce_times >= 0{
        if object_index=Knife{
            if able=1 
                if other.texture!=3 and other.texture!=4 and other.texture!=6 and other.texture!=9 and other.texture!=11
                    instance_destroy()
        }else
        if object_index!=Dart instance_destroy()
    }
}