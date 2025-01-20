event_inherited()

if stopped exit;

var dir2,angle_size;

if dir >= 0 
	img=round(dir/30) mod 12
else 
	img=round((dir+360)/30) mod 12
if bean=1 {
    shoot_timer=84
    with Enemy
	{ 
		if (party != other.party)
		{
	        if Theight<=other.ShootHeight+other.Theight and x<level_right_border {
	            if instance_exists(other.atkobj) {
	                if HP>other.atkobj.HP other.atkobj=id 
	            }else other.atkobj=id
	        }
		}
    }
    var blading;
    blading = 0
    if instance_exists (atkobj){
        targetHeight=atkobj.Theight
        
        if !instance_exists(target) 
			target=instance_create_depth(x,y,-730,Target)
        with target 
		{
			move_towards_point(other.atkobj.x,other.atkobj.ground-32-(other.Theight-other.atkobj.Theight),
                point_distance(x,y,other.atkobj.x,other.atkobj.ground-32-(other.Theight-other.atkobj.Theight))/10)
        }
		dir2=point_direction(x,y,target.x,target.y)
        angle_size = dir2 - dir
        if (abs(angle_size) < 180 xor sign(angle_size) == 1) {
			dir-=min(abs(angle_size), 360-abs(angle_size))/5
		}else{
			dir+=min(abs(angle_size), 360-abs(angle_size))/5
		}
		var atkobj_speed;
		with (atkobj)
		{
			atkobj_speed = position_get_speed();
		}
        if target.speed<=atkobj_speed+0.1{
            blading = 1
        }
    }else 
	{	
        blading = 1
	}
    
    if blading{
		with (target)
		{
			instance_destroy()
		}
        bean=0
        headx=-9.8*cos(dir/180*pi)
        heady=9.8*sin(dir/180*pi)
        audio_play_sound(sndSpellCard,10,0)
        var blade;
        blade=instance_create_depth(x+16*cos(dir/180*pi),y-sin(dir/180*pi),-690,SnipeBlade)
        blade.image_xscale=1000
        blade.image_angle=dir
        blade.damage=900
        blade.height=height+32
        blade.party=party
        with blade position_init(y+height+32,height+32)
        var peflash;
        peflash=part_emitter_create(partSystem)
        part_emitter_region(partSystem,peflash,x+16*cos(dir/180*pi),x+16*cos(dir/180*pi),y-sin(dir/180*pi),y-sin(dir/180*pi),ps_shape_rectangle,ps_distr_linear)
        part_emitter_burst(partSystem,peflash,global.partFlash,1)
        part_emitter_destroy(partSystem,peflash)
    }
    

}else{
    attack_confirm()
    if instance_exists(atkobj){
        dir2=point_direction(x,z,atkobj.bbox_right/2-atkobj.bbox_left/2+atkobj.bbox_left+atkdis/28*atkobj.xspeed*1.5,atkobj.z)
        angle_size = dir2 - dir
        if (abs(angle_size) < 180 xor sign(angle_size) == 1) {
			dir-=min(abs(angle_size), 360-abs(angle_size))/5
		}else{
			dir+=min(abs(angle_size), 360-abs(angle_size))/5
		}
        
    }
}


dir = dir mod 360
if (dir < 0)
	dir += 360;
if headx!=0 headx-=headx/2
if heady!=0 heady-=heady/2

shoot_timer = alarm_go(shoot_timer);
if (alarm_triggered(shoot_timer))
{

	if (attacking=1) and !unable{
	    headx=-9.8*cos(dir/180*pi)
	    heady=9.8*sin(dir/180*pi)
	    var a;
	    a=instance_create_depth(x+16*cos(dir/180*pi),y-sin(dir/180*pi),depth,Arrow)
    
	    a.image_angle=dir
		a.xspeed=lengthdir_x(28,dir)
	    a.zspeed=lengthdir_y(28,dir)
	    a.row=row
	    a.damage=80
	    a.able=1
	    a.owner=id
	
    
	    a.z=z
	    a.height=32+height
		with a {
			position_update(hoffset)
		}
		var spd;
		spd = sqrt(sqr(a.xspeed)+sqr(a.zspeed))
		if instance_exists(atkobj){
			a.yspeed = (atkobj.Theight+(atkobj.bbox_bottom - atkobj.bbox_top)/2-a.Theight)/atkdis*spd
		}
	
	    a.image_angle = speed_get_angle(a.xspeed, a.zspeed, a.yspeed);
    
	    audio_play_sound(sndShot,10,0)
	    image_index=1
	    var peflash;
	    peflash=part_emitter_create(partSystem)
	    part_emitter_region(partSystem,peflash,x+16*cos(dir/180*pi),x+16*cos(dir/180*pi),y-sin(dir/180*pi),y-sin(dir/180*pi),ps_shape_rectangle,ps_distr_linear)
	    part_emitter_burst(partSystem,peflash,global.partFlash,1)
	    part_emitter_destroy(partSystem,peflash)
	}
	shoot_timer=84
}


