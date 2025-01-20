event_inherited()



if pausing exit;
image_index = round((point_direction(0, 0, xspeed, zspeed) - 90) / 45)

if (is_blue)
{
	sprite_index = sprWitherSkullBlue;
}
else
{
	sprite_index = sprWitherSkull;
}

if height<=16{
    explodable=1
}
with Object 
    if other.party!=party and other.row=row  and place_meeting(x,y,other.id){
        explodable=1
    }


//创建粒子
var peSmoke = part_emitter_create(partSystem);
{
	part_emitter_region(partSystem, peSmoke, x,x,y,y,ps_shape_ellipse, ps_distr_gaussian)
	part_type_color1(global.partSmoke, c_black)
	part_emitter_burst(partSystem, peSmoke, global.partSmoke, 1)
	part_type_color1(global.partSmoke, c_white)
	part_emitter_destroy(partSystem, peSmoke)
}


if explodable{
    audio_play_sound(choose(sndExplosion1,sndExplosion2,sndExplosion3,sndExplosion4),10,0)
    var burst;
    burst=part_emitter_create(global.ps_above)
    part_emitter_region(global.ps_above,burst,x-40,x+40,y-40,y+40,ps_shape_ellipse,ps_distr_linear)
    part_emitter_burst(global.ps_above,burst,global.partExplosion,12)
    part_emitter_burst(global.ps_above,burst,global.partSmoke,12)
    part_emitter_destroy(global.ps_above,burst)
    explode(x,y,z,party,range,damage,0,1)
    instance_destroy()
}

