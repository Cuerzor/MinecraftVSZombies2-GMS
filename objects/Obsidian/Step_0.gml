event_inherited()

image_speed = 0;
if stopped exit;

if bean=1 {
    bean=0
    HP=10000
    hardened = 1
    var hurt;
    hurt=part_emitter_create(partSystem)
    part_emitter_region(partSystem,hurt,x-20,x+20,y-20,y+20,ps_shape_ellipse,ps_distr_linear)
    audio_play_sound(sndGem,10,0)
    part_type_color1(global.partCrack,c_white)
    part_emitter_burst(partSystem,hurt,global.partCrack,8)
    part_emitter_destroy(partSystem,hurt)
}

if HP < 4000 hardened = 0

if hardened maxHP = 10000
else maxHP = 4000

if(HP>2666 and HP<=4000) image_index=0
if(HP>1333 and HP<=2666) image_index=1
if(HP>0 and HP<=1333) image_index=2
if(HP>4000 and HP<=6000) image_index=3
if(HP>6000 and HP<=8000) image_index=4
if(HP>8000) image_index=5


