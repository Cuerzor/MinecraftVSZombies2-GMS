event_inherited()

if stopped exit;

    if bean {
        if spinning=0 {
            audio_play_sound(sndVortex,10,0)
            with instance_create_depth(x,y,19,Vortex){
                maxSize = 1;
                hopper = other.id
            }
        }
        spinning=1
    }
    
    if spinning {
        sleepable = 0
        image_speed=1
        h+=1
        
        var repeattimes,range,peVortex;
        
        if bean=0
            repeattimes = 1;
        else 
            repeattimes = 9;
        
        peVortex=part_emitter_create(global.ps_above)
        part_type_life(global.partDotGravity,15,15)
        part_type_gravity(global.partDotGravity,0.5,270)
        part_type_speed(global.partDotGravity,1,5,0,0)
        part_type_direction(global.partDotGravity,60,120,0,5)
        if LevelMain.nightmare part_type_color1(global.partDotGravity,c_red)
        else part_type_color1(global.partDotGravity,c_aqua)
        
        repeat (repeattimes){
            
            if bean == 0 
                range = 32;
            else 
                range = 112;
            
            vorx=irandom_range(x - range,x + range);
            vory=irandom_range(y - range,y + range);
            
            if instance_exists(collision_point(vorx,vory,Room,0,0)) if collision_point(vorx,vory,Room,0,0).type=1{
                
                part_emitter_region(global.ps_above,peVortex,vorx,vorx,vory,vory,ps_shape_ellipse,ps_distr_linear)
                
                part_emitter_burst(global.ps_above,peVortex,global.partDotGravity,1)
                if LevelMain.nightmare part_emitter_burst(global.ps_above,peVortex,global.partBubbleRed,1)
                else part_emitter_burst(global.ps_above,peVortex,global.partBubble,1)
                
            }
        }
        part_emitter_destroy(global.ps_above,peVortex)
        
        
        with Enemy {
            if party!=other.party and height+y-bbox_top>other.height-32 and inWater and object_index!=MutantZombie{
                var inRange;
                if other.bean == 0 
                    inRange = (row == other.row and bbox_right > other.x-32 and bbox_left < other.x+32)
                else
                    inRange = (row >= other.row-1 and row <= other.row+1 and point_distance(x,z,other.x,other.z) <= 112);
                        
                if inRange {
                    spinCenterx = other.x;
                    spinCenterz = other.z;
                    if spinning == 0{
                        spinRadius = point_distance(x,z,other.x,other.z);
                        spinAngle = point_direction(other.x,other.z,x,z);
                    }
                    spinning = 1;
                    position_set_speed(0,0,0)
                    HP=0
                    dw = 0;
                }
            }
        }
        height-=h/3
        nobean=1
    }
    if height<=-64 instance_destroy()

