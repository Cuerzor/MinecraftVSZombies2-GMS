event_inherited()

if stopped exit;

shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{
	if(attacking=1) and !unable{
	    var a;
	    a=instance_create_depth(x+10*image_xscale,y,depth,Knife)
	    a.xspeed=10*image_xscale
	    a.row=row
	    a.damage=20
	    a.able=1
	    a.undead=0
	    a.owner=id
	    a.party=party
    
	    a.ground=ground
	    a.z=z
	    a.height=(32+irandom(8)-4)*image_yscale+height
	    a.image_xscale=image_xscale
	    a.image_yscale=image_yscale
    
    
	    audio_play_sound(sndShot,10,0)
	    headx=-9.8
	    var peflash;
	    peflash=part_emitter_create(partSystem)
	    part_emitter_region(partSystem,peflash,x+16*image_xscale,x+16*image_xscale,y-1*image_yscale,y-1*image_yscale,ps_shape_rectangle,ps_distr_linear)
	    part_emitter_burst(partSystem,peflash,global.partFlash,1)
	    part_emitter_destroy(partSystem,peflash)
	}
	shoot_timer = 42;
}


if !unable{
attack_confirm()
var i2,i;
if bean=1 {
    for (i2=0;i2<3;i2+=1){
        for (i=0;i<360;i+=3){
            var a;
            a=instance_create_depth(Camera.x-lengthdir_x(500+i2*100,i),Camera.y-lengthdir_y(500+i2*100,i),depth,Knife)
            a.image_angle=i
			with a{
				move_towards(Camera.x,300,28)
			}
            /*a.xspeed=lengthdir_x(28,i)
            a.zspeed=lengthdir_y(28,i)*/
            a.damage=20
            a.able=1
            a.height=height+32
			a.x=Camera.x-lengthdir_x(500+i2*100,i)
            a.z=Camera.y-lengthdir_y(500+i2*100,i)
			with a{
				position_update(0)
			}
            a.destroy_timer = 45;
            a.undead = 1
        }
    }
    audio_play_sound(sndSpellCard,10,0)
    bean=0
}
if headx<0 headx+=0.7
}

