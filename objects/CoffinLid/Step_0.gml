event_inherited()

if handed=0{
    depth = -z-1
    if instance_exists(coffinRoom) {
        depth = coffinRoom.depth-1
		y = coffinRoom.y
    }
}else{
    if instance_exists(owner) {
        depth=owner.depth-1
    }
}

if LevelMain.pausing or LevelMain.death and pausable  exit;

out_timer = alarm_go(out_timer);
if (alarm_triggered(out_timer))
{
	event_user(0)
}

image_index = ((maxHP - HP) div (maxHP * 0.2))

if dead {
    if deathReason = 1{
        var stone;
        stone=part_emitter_create(partSystem)
        part_emitter_region(partSystem,stone,x-sprite_width/2,x+sprite_width/2,y,y-sprite_height,ps_shape_rectangle,ps_distr_linear)
        part_type_color1(global.partCrack,c_dkgray)
        part_emitter_burst(partSystem,stone,global.partCrack,100)
        part_emitter_destroy(partSystem,stone)
        weapon_play_sound(1,1)
        instance_destroy()
    }if deathReason = 2{
        instance_destroy()
    }
        
    if handed=0 and instance_exists(coffinRoom){
        var zombie;
        zombie=enemy_create(x-16,y+8,1)
        zombie.row=row
        zombie.charmed = charmed
        zombie.mind_clearable = mind_clearable
        zombie.controller = controller
    
    }
}

if handed=0{

}else{
    if instance_exists(owner) {
        x=owner.x-10*owner.image_xscale
        z=owner.z
		height = owner.height
		charmed = owner.charmed
		controller = owner.controller
		mind_clearable = owner.mind_clearable
		charmer_party = owner.charmer_party
        if owner.HP<=0 HP=0
    }else HP=0
}

