if timer > 0 timer -= 1;
if timer = 0 {
    if times>1 timer=15
    if times=1 timer=45
    image_xscale=1
    image_yscale=1
    switch times{
        case 3:
            image_index=0
        break;
        case 2:
            image_index=1
        break;
        case 1:
            image_index=2
        break;
        case 0:
            LevelMain.ReadySetWeapon=0
            LevelMain.alarm[2]=1
            instance_destroy()
        break;
    }
    
    times-=1
}
if times>=1{
    image_xscale+=1/150
    image_yscale+=1/150
}

