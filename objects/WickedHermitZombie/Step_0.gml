event_inherited()

if pausing exit;

if (mode != 0)
{
	if (!summoned)
	{
		summoned = true;
		summoned_zombie = enemy_create(x,y,EnemyType.SpellZombie,party)
	}
}


if (!instance_exists(summoned_zombie))
{
	summoned_zombie = noone;
}
else
{
	if (summoned_zombie.dead or summoned_zombie.party != party or summoned_zombie.row != row)
	{
		summoned_zombie = noone;
	}
}


for(var i = 0;i< 8; i++)
{
	if (i == 7)
	{
		previous_x[i] = x;
	}
	else
	{
		previous_x[i] = previous_x[i + 1];
	}
}
robe_angle = point_direction(x,0,previous_x[0],51);
robe_angle = min(315,max(225,robe_angle))

if mode!=0{
    if mode=2 and !dead{
        xspeed=0
    }
}
body_index = (HP<=maxHP/2)

if height >= 0 {
	NoGravity = false;
}

#region 判断是否停下
if (instance_exists(summoned_zombie))
{
	if (image_xscale > 0 )
	{
		if (summoned_zombie.x > x - 80)
		{
			standing = 1;
		}
		if (summoned_zombie.x < x - 120)
		{
			standing = 0;
		}
	}
	else
	{
		if (summoned_zombie.x < x - 80)
		{
			standing = 1;
		}
		if (summoned_zombie.x > x - 120)
		{
			standing = 0;
		}
	}
}
else
{
	standing = 0;
}

if (standing) 
	xspeed = 0;
#endregion

spectral = false;
invincible = false;
if (!instance_exists(summoned_zombie) and mode != 0 and !dead)
{
	if (!back_attack)
	{
		if (basic_xscale >= 1)
		{
			audio_play_sound(sndWarp,10,0)
		}
		basic_xscale -= 0.1;
		basic_yscale += 0.1;
		spectral = true;
		invincible = true;
		if (basic_xscale<=0)
		{
			x = level_left_border + level_border_width + 40;
			back_attack = 1;
		}
	}
	else
	{
		if (basic_xscale > -1 or basic_yscale > 1)
		{
			spectral = true;
			invincible = true;
			basic_xscale -= 0.1;
			basic_yscale -= 0.1;
			basic_xscale = max(-1,basic_xscale)
			basic_yscale = max(1,basic_yscale)
		}
	}
}

if(dead){
    if(deathReason=1){
        if(image_angle>-90)
			image_angle-=5
        xspeed=0
        image_index=0
    }
}
var limbSpeed;
limbSpeed=1/power(2,abs(speedModifier));

if mode=0 or standing{
    hand_a+=1
    hand_angle=sin(hand_a/7)*5
	leg_a=0
    leg_angle*=limbSpeed
}else {
    if mode=1 and !dead {
        leg_a+=1*speedModifier
        leg_angle=sin(leg_a/5)*25
    }else {
        leg_a=0
        leg_angle*=limbSpeed
    }
    
    if mode=2 and !dead{
        hand_a+=1 * damageModifier
        hand_angle=-(sin(hand_a/2)+1)*10
    }else {
        hand_a=0
        hand_angle*=limbSpeed
    }
}