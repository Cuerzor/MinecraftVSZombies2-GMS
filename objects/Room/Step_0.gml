if LevelMain.pausing or LevelMain.death || LevelMain.choosing exit;

weapon=-4
weaponType=0
lilypad=-4
fence = -4
with Weapon{
    if x>=other.x and x<other.x+80 and row=other.row  and height<=80
	{
	
		if (object_index==LilyPad) 
		{
			other.lilypad=id
		}
		else if (object_index==StoneFence or (object_index == CommandBlock and change_into = 27))
		{
			other.fence=id
		}
		else if (object_index==Devourer or (object_index == CommandBlock and change_into = 32))
		{
			if (!bean)
			{
				other.weaponType=type
				other.weapon=id
			}
		}
        else if !(object_index == DreamSilk or (object_index == CommandBlock and (change_into = 20 or change_into = 13)))
		{
            other.weaponType=type
            other.weapon=id
        }
    }
}
with Obstacle{
    if x>=other.x and x<other.x+80 and row=other.row {
        
        switch object_index{
            case CoffinRoom:
                other.weapon=id
                other.weaponType = -1;
            break;
            case Bound:
                other.weapon=id
                other.weaponType = -2;
            break;
        }
    }
}

with Spawner{
    if x>=other.x and x<other.x+80 and row=other.row 
	{
        other.weapon=id
        other.weaponType = -3;
    }
}

able=1

#region 驱动发射器
if Picking.type == 14{
	if weaponType!=0 and weaponType!= 14 able=0
	with Drivenser {
		if id=other.weapon{
			if power_level>=5 or other.weapon.party != global.OwnParty other.able=0
		}
	}
}
#endregion 
#region 美梦丝
else if Picking.type == 20 {
    if weaponType>0{
        if !weapon.sleepable or weapon.sleeping or weapon.unable or weapon.party != global.OwnParty able = 0
    }else able = 0
}
#endregion 
#region 石护罩
else if Picking.type == 27 {
    if weaponType<0 
		able = 0
	if (global.ObsidianFirstAidGot == true)
	{
		if instance_exists(fence) 
		{
			if (fence.HP >= fence.maxHP)
				able = 0;
		}
	}
	else
	{
		if instance_exists(fence) 
			able = 0
	}
}
#endregion 
#region 吞噬者
else if Picking.type == 32 {
    if weaponType != -3 able = 0
	with (Devourer)
	{
		if (x>=other.x and x<other.x+80 and row=other.row  and height<=80)
		{
			other.able = 0;
		}
	}
}
#endregion 
#region 紫卡
else if Picking.type>100 {
	var UpgradeBase;
	UpgradeBase = 0;
    switch Picking.type{
        case 101:UpgradeBase=1
        break;
        case 102:UpgradeBase=15
        break;
        case 103:UpgradeBase=21
        break;
        case 115:UpgradeBase=22
        break;
    }
    able = (weaponType == UpgradeBase) 
} 
#endregion 
#region 一般器械
else{
	if weaponType!=0 able=0
	
	if (global.ObsidianFirstAidGot == true)
	{
		#region 黑曜石
		if (Picking.type == 3)
		{
			with Obsidian {
				if id=other.weapon{
					if (HP < 4000) other.able=1
				}
			}
		}
		#endregion 
	
		#region 梦境结晶
		if (Picking.type == 19)
		{
			with DreamCrystal {
				if id=other.weapon{
					if (HP < maxHP) other.able=1
				}
			}
		}
		#endregion 
		
		#region 闪电之珠
		if (Picking.type == WeaponType.LightningOrb)
		{
			with (LightningOrb) 
			{
				if (id==other.weapon)
				{
					if (HP < maxHP) other.able=1
				}
			}
		}
		#endregion 
	}
	
	if instance_exists(weapon) 
		if weapon.party != global.OwnParty able = 0
	
}
#endregion 

//陆上
if type=0{
    if Picking.type == WeaponType.VortexHopper or Picking.type == WeaponType.LilyPad{
        able=0
    }
}
//水上
else if type=1 {
    if Picking.type != WeaponType.LilyPad and Picking.type != WeaponType.VortexHopper
	{
        if Picking.type == WeaponType.MineTNT 
		or Picking.type == WeaponType.GravityBlock 
		or Picking.type == WeaponType.SpikeBlock
		or Picking.type == WeaponType.Necrotombstone
			able=0
        if !instance_exists(lilypad) 
			able=0
    }else 
		if instance_exists(lilypad) 
			able=0
}







sprite_index = -4
if LevelMain.stage == 3 and x<level_left_border + 440 image_index = 1

