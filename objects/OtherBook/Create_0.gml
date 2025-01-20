event_inherited()
type=1

exploring = false;

var crd,ty,i;
if room=roomOtherAlmanac {
    for (i=1;i<=5;i+=1){
        crd=instance_create_layer(32+(i-1)*76,58,"Buttons",OtherButton)
        crd.type=i

    }
    for (i=1;i<=2;i+=1){
        crd=instance_create_layer(32+(i-1)*76,58+80,"Buttons",OtherButton)
        crd.type=i+5
    }
    if global.FrankensteinFound {
        ty=8
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty

    }if get_next_level(1)>=12 {
        ty=9
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }if get_next_level(2)>1{
        ty=10
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
        ty=11
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
        ty=12
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
    if get_next_level(2)>2{
        ty=13
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }if get_next_level(2)>3{
        ty=14
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
    if global.StoreFound=1{
        ty=15
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
    if get_next_level(2)>=9{
        ty=16
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }if get_next_level(2)>=11{
        ty=17
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
    if global.KourindouFound{
        ty=18
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }if get_next_level(3)>=2{
        ty=19
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
        ty=20
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
        ty=21
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }if global.ClearedCrushers >= 1{
        ty=22
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
	if get_next_level(3)>11{
        ty=23
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
	if (get_next_level(4)>=1 and global.MausoleumVisited)
	{
        ty=24
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
		
		ty=25
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
		
		ty=26
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
	
	if (get_next_level(4) >= 9)
	{
        ty=27
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",OtherButton)
        crd.type=ty
    }
}

