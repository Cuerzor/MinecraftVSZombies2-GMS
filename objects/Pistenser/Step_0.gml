event_inherited()

if stopped exit;

var i;

attack_confirm()

if (!bean)
{
	shoot_timer = alarm_go(shoot_timer);
}
if (alarm_triggered(shoot_timer))
{
	if(attacking=1) and !unable{
	    headx=-9.8
	    var a;
	    ay=y-irandom(8)-4
	    a=instance_create_depth(x+10*image_xscale,y-Length*image_yscale,depth,Needle)
	    a.xspeed=10*image_xscale
	    a.row=row
	    a.damage=20
	    a.able=1
	    a.owner=id
    
	    a.ground=ground
	    a.z=z
	    a.height=(32+Length)*image_yscale+irandom(8)-4+height
    
    
	    a.party=party
	    a.image_xscale=image_xscale
	    a.image_yscale=image_yscale
	    audio_play_sound(sndShot,10,0)
	    image_index=1
	    var peflash;
	    peflash=part_emitter_create(partSystem)
	    part_emitter_region(partSystem,peflash,x+16*image_xscale,x+16*image_xscale,y-(1+Length)*image_yscale,y-(1+Length)*image_yscale,ps_shape_rectangle,ps_distr_linear)
	    part_emitter_burst(partSystem,peflash,global.partFlash,1)
	    part_emitter_destroy(partSystem,peflash)
	}
	shoot_timer = 42;
}

extend=0
if instance_exists(atkobj){
	var half_height = (atkobj.bbox_bottom-atkobj.bbox_top)/2;
    attacking_height=atkobj.Theight +half_height-16
    if atkobj.HP>0{
        if attacking_height > Theight+Length+32 and atkobj.Theight - Eheight>32 
		{
			extend=1
        }
		//是否在攻击范围内
		if (atkobj.Theight - Eheight <= 32 or !(Length+32+Theight < atkobj.Theight+(atkobj.bbox_bottom-atkobj.bbox_top)-16))
		{
			extend=-1
		}
    }else {
		extend=-1
		attacking_height=-800
    }
}else {
	extend=-1
    attacking_height=-800
}


if (extend == 1)
{
	if (Length +10 > attacking_height - Theight - 32)
	{
		Length = attacking_height - Theight-32
	}else
		Length+=10
}else if (extend == -1)
{
	Length-=10
}
Length = max(Length,0);
if extend2!=extend{
    if extend=1 audio_play_sound(sndPistonOut,10,0)
    if extend=-1 audio_play_sound(sndPistonIn,10,0)
    extend2=extend
}

//碰撞判定
var xsc = image_xscale,
	ysc = image_yscale;
with (Bullet){
	if (collision_rectangle(other.x-20*xsc, other.y-(other.Length+28)*ysc, other.x+19*xsc, other.y-(other.Length-9)*ysc, id, 1, 0) != noone
	or collision_rectangle(other.x-5*xsc, other.y-(other.Length-9)*ysc, other.x+5*xsc, other.y+32*ysc, id, 1, 0) != noone
	)
	{
		with (other.id){
			is_collided = true;
			event_perform(ev_collision, Bullet)
			is_collided = false;
		}
	}
}


if bean=1 {
    HoleWait=timer_go(HoleWait)
    if HoleOpen=1{
        if HoleImg<5{
            if HoleImg=0 audio_play_sound(sndPistonIn,10,0)
            HoleWait=15
            HoleImg+=1
        }else HoleOpen=0
    }
    
    if alarm_triggered(HoleWait) {
        if HoleOpen=-1{
            HoleWait=1
            if HoleImg>0{
                if HoleImg=5 audio_play_sound(sndPistonOut,10,0)
                HoleImg-=1
            }else {
                bean=0
                HoleOpen=1
                HoleWait=-1
            }
        }
        
        if HoleOpen=0{
            var pri,enemy_number,enm,spk;
            pri=ds_priority_create()
            enemy_number=0
            with Object {
                if height<=128 and HP>0 and party!=other.party{
                if invisible=0 {
                    ds_priority_add(pri,id,Theight)
                    enemy_number+=1
                }
            }
            }
            if enemy_number>10 enemy_number=10
            if enemy_number>0 audio_play_sound(sndSmallExplosion,10,0)
            for (i=0;i<=enemy_number;i+=1){
                enm=-4
                enm=ds_priority_delete_max(pri)
                if enm{
                
                spk=instance_create_depth(x+headx*image_xscale,y-(22+Length)*image_yscale,depth,SpikeBall)
                
                spk.targetx=enm.x
                spk.targetz=enm.z
                
                spk.z=z
                spk.ground=ground
                spk.height=height+54+Length
                spk.party=party
                
                var maxFlytime,a,b,c;
                a=-156.8
                b=400
                c=-height
                maxFlytime=ceil((-b-sqrt(sqr(b)-4*a*c))/(2*a)*10)

                spk.zspeed=(spk.targetz-spk.z)/maxFlytime
                spk.xspeed=(spk.targetx-spk.x)/maxFlytime
                }
            }
            ds_priority_destroy(pri)
            
            HoleWait=15
            HoleOpen=-1
        }
        
    }
}

if headx<0 headx+=0.7

