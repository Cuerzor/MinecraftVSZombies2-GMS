event_inherited()
object_type = ObjectType.Boss
position_init(y,0)
shadow_init(1,1,1,x,y)

atkobj=-4
star=-4
pis=-4
height=0

NoGravity = false

fire_resistance=0
cold_resistance=0
mode=1
original_party = !global.OwnParty
party=!global.OwnParty
SpHeight=0
HP=0
maxHP=0
dead = 0
armor_type=0
armor_health=0
armor_blend=c_white
armor_hurted=0
armor_texture=0
charmed=0
mind_clearable = 0
controller = -4
pro_water = 0
pro_fire = 0

get_hurt_timer = -1;

hurted=0

aboveWater = false;

unable=0
speedModifier = 1

partSystem = part_system_create()

hurt_alpha = 0;
frozen_alpha = 0;
charm_alpha = 0;
armor_hurt_alpha = 0;

