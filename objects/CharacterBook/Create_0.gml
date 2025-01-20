event_inherited()
type=1
var crd,ty;
if room=roomCharacterAlmanac {
    for (i=1;i<=2;i+=1){
        crd=instance_create_layer(32+(i-1)*76,58,"Buttons",CharacterButton)
        crd.type=i
    }
    if get_next_level(2)>1{
        crd=instance_create_layer(32+2*76,58,"Buttons",CharacterButton)
        crd.type=3
    }
    if global.KourindouFound{
        crd=instance_create_layer(32+3*76,58,"Buttons",CharacterButton)
        crd.type=4
    }if get_next_level(3)>=2{
        crd=instance_create_layer(32+4*76,58,"Buttons",CharacterButton)
        crd.type=5
    }if get_next_level(3)>=4{
        crd=instance_create_layer(32+0*76,58+80,"Buttons",CharacterButton)
        crd.type=6
        crd=instance_create_layer(32+1*76,58+80,"Buttons",CharacterButton)
        crd.type=7
    }if get_next_level(3)>=6{
        crd=instance_create_layer(32+2*76,58+80,"Buttons",CharacterButton)
        crd.type=8
        crd=instance_create_layer(32+3*76,58+80,"Buttons",CharacterButton)
        crd.type=9
    }if get_next_level(3)>=8{
        crd=instance_create_layer(32+4*76,58+80,"Buttons",CharacterButton)
        crd.type=10
    }
	
	if (global.TeruharijouLeft)
	{
		ty=11
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
		ty=12
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
	}
	if (global.MausoleumVisited)
	{
		ty=13
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
		ty=14
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
		ty=15
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
	}
	if get_next_level(4)>=4{
        ty=16
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
    }
	if global.StoreLevel > 2 or (global.KourindouPlot == 0 and global.StoreLevel == 2){
        ty=17
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
    }
	
	if (global.ClearedCrushers >= 2)
	{
		ty=18
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
		ty=19
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
		ty=20
        crd=instance_create_layer(32+((ty - 1) mod 5)*76,58+((ty-1) div 5)*80,"Buttons",CharacterButton)
        crd.type=ty
	}
}

