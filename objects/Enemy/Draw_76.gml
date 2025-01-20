/// @description 绘制影子

if hurted or (dead and deathReason == 1) 
	hurt_alpha = 0.5;
else 
	hurt_alpha = 0;	
	
hurted = timer_go(hurted);
	
if (charmed) 
    charm_alpha = 0.5;
else
	charm_alpha = 0;

if (slowness or frozen )
    frozen_alpha = 0.5;
else
	frozen_alpha = 0;
	
if (BEAN)
    shard_alpha = 0.5;
else
	shard_alpha = 0;

if armor_hurted 
	armor_hurt_alpha = 0.5;
else
	armor_hurt_alpha = 0;
	
armor_hurted = timer_go(armor_hurted);

draw_shadow()