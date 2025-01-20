event_inherited()

if !cursed and shining {
	draw_light(x,y,120+(LevelMain.difficulty == game_difficulty.Easy)*80,120+(LevelMain.difficulty == game_difficulty.Easy)*80,c_fuchsia,1)
}
image_speed = 0;
if stopped exit;

if(HP>maxHP*2/3 and HP<=maxHP) image_index=0
if(HP>maxHP/3 and HP<=maxHP*2/3) image_index=1
if(HP>0 and HP<=maxHP/3) image_index=2



if HP< maxHP and !is_time_stopping(){
    HP += 4/3
    var peFall;
    peFall = part_emitter_create(partSystem);
    part_emitter_region(partSystem,peFall,x-32,x+32,y-32,y+32,ps_shape_ellipse,ps_distr_gaussian)
    part_type_color1(global.partHealthStar,c_lime)
    part_emitter_burst(partSystem,peFall,global.partHealthStar,-2)
    part_type_color1(global.partHealthStar,c_white)
    part_emitter_destroy(partSystem,peFall)
}
HP = min(maxHP,HP)
private_white_alpha = 0
if bean=1{
	invincible = 1
	shining = 1
	HP += maxHP/30
	sprite_index = sprDreamCrystalSupernatural
	image_xscale = random_range(1,1.01)
	image_yscale = image_xscale
	
	if ultimated = 0{
		if global.OverwatchSoundOpen{
			audio_play_sound(sndExperienceTranquillity,1000,0)
		}
		with instance_create_depth(x,y,-690,RainbowRing){
			party = other.party 
			position_init(other.z,other.height+32)
		}
		audio_play_sound(sndSparkle,10,0)
		ultimated = 1
	}
}else{
	sprite_index = sprDreamCrystal
	image_xscale = 1
	image_yscale = image_xscale
	shining = 0
	supernatural_timer = 150 
	ultimated = 0
	halo_timer = 5
}
if supernatural_timer==149 or supernatural_timer==147 or supernatural_timer==1 or supernatural_timer==3 private_white_alpha = 0.5
if supernatural_timer==148 or supernatural_timer==2 private_white_alpha = 1

supernatural_timer = timer_go(supernatural_timer)
halo_timer = timer_go(halo_timer)


if alarm_triggered(supernatural_timer){
	bean = 0
}

if alarm_triggered(halo_timer){
	instance_create_depth(x,y,-701,HaloRing)
	halo_timer=5
}