var rm;
rm=instance_position(mouse_x,mouse_y,Room)
if id == rm {
    if Picking.type>0 {
        if able 
            sprite_index = sprPlaceable 
        else 
            sprite_index = sprUnplaceable
    }
}
//position_set(0,-72)
row=get_row(z)



#region 鼠标点击

if (!Picking.frame_lock and instance_position(mouse_x,mouse_y,Room) == id and mouse_check_button_pressed(mb_left))
{
	var pickingClear;
	pickingClear=0

	#region 提示信息
	var weaponName,baseName,suc;
	weaponName="皮卡丘"
	baseName="皮丘"
	suc=0

	#region 美梦丝
	if Picking.type == WeaponType.DreamSilk{
	    if able = 0 and !LevelMain.DREAMSILK{
	        suc=show_text_box(9,0,150)
	        weaponName=WeaponName[20]
	        if suc LevelMain.DREAMSILK=1
	    }
	}
	#endregion
	
	#region 升级器械
	else if Picking.type > 100{
	    switch Picking.type{
	        case WeaponType.Snipenser:
	            if weaponType != WeaponType.Dispenser and !LevelMain.UPGRADE_SD{
	                suc=show_text_box(7,0,150)
	                weaponName=WeaponName[101]
	                baseName=WeaponName[1]
	                if suc LevelMain.UPGRADE_SD = true;
	            }
	        break;
	        case WeaponType.AntiGravityBlock:
	            if weaponType != WeaponType.GravityBlock and !LevelMain.UPGRADE_AGB{
	                suc=show_text_box(7,0,150)
	                weaponName=WeaponName[102]
	                baseName=WeaponName[15]
	                if suc LevelMain.UPGRADE_AGB = true;
	            }
	        break;
        
	        case WeaponType.GoldenDropper:
	            if weaponType!= WeaponType.WoodenDropper and !LevelMain.UPGRADE_GD{
	                suc=show_text_box(7,0,150)
	                weaponName=WeaponName[103]
	                baseName=WeaponName[21]
	                if suc LevelMain.UPGRADE_GD = true;
	            }
	        break;
        
	        case WeaponType.DiamondSpikes:
	            if weaponType!=22 and !LevelMain.UPGRADE_DS{
	                suc=show_text_box(7,0,150)
	                weaponName=WeaponName[115]
	                baseName=WeaponName[22]
	                if suc LevelMain.UPGRADE_DS = true;
	            }
	        break;
	    }
	}else
	#endregion

	#region 放在水上
	if type=1 {
	    if Picking.type == WeaponType.MineTNT {
	        if !LevelMain.NOPUTONWATER_MTNT{
	            suc=show_text_box(5,0,150)
	            weaponName = WeaponName[4]
	            if suc LevelMain.NOPUTONWATER_MTNT=1
	        }
	    }else if Picking.type == WeaponType.GravityBlock {
	        if !LevelMain.NOPUTONWATER_GB{
	            suc=show_text_box(5,0,150)
	            weaponName = WeaponName[15]
	            if suc LevelMain.NOPUTONWATER_GB=1
	        }
	    }else if Picking.type == WeaponType.SpikeBlock {
	        if !LevelMain.NOPUTONWATER_SB{
	            suc=show_text_box(5,0,150)
	            weaponName = WeaponName[22]
	            if suc LevelMain.NOPUTONWATER_SB=1
	        }
	    }else if Picking.type == WeaponType.Necrotombstone {
	        if !LevelMain.NOPUTONWATER_NTS{
	            suc=show_text_box(5,0,150)
	            weaponName = WeaponName[33]
	            if suc LevelMain.NOPUTONWATER_NTS=1
	        }
	    }else
		
    
	    //Put a Lilypad at first
	    if !lilypad 
		and Picking.type != WeaponType.VortexHopper 
		and Picking.type != WeaponType.LilyPad 
		and Picking.type != WeaponType.DreamSilk and Picking.type>0 and !LevelMain.PUTLILYPAD{
			suc=show_text_box(4,0,150)
			if suc LevelMain.PUTLILYPAD=1
		}
	}
	#endregion

	#region 放在地上
	else if type=0 {
	    if Picking.type == WeaponType.LilyPad and !LevelMain.NOPUTONLAND_LP{
        
	        suc=show_text_box(6,0,150)
	        weaponName = WeaponName[13]
	        if suc LevelMain.NOPUTONLAND_LP=1
	    }if Picking.type == WeaponType.VortexHopper and !LevelMain.NOPUTONLAND_VH{
        
	        suc=show_text_box(6,0,150)
	        weaponName = WeaponName[16]
	        if suc LevelMain.NOPUTONLAND_VH=1
	    }
	}
	#endregion

	#region 刷怪笼
	if (weaponType == -3) {
	    if (Picking.type != WeaponType.Devourer and Picking.type > 0) and !LevelMain.NOPUTONSPAWNER{
        
	        suc=show_text_box(10,0,150)
	        weaponName = WeaponName[Picking.type]
	        if suc LevelMain.NOPUTONSPAWNER=1
	    }
	}else
	{
		if (Picking.type == WeaponType.Devourer) and !LevelMain.ONLYONSPAWNER{
        
	        suc=show_text_box(11,0,150)
	        weaponName = WeaponName[Picking.type]
	        if suc LevelMain.ONLYONSPAWNER=1
	    }
	
	}
	#endregion

	if suc {
	    with TxtBox{
	        self.weaponName=weaponName
	        self.baseName=baseName
	    }
	}
	#endregion

	#region 放置器械
	var wpn,place_weapon;
	wpn=0
	place_weapon = wpn;

	if (able and Picking.type>0) {
		wpn=card_get_weapon(Picking.type)
		place_weapon = wpn;
	
	
		if (global.ObsidianFirstAidGot == true)
		{
			if ((Picking.type == 3 and weaponType == 3) 
			or (Picking.type == 19 and weaponType == 19)
			or (Picking.type == WeaponType.LightningOrb and weaponType == WeaponType.LightningOrb))
			{
				with (weapon)
				{
					HP = 0;
					dead = 1;
					deathReason = 2;
					other.weapon = noone;
					other.weaponType = 0;
				}
			}
		
			if (Picking.type == 27 and instance_exists(fence))
			{
				with (fence)
				{
					HP = 0;
					dead = 1;
					deathReason = 2;
					other.fence = noone;
				}
			}
		}
	
		//驱动发射器
		if (Picking.type == 14 and weaponType == 14){
		    with Drivenser 
			{
				if roomPlace=other.id and power_level<5{
				    power_level+=1
				    audio_play_sound(sndWakeUp,10,0)
				} 
			}
			pickingClear=1
		}
		else
		{
			if (Picking.command)
			{
				with (weapon_create(x+40,z,CommandBlock))
				{
					change_into = Picking.type;
					pickingClear = 1;
				}
			}
			else
			{
			    //一般器械
			    if Picking.type!=13 and Picking.type!=20 and Picking.type != 32 and Picking.type<101 and weaponType=0{
					weapon_create(x+40,z,place_weapon);
					pickingClear=1
			    }
    
			    //睡莲
			    else if Picking.type == 13 {
					if type=1 and !lilypad{
						weapon_create(x+40,z,place_weapon);
						pickingClear=1
					}
			    }
		
				//美梦丝
			    else if Picking.type == 20{
					if instance_exists(weapon){
						weapon_create(x+40,z,place_weapon);
						pickingClear=1
					}
			    }
			    //石护罩
			    else if Picking.type == 27{
					if !instance_exists(fence)
					{
						weapon_create(x+40,z,place_weapon);
						pickingClear=1
					}
			    }
				else if Picking.type == 32{
				    //吞噬者
					with (weapon_create(x+40,z,place_weapon))
					{
						spawner = other.weapon
					}
				    pickingClear=1
				}
			    //紫卡
			    else if Picking.type>100 {
			        var base_weapon,w;
			        switch(Picking.type){
			            case 101: wpn=Snipenser;base_weapon=Dispenser
			            break;
			            case 102: wpn=AntiGravityBlock;base_weapon=GravityBlock
			            break;
			            case 103: wpn=GoldenDropper;base_weapon=WoodenDropper
			            break;
			            case 115: wpn=DiamondSpikes;base_weapon=SpikeBlock
			            break;
			        }
    
			        with (base_weapon) 
					if roomPlace=other.id{
			            HP=0
			            deathReason=2
						dead = 1;
			            w=instance_create_depth(x,y,0,wpn)
			            w.row=other.row
			            w.roomPlace=other.id
			            with w position_init(other.z,other.height)
            
			        }
			        pickingClear=1
			    }
			}
		}
	}
	#endregion

	#region 清除拿取物品
	if pickingClear{
	    with Picking{
	        if other.type!=1{
	            if type != 14 or other.weaponType !=14
	                weapon_play_sound(obj.sound,1)
	        }
	        else audio_play_sound(sndWater,10,0)
			
			if (obj.object_index == Card)
			{
		        if !(obj.scroll_mode) 
				{
		            energy_add(-price)
					with obj{
						tmable=0
						event_user(1)
					}
		        }
				else with (obj)
				{
					instance_destroy()
				}
			}
			else if (obj.object_index == CardItem)
			{
		        with (obj)
				{
					instance_destroy()
				}
			}
        
        
        
	        obj=-4
	        type=-1
	        sprite_index=-1
	    }
	}
	#endregion
}
#endregion