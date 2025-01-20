event_inherited()
type=1
var i,crd;
if room=roomZombieAlmanac {
    for (i=1;i<5;i+=1){
        crd=instance_create_layer(32+(i-1)*76,58,"Buttons",ZombieButton)
        crd.type=i
        crd.tx=x+12+(i-1)*48
        crd.ty=y+12
    }
    for (var j=1;j<=5;j+=1){
        for (i=1;i<=get_zombies_met(j);i+=1){
        crd=instance_create_layer(32+(i-1)*76,58+80*j,"Buttons",ZombieButton)
        crd.type=i-1+j*5
        crd.tx=x+12+(i-1)*48
        crd.ty=y+12
        }
    }
}

