

var wpn,dpt,pointable;
dpt = 100000
wpn = -4

if is_time_stopping() exit;

with Weapon{
    if (pausing or party!=global.OwnParty or cursed) continue;
    pointable = 0
    choosing_white_alpha=0
    if (Picking.type == 0 
	or (Picking.type == -3 and !unable and bean=0 and !nobean and object_index!=Anvil)) {
		if object_index==LilyPad {
            if !passenger pointable =1
        }else
            pointable = 1
    }else if (Picking.type == -2) {
        if (object_index==TNT or object_index==GravitationBomb){
            pointable = 1
        }else if (object_index==ThunderDrum) 
		{
            if (ready == 1 and bean == false)
				pointable = 1;
        }
		else if (object_index==GiantBowl){
			if store>= 1 pointable = 1
		}
    }
    
    if party=global.OwnParty and pointable{
        if position_meeting(mouse_x,mouse_y,id){
			
            if depth<dpt{
                wpn=id
                dpt=depth
            }else if depth==dpt{
                if id>wpn wpn=id
            }
			if object_index== StoneFence{	
				if instance_exists(protected){
					if mouse_y<=y-10{
						wpn = protected;
						break;
					}else{
						wpn =id;
						break;
					}
				}else{
					wpn = id
					break;
				}
			}
			
        }
    }
}
with wpn{
    choosing_white_alpha=0.5
    
    if (pausing or party!=global.OwnParty or cursed) exit;
    if mouse_check_button_pressed(mb_left){
        
		//铲掉
        if(Picking.type == 0){
            if object_index!=LilyPad and object_index!=MineTNT{
                instance_destroy()
            }else {
                if object_index=LilyPad if !passenger weapon_play_sound(sound,1)
                if object_index=MineTNT if ready=1 weapon_play_sound(sound,1)
                instance_destroy()
            }
			picking_reset();
        }
		//空手
		else if(Picking.type == -1) {
			if !unable{
				
			}
        }
		//驱动
		else if(Picking.type == -2) 
		{
			if !unable{
            if object_index=TNT or object_index==GravitationBomb{
                if ready=0 if instance_exists(Energy) 
				if LevelMain.energy>=card_get_drive_price(type){
                    energy_add(-card_get_drive_price(type))
                    event_user(0)
                    picking_reset();
                }if !instance_exists(Energy){
                    ready=1
                    event_user(0)
                    picking_reset();
                }
            }else if object_index=ThunderDrum{
                if ready=1 {
                    if instance_exists(Energy) {
                        if LevelMain.energy>=card_get_drive_price(type){
                            energy_add(-card_get_drive_price(type))
                            ready=0
                            drived = 1
                            picking_reset();
                        }
                    }else{
                        ready=0
                        drived = 1
                        picking_reset();
					}
                }
            }else if object_index=GiantBowl{
				if store>=1{
					instance_create_depth(x,y,-720,StarShard)
					store-=1
					picking_reset();
				}
			}
			}
        }
		//使用能量豆
		else if(Picking.type == -3){
			if bean=0 and !nobean and !unable and object_index!=Anvil{
				picking_reset();
				LevelMain.shard_count-=1
				bean=1
				audio_play_sound(sndStarShardUse,10,0)
				instance_create_depth(x, y, -731, StarEffect)
			}
        }
    }
    

}

