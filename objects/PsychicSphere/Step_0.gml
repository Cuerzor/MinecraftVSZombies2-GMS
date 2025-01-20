event_inherited()

if pausing exit;

if rising {
    height+=0.5
    rising_timer = timer_go(rising_timer)
    if rising_timer == 0{
        rising = 0
    }
}
move_timer = alarm_go(move_timer)
if move_timer == 0{
    xspeed = (aim_x - x)/15
    yspeed = (aim_y - Theight)/15
    zspeed = (aim_z - z)/15
}

image_angle+=3

if !instance_exists(owner){
    instance_destroy()
}else if owner.HP <= 0 or owner.party != party{
    instance_destroy()
}

