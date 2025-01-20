
if clickable{

	//Battling
	if LevelMain.pausing=0 and LevelMain.clear=0 and LevelMain.choosing=0 and !is_time_stopping() and !Picking.frame_lock{
		if type>0{
		    //Cancel
		    if Picking.type>0 {
		        picking_reset();
		        audio_play_sound(sndTap,10,0)
		    }
		    //Pickup
		    else if (Picking.type == -1 and (meable=1 and tmable=1 and Sable=1 or scroll_mode)){
				picking_set(type, price, id, command);
		        audio_play_sound(sndPick,10,0)
		    }
    
		    //Cannot be Picked up
		    if (meable=0 or tmable=0 or Sable=0) and !scroll_mode{
		        audio_play_sound(sndBuzzer,10,0)
		    }

		//TxtBoxes
		var suc;
		suc=0

		if tmable=0 and LevelMain.NOTIME=0 and !scroll_mode{
		    suc=show_text_box(1,0,150)
		    if suc LevelMain.NOTIME=1
		}else if meable=0 and LevelMain.NOME=0 and !scroll_mode{
		    suc=show_text_box(2,0,150)
		    if suc LevelMain.NOME=1
		}

		}
		//Pearls
		else if meable and Sable{
		    if type=-1 {
		        with BoundBoard.Pearl {
		            backing=1
		            speed=0
		        }
		        audio_play_sound(sndStarShardUse,10,0)
		    }if type=-2{
		        BoundBoard.LengthAdded=1
		        audio_play_sound(sndGem,10,0)
		    }if type=-3{
		        with BoundBoard{
		            Pearl=instance_create_depth(x+40,y,0,SupernaturalPearl)
		            Pearl.obj=id
		            cooling=1
		        }audio_play_sound(sndGem,10,0)
		    }energy_add(-price)
		}

	
	}
	//Choosing Cards
	if (LevelMain.choosing=1){
	    if instance_exists(CardChooser){
		    if (CardChooser.y <= 72 and choosing=2){
		        audio_play_sound(sndTap,10,0)
		        with Card {
		            if order>other.order and (choosing=2 or choosing=1){
		                order-=1
		            }
		        }
		        order=0
		        Energy.choosing_order-=1
		        choosing=3
		        moving_speed=point_distance(x,y,original_x,original_y)/3
		        CardChooser.number-=1
		    }
	    }
	}
}


