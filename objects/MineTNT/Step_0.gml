event_inherited()

if stopped exit;

drill_out_timer = alarm_go(drill_out_timer)
if (alarm_triggered(drill_out_timer))
{
	drill=1
	audio_play_sound(sndDirtRise,10,0)
}

if drill=1 {
    if drilltime<=24
        Head_speed+=5.5/45
    else
        Head_speed-=22/45
    
    drilltime+=1
    if drt<5 drt+=0.5
    Head+=Head_speed
    
    if (drilltime==32){
    ready=1
    Head_speed=0
    drill=0
    Head=ceil(Head)//44
    }
}





if drill=1{
    var DirtE;
    DirtE=part_emitter_create(partSystem)
    
    part_emitter_region(partSystem,DirtE,x-28,x+28,y+28,y+28,ps_shape_rectangle,ps_distr_linear)
    part_type_life(global.partDirt,15,15)
    part_type_speed(global.partDirt,2.5,2.5,0,0)
    part_emitter_burst(partSystem,DirtE,global.partDirt,4)
    
    part_emitter_destroy(partSystem,DirtE)
}


if bean=1{
    var total,a;

    audio_play_sound(sndFuse,10,0)
    total=0
    with Room {
        if type=0 {
            total+=1
            total-=sign(weaponType)
        }
    }
        if total>=2 a=2
        if total=1 a=1
        if total=0 a=0

    var clsn,clsn1;
    clsn=-4
    clsn1=-4
repeat a{
    var times;
    times=0
    do{
        var rnk;
        rnk=irandom(4)+1
        if LevelMain.stage = 2 rnk=irandom(5)+1
        var i;
        for (i=8;i>=0;i-=1){
        
            with Room{
                    if x=i*80+level_left_border + level_border_width and row=rnk and weaponType=0 and type=0 and id!=clsn1{
                        clsn=id
                        i=-1
                    } 
            }
            
        }
        times+=1
        if times>100 break;
    }until instance_exists(clsn)
    
    if instance_exists(clsn){
        clsn1=clsn
    
        var Throw;
        Throw=instance_create_depth(x,y+16,0,TNTSeed)
    
        Throw.xspeed=(clsn1.x+40-x)/(22+(Eheight-clsn1.Eheight)/35)
        Throw.zspeed=(clsn1.y+60-z)/(22+(Eheight-clsn1.Eheight)/35)
    
        Throw.obj=id
        Throw.Theight=Theight
        Throw.z=z
        Throw.ground=ground
    
    
        clsn=-4
    }
    
    
}
    bean=0
    if ready=0 
		drill_out_timer=1
}

if dead and (ready or drill){
    event_user(0)
}

