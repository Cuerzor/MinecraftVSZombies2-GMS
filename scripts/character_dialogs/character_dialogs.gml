/// @param place
/// @param time
/// @param order

var place = argument0,
	time = argument1,
	order = argument2,
	text = "[获取文字失败]";

if position=0 {
	text = dialogs_level(place,time,order)
	switch (place){
	    case 1:
	        if time == 7 and order ==6 {
	            Wallet.display_timer = 150;
	        }
	    break;
	}
}

if position=1 {
	text = dialogs_map(place,time,order)
    
	switch (place){
	    case 2:
	        if time == 6 and order<= 5
	            music_set_volume(-1,-1/60);
	    break;
	    case 13:
	        if time == 1 {
	            if order == 4{
					var lay_id = layer_get_id("Background");
					var back_id = layer_background_get_id(lay_id);
					layer_background_alpha(back_id, min(1,layer_background_get_alpha(back_id) + 1/30));
				}
			}
	    break;
	}
}

if position=2{
	text = dialogs_note(place,order)
}

if position=3 and floor(global.Plot)==14{
	text = dialogs_store(time,order)
}

if position==4{
	text = dialogs_crusher(place,time,order)
}

if position==5{
	text = dialogs_plot(place,order)
}

return text;
