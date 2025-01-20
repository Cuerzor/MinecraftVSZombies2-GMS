/// @description

//Hurt and turn to red
if (hurted > 0) 
	hurt_alpha = 0.5;
else
	hurt_alpha = 0;

hurted = timer_go(hurted)
	
if (slowness or frozen)
	frozen_alpha = 0.5;
else
	frozen_alpha = 0;
		
if (charmed)
    charm_alpha = 0.5;
else
	charm_alpha = 0;

if (armor_hurted)
	armor_hurt_alpha = 0.5;
else
	armor_hurt_alpha = 0;
	
armor_hurted = timer_go(armor_hurted);

draw_shadow();