event_inherited()

if cold_resistance
{
    slowness_timer = 0;
}
frozen_timer = 0;
frozen = false;
unable = false;



partSystem = ps_create(partSystem,depth-1);

depth = -z-5

row = get_row(z)

position_set(1,0)

if pausing exit;

shadow_x = x
shadow_y = ground

aboveWater = false;
with Room {
    if other.x>=x && other.x<x+80 && other.row=row 
        if type == 1
            other.aboveWater = true;
}

get_hurt_timer = alarm_go(get_hurt_timer)



speedModifier=1
if (slowness) 
	speedModifier/=2

if HP<=0 dead = 1

if dead{
    mode=-1
    mask_index=sprEmpty
}

HP=min(max(0,HP),maxHP)

