if (pausing) exit;

if row=other.row and other.HP>0 and !backing and moving and !col and party != other.party{
if other.pearled=0{
atkobj=other.id
col=1
with atkobj {
    behurt(741,1,0,0) 
    if armor_type {
        if armor_type!=3 {
			hurt_sound_play(armor_texture,0,0)
        }
    }
}
var dir=180+point_direction(x,y,other.x,other.ground-40)
spd = position_get_speed();
xspeed = lengthdir_x(spd,dir)
zspeed = lengthdir_y(spd,dir)
}
other.pearled=2
}

