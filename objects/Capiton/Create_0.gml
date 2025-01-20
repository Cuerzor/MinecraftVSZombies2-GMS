cursor_sprite=-4

globalvar ResolutionWidth,ResolutionHeight,ParticleModifier,view_xscale,view_yscale;

view_xscale=1
view_yscale=1

global.PlotPlace = 0;
global.StoreBranch = 1
global.entering = 0
global.StageTransition = 0
global.MapTransition = 0;

global.OwnParty = 0
global.GameMode = game_mode.PVE
global.Texfilter = 1
global.TimeStopping = 0
global.CrusherLevel = 0

dialogs_init();
almanac_strings_init();
store_strings_init();
advice_init();
other_strings_init();
music_strings_init();
chess_strings_init();

loading_order = 0

ResolutionWidth = 800
ResolutionHeight = 600

ParticleModifier = 1

global.shadowSurface = noone;
global.lightSurface = noone;
global.darkSurface = noone;
global.AprilFool = (current_month == 4 and current_day == 1)

gpu_set_texfilter(global.Texfilter)
persistent=1
randomize()



var cap;
version="MC大战僵尸2 ver "+global.Version+" "
capiton=capiton_choose()
cap=capiton
if capiton="random" do {
    cap=capiton_choose()
}until cap!="random"

window_set_caption(string(version)+string(cap))

display_reset(global.AntiAliasingLevel , 0);

global.Plot=0
global.ps_above=part_system_create()
part_system_depth(global.ps_above,-700)

global.partIceShard = part_type_create()
part_type_sprite(global.partIceShard,sprIceShard,0,0,1)
part_type_direction(global.partIceShard,45,135,0,5)
part_type_gravity(global.partIceShard,0.4,-90)
part_type_orientation(global.partIceShard,0,0,0,0,1)
part_type_size(global.partIceShard,0.25,1,0,0)

global.partStar=part_type_create()
part_type_sprite(global.partStar,sprStar,0,0,1)
part_type_speed(global.partStar,-2,2,0,0)
part_type_direction(global.partStar,45,135,0,5)
part_type_gravity(global.partStar,0.4,-90)
part_type_life(global.partStar,30,30)

global.partWeldingFlash=part_type_create()
part_type_alpha1(global.partWeldingFlash,1)
part_type_sprite(global.partWeldingFlash,sprLight,0,0,1)
part_type_size(global.partWeldingFlash,0.2,0.3,0,0)
part_type_life(global.partWeldingFlash,2,2)

global.partDirt=part_type_create()
part_type_sprite(global.partDirt,sprDirt,0,0,1)
part_type_direction(global.partDirt,45,135,0,5)
part_type_gravity(global.partDirt,0.4,-90)

global.partSoul=part_type_create()
part_type_color1(global.partSoul,c_white)
part_type_alpha1(global.partSoul,0.5)
part_type_shape(global.partSoul,pt_shape_smoke)
part_type_size(global.partSoul,0.1,0.1,0,0)
part_type_speed(global.partSoul,-2,2,0,0)
part_type_direction(global.partSoul,-90,-90,0,0)
part_type_gravity(global.partSoul,0.2,-90)
part_type_life(global.partSoul,15,15)

global.partCrack=part_type_create()
part_type_sprite(global.partCrack,sprCrack,0,0,1)
part_type_size(global.partCrack,0.5,0.5,0,0)
part_type_speed(global.partCrack,-2,5,0,0)
part_type_direction(global.partCrack,45,135,0,0)
part_type_gravity(global.partCrack,0.5,-90)
part_type_life(global.partCrack,15,15)

global.partSmoke=part_type_create()
part_type_sprite(global.partSmoke,sprSmoke,1,1,0)
part_type_life(global.partSmoke,50,50)
part_type_speed(global.partSmoke,1,1,0,0.1)
part_type_direction(global.partSmoke,85,95,0,5)

global.partExplosion=part_type_create()
part_type_sprite(global.partExplosion,sprExplosion,1,1,0)
part_type_life(global.partExplosion,10,10)

