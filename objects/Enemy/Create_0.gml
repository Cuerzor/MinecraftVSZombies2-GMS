event_inherited()

object_type = ObjectType.Enemy;

original_party=!global.OwnParty
party=original_party

fall_resistance = 0
mode=0
HP=200
maxHP = 200

knockback_speed = 0
stopped=0

darted = false;

isParasitized = false;
ParasiteHealth = -50;

NoGravity = false;
fallSpeed = 0;
aboveWater = false;
entered_house=0

get_hurt_timer = -1;
death_timer = -1;

position_init(y,0)
shadow_init(1,1,1,x,ground)
row = get_row(z)

row_changing = 0
row_changing_direction = 0
row_changing_z = z

armor_type = 0
armor_health = 0
armor_blend = -1
armor_hurted = 0
armor_texture = 0

hurted=0
dead = 0
dropped = false;

glow_guard = 0

deathReason=1
hopperx=0
pearled=0
atkobj=-100
non_melee=0
harmless = 0

skeletal=1

NOMONEY=0
MUSTMONEY=0
PRSNTM=0
REDSTONE=0
inWater=0
BEAN=0


charmed=0
controller = -4
mind_clearable = 1

stunned = false;
stunned_timer = 0;
star_angle=0

spinning = 0;
spinAngle = 0;
spinCenterx = 0;
spinCenterz = 0;
spinRadius = 0;

fire_resistance=0
cold_resistance=0
unable=0

special=0

death_sound = -4
Dsounded=0

basicDamage=10/3
if (LevelMain.difficulty == game_difficulty.Hard) basicDamage*=1.5
damageIncrease=0
privateDamageIncrease=0
damageModifier=1
damage = basicDamage

basic_xspeed=0
basic_yspeed=0
basic_zspeed=0
speedBoost=0
privateSpeedBoost=0
speedDifference = random_range(4/7,1)
speedModifier=1
move_speed = 0

charmed_xscale = 1;
basic_xscale = 1;
basic_yscale = 1;
xscaleModifier=1
yscaleModifier=1

partSystem = part_system_create();
part_system_depth(partSystem ,depth-1);

attack_height=0

linked_emperor_zombie = noone;
rally_focus = false;

reflection_barrier = noone;

hurt_alpha = 0;
shard_alpha = 0;
frozen_alpha = 0;
charm_alpha = 0;
armor_hurt_alpha = 0;