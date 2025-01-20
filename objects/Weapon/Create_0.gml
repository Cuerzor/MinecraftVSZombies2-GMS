event_inherited()
object_type = ObjectType.Weapon
pointing = 0
cursed = false;
levitated = 0
sleeping=0
shorted=0
watered=0
invalid=0
frozen=0
curtained = 0
command = 0

short_timer=-1
watered_timer=-1
sleeping_timer=-1
sleeping_z_timer= -1
curtain_timer = -1

NoGravity = false

unable=0

stopped=0
protector = noone;

original_party=global.OwnParty

charmed = false;
glow_guard = false;
controller = noone;
mind_clearable = 1

partSystem = part_system_create()
part_system_depth(partSystem,depth-1)

//surface = surface_create(sprite_width/image_xscale,sprite_height/image_yscale)
weapon_surface = surface_create(240,152)

type=weapon_get_type(object_index)
weapon_set_attribute(type)
sound=weapon_get_sound(type)
texture=weapon_get_texture(type)
/*1=Flesh
2=Bone
3=Stone
4=Metal
5=Plant
6=Ice
7=Wood
8=Leather
9=Diamond
*/

aboveWater = 0

damageSoundtimer = 0;

if nightUse invalid=LevelMain.time


curse_bound=-4
HP=300
maxHP = 300
bean=0
roomPlace=-4
dead = 0

basic_xscale = 1;
basic_yscale = 1;
xscale_reverse_modifier = 1;
xscale_modifier = 1;
yscale_modifier = 1;

party=global.OwnParty

position_init(y+32,0)
shadow_init(1,1,1,x,y+32)
NoShadow=0

nobean=0

damage=0
carrier=-4

ShootHeight=32
ShootRange=800
ShootDis=12
BulletHeight=6
embable=0

deathReason=1
white_alpha=0
choosing_white_alpha = 0
private_white_alpha = 0
magenta_alpha=0
curtain_alpha=0
curtain_a = 0

/* */
/*  */