global.partFire=part_type_create()
part_type_sprite(global.partFire,sprFire,1,0,0)
part_type_life(global.partFire,15,15)
part_type_gravity(global.partFire,0.1,90)
part_type_size(global.partFire,1.5,2,0,0)

global.partCursedFire=part_type_create()
part_type_sprite(global.partCursedFire,sprCursedFire,1,0,0)
part_type_life(global.partCursedFire,15,15)
part_type_gravity(global.partCursedFire,0.1,90)
part_type_size(global.partCursedFire,1.5,2,0,0)

global.partEmber=part_type_create()
part_type_sprite(global.partEmber,sprEmber,0,0,1)
part_type_size(global.partEmber,2,2,-0.1,0)
part_type_life(global.partEmber,30,30)

global.partDotOutlineGravity=part_type_create()
part_type_sprite(global.partDotOutlineGravity,sprDotOutline,0,0,1)
part_type_gravity(global.partDotOutlineGravity,0.5,270)

global.partDot=part_type_create()
part_type_sprite(global.partDot,sprDot,0,0,1)

global.partDotGravity=part_type_create()
part_type_sprite(global.partDotGravity,sprDot,0,0,1)
part_type_gravity(global.partDotGravity,0.5,270)

global.partStatic=part_type_create()
part_type_sprite(global.partStatic,sprStatic,1,1,1)
part_type_size(global.partStatic,2,2,-0.1,0)
part_type_life(global.partStatic,30,30)

global.partWoodPlank=part_type_create()
part_type_life(global.partWoodPlank,15,15)
part_type_sprite(global.partWoodPlank,sprWoodPlank,0,0,0)
part_type_speed(global.partWoodPlank,1,5,0,0)
part_type_direction(global.partWoodPlank,45,135,0,0)
part_type_gravity(global.partWoodPlank,0.7,270)

global.partWoodStick=part_type_create()
part_type_life(global.partWoodStick,15,15)
part_type_sprite(global.partWoodStick,sprWoodStick,0,0,0)
part_type_speed(global.partWoodStick,1,5,0,0)
part_type_direction(global.partWoodStick,45,135,0,0)
part_type_gravity(global.partWoodStick,0.7,270)

global.partBubble=part_type_create()
part_type_life(global.partBubble,15,15)
part_type_sprite(global.partBubble,sprBubble,0,0,0)
part_type_speed(global.partBubble,1,3,0,0)
part_type_direction(global.partBubble,225,315,0,0)
part_type_gravity(global.partBubble,0.5,90)

global.partBubbleRed=part_type_create()
part_type_life(global.partBubbleRed,15,15)
part_type_sprite(global.partBubbleRed,sprBubbleRed,0,0,0)
part_type_speed(global.partBubbleRed,1,3,0,0)
part_type_direction(global.partBubbleRed,225,315,0,0)
part_type_gravity(global.partBubbleRed,0.5,90)

global.partFlash=part_type_create()
part_type_sprite(global.partFlash,sprFlash,0,0,0)
part_type_life(global.partFlash,5,5)

global.partPoolSpark=part_type_create()
part_type_sprite(global.partPoolSpark,sprPoolSparkly,0,0,0)
part_type_size(global.partPoolSpark,0.2,1,0,0)
part_type_speed(global.partPoolSpark,0.5,2,0,0)
part_type_direction(global.partPoolSpark,180,180,0,0)
part_type_life(global.partPoolSpark,10,60)

global.partFleshPart=part_type_create()
part_type_sprite(global.partFleshPart,sprFleshPart,0,0,1)
part_type_speed(global.partFleshPart,2,2,0,0)
part_type_direction(global.partFleshPart,0,360,0,0)
part_type_gravity(global.partFleshPart,1,-90)
part_type_life(global.partFleshPart,15,15)
part_type_orientation(global.partFleshPart,0,360,0,1,0)
part_type_alpha2(global.partFleshPart,1,0)

