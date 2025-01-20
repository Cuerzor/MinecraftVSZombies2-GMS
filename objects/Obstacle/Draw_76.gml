/// @description 绘制影子
// 你可以在此编辑器中写入代码

shadow_xscale = 1
shadow_yscale = 1
shadow_alpha = 1
shadow_x = x
shadow_y = ground-8
draw_shadow()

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