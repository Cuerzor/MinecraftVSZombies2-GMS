event_inherited()
object_type = ObjectType.Obstacle
mode=1
maxHP = 200
HP = 200
dead = 0

position_init(y,0)
shadow_init(1,1,1,x,ground-8)

row = get_row(z)

original_party=!global.OwnParty
party = !global.OwnParty;
NoShadow=0
hurted=0
armor_type=0
armor_health=0
armor_blend=c_white
armor_hurted=0
armor_texture=0
pro_water=0
pro_fire=0

NoGravity = 0

charmed=0
mind_clearable = 0
controller = -4
fire_resistance=0
cold_resistance=0
unable=0
deathReason = 1

aboveWater = false;

basic_xscale = 1;
xscaleModifier=1

get_hurt_timer = 0

partSystem = part_system_create();
part_system_depth(partSystem ,depth-1);

hurt_alpha = 0;
frozen_alpha = 0;
charm_alpha = 0;
armor_hurt_alpha = 0;