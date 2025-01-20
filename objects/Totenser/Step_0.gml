event_inherited()

if instance_exists(objFlame) and unable{
    objFlame.flameout=1
}

if stopped exit;

shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{
	if (attacking=1) and !bean and !unable{
	    headx=-9.8
    
	    var a;
	    a=instance_create_depth(x+10*image_xscale,y,depth,Dart)
	    a.xspeed=10*image_xscale
	    a.row=row
	    a.damage=15
	    a.able=1
	    a.owner=id
    
	    a.height=(32+irandom(8)-4)*image_yscale+height
	    a.z=z
	    a.ground=ground
    
    
	    a.party=party
	    a.image_xscale=image_xscale
	    a.image_yscale=image_yscale
	    audio_play_sound(sndShot,10,0)
	    image_index=1
	    var peflash;
	    peflash=part_emitter_create(partSystem)
	    part_emitter_region(partSystem,peflash,x+16*image_xscale,x+16*image_xscale,y-1*image_yscale,y-1*image_yscale,ps_shape_rectangle,ps_distr_linear)
	    part_emitter_burst(partSystem,peflash,global.partFlash,1)
	    part_emitter_destroy(partSystem,peflash)
	}
	shoot_timer=42;
}



var xsc,ysc,i,obj;
xsc=image_xscale
ysc=image_yscale

attack_confirm()
if image_index>=0 and image_index<1 {
image_speed=0
image_index=0
}else image_speed=0.7

if bean=1 {
    spear_time+=1
    switch (spear_stage){
        case 0:
            showSpear = 1;
            
            
            pillar_y = lerp(25,-64,ease_out(spear_time / 6))
            /*if pillar_y > -64
                pillar_y -= 15
            pillar_y = max(-64,pillar_y)*/
            spear_angle = atlatl_angle;
            
            if hole_y = -14 audio_play_sound(sndBrick,10,0)
            if hole_y < -11
                hole_y += 1
            hole_y = min(-11,hole_y)
            
            if pillar_y = -64{
                spear_stage = 1
                spear_time = 0
            }
        break;
        case 1:
            showSpear = 1;
            
            atlatl_angle = lerp(-90, 45, ease_in_and_out(spear_time / 5));
            spear_angle = atlatl_angle;
            
            pillar_y = lerp(-64,-19, ease_in_and_out(spear_time / 5))
            
            if pillar_y == -19 and atlatl_angle = 45{
                spear_stage = 2
                spear_time = 0
            }
        break;
        case 2:
            /*if atlatl_angle > -180
                atlatl_angle -= 30
            atlatl_angle = max(-180,atlatl_angle)*/
            
            atlatl_angle = lerp(45,-180,ease_in(spear_time / 8))
            if atlatl_angle >= 0 spear_angle = atlatl_angle;
                else spear_angle = 0;
            
            if atlatl_angle <= -90{
                
                
                var atla,ax,ay,f;
                f=(2*(sign(image_xscale)==sign(image_yscale))-1)
                atla = image_angle + atlatl_angle*f
                ax = x+(headx-5)*image_xscale + rotary_x(-28,-7,atla,image_xscale,image_yscale)
                ay = y+pillar_y*image_yscale + rotary_y(-28,-7,atla,image_xscale,image_yscale)
                ax += rotary_x(48,0,image_angle*f + spear_angle*f,xsc,ysc)
                ay += rotary_y(48,0,image_angle*f + spear_angle*f,xsc,ysc)
                
                if showSpear{
                audio_play_sound(sndFling,10,0)
                with (instance_create_depth(ax,ay,depth,Spear)){
                    xspeed = 28*other.image_xscale
                    damage = 1200
                    row=other.row
                    owner=other.id
    
                    height=other.ground - ay
                    z=other.z
                    ground=other.ground
    
                    party=other.party
                    image_xscale=other.image_xscale
                    image_yscale=other.image_yscale
                }
                }
                showSpear = 0
            }
            
            if atlatl_angle = -180{
                spear_stage = 3
                spear_time = 0
            }
        break;
        case 3:
            /*if atlatl_angle < -90
                atlatl_angle += 15
            atlatl_angle = min(-90,atlatl_angle)*/
            atlatl_angle = lerp(-180,-90,ease_in_and_out(spear_time / 6));
            
            if atlatl_angle = -90{
                spear_stage = 4
                spear_time = 0
            }
        break;
        case 4:
            if pillar_y < 25
                pillar_y += 10
            pillar_y = min(25,pillar_y)
            
            if pillar_y = 25
                spear_stage =5
        break;
        case 5:
            if hole_y = -11 audio_play_sound(sndBrick,10,0)
            if hole_y > -14
                hole_y -= 1
            hole_y = max(-14,hole_y)
            if hole_y == -14{
                bean = 0
                spear_stage = 0
                spear_time = 0
            }
        break;
            
    }
    
}else spear_time = 0

if headx<0 headx+=0.7


if !instance_exists(objFlame) objFlame=-4
fireBreath=0


with Object{
    if HP>0 and row=other.row and party!=other.party and Theight<=other.Theight+20*ysc{
        var inRange;
        if (other.image_xscale>0){
            inRange = bbox_left<=other.x+200*xsc and bbox_right>=other.x
        }else{
            inRange = bbox_left>=other.x+200*xsc and bbox_right<=other.x
        }
        if inRange other.fireBreath=1;
    }
}


if fireBreath=1{
    if objFlame=-4{
        objFlame=instance_create_depth(x+12*xsc,y+21*ysc,depth,Flame)
        objFlame.party=party
        objFlame.z=z
        objFlame.height=height+11
        objFlame.totem=id
        objFlame.facing = sign(xsc)
    }else{
        objFlame.flameout=0
		objFlame.party=party
        objFlame.z=z
        objFlame.height=height+11
        objFlame.totem=id
        objFlame.facing = sign(xsc)
    }
}else{
    if objFlame{
        objFlame.flameout=1
    }
}

/* */
/*  */