global.partMagicFall=part_type_create()
part_type_sprite(global.partMagicFall,sprMagicStar,0,0,1)
part_type_speed(global.partMagicFall,3,3,0,0)
part_type_direction(global.partMagicFall,270,270,0,0)
part_type_life(global.partMagicFall,15,30)
part_type_orientation(global.partMagicFall,0,360,6,0,0)
part_type_alpha2(global.partMagicFall,1,0)

global.partHealthStar=part_type_create()
part_type_sprite(global.partHealthStar,sprMagicStar,0,0,1)
part_type_speed(global.partHealthStar,2,2,0,0)
part_type_direction(global.partHealthStar,90,90,0,0)
part_type_life(global.partHealthStar,15,30)
part_type_alpha2(global.partHealthStar,1,0)

global.partZ=part_type_create()
part_type_sprite(global.partZ,sprZ,0,0,1)
part_type_speed(global.partZ,1,1,0,0)
part_type_direction(global.partZ,0,0,0,0)
part_type_gravity(global.partZ,0.1,90)
part_type_life(global.partZ,30,30)
part_type_alpha2(global.partZ,1,0)

global.partSpike=part_type_create()
part_type_sprite(global.partSpike,sprSpike,0,0,1)
part_type_speed(global.partSpike,1,1,-1/15,0)
part_type_direction(global.partSpike,90,90,0,0)
part_type_life(global.partSpike,15,15)
part_type_alpha2(global.partSpike,1,0)

global.partDiamondSpike=part_type_create()
part_type_sprite(global.partDiamondSpike,sprDiamondSpike,0,0,1)
part_type_speed(global.partDiamondSpike,1,1,-1/15,0)
part_type_direction(global.partDiamondSpike,90,90,0,0)
part_type_life(global.partDiamondSpike,15,15)
part_type_alpha2(global.partDiamondSpike,1,0)

global.partPsychicSmoke=part_type_create()
part_type_sprite(global.partPsychicSmoke,sprSmoke,0,0,1)
part_type_speed(global.partPsychicSmoke,3,3,-1/10,0)
part_type_direction(global.partPsychicSmoke,0,360,0,0)
part_type_life(global.partPsychicSmoke,30,30)
part_type_alpha2(global.partPsychicSmoke,1,0)
part_type_color1(global.partPsychicSmoke,make_color_rgb(255,0,255))

global.partDroplet=part_type_create()
part_type_sprite(global.partDroplet,sprDroplet,0,0,1)
part_type_speed(global.partDroplet,2,2,-1/10,0)
part_type_size(global.partDroplet,2,2,0,0)
part_type_direction(global.partDroplet,45,135,0,0)
part_type_life(global.partDroplet,15,15)
part_type_gravity(global.partDroplet,0.3,270)

global.partWitherFragment=part_type_create()
part_type_sprite(global.partWitherFragment,sprWitherFragment,0,0,1)
part_type_speed(global.partWitherFragment,2,2,0,0)
part_type_direction(global.partWitherFragment,0,360,0,0)
part_type_gravity(global.partWitherFragment,1,-90)
part_type_life(global.partWitherFragment,15,15)
part_type_orientation(global.partWitherFragment,0,360,0,1,0)
part_type_alpha2(global.partWitherFragment,1,0)

global.partBinary=part_type_create()
part_type_sprite(global.partBinary,sprBinary,1,0,1)
part_type_speed(global.partBinary,4.5,9,-0.4,0)
part_type_direction(global.partBinary,0,360,0,0)
part_type_life(global.partBinary,20,20)
part_type_size(global.partBinary,1,2,0,0)
part_type_alpha2(global.partBinary,1,0)

global.partZombie=part_type_create()
part_type_sprite(global.partZombie,sprPartZombie,1,0,1)



part_type_speed(global.partZombie,0,10,0,0)
part_type_direction(global.partZombie,0,180,0,5)
part_type_gravity(global.partZombie,0.4,-90)
part_type_life(global.partZombie,90,90)
part_type_orientation(global.partZombie,0,360,random_range(-5,5),0,false);