var i;
for(i=1;i<10;i+=1){
if keyboard_check_pressed(ord(string(i))){
    if !instance_exists(Belt) with Card if x=level_left_border+i*48{
        event_perform(ev_mouse,ev_left_press)
    }
    if instance_exists(Belt) with Card if (scroll_mode) and number=i{
        event_perform(ev_mouse,ev_left_press)
    }
}
}

if keyboard_check_pressed(ord("0")){
    if !instance_exists(Belt) with Card if x=700{
        event_perform(ev_mouse,ev_left_press)
    }
    if instance_exists(Belt) with Card if (scroll_mode) and number=10{
        event_perform(ev_mouse,ev_left_press)
    }
}

if keyboard_check_pressed(192){
    var success;
    success=0
    with Energy {
        event_perform(ev_mouse,ev_left_press)
		success = 1
    }
    if !success {
        with Gear event_perform(ev_mouse,ev_left_press)
    }
}if keyboard_check_pressed(ord("Q")) with PickaxeSlot{
    event_perform(ev_mouse,ev_left_press)
}if keyboard_check_pressed(ord("W")) with StarShardSlot{
    event_perform(ev_mouse,ev_left_press)
}


if debug_mode=1 and !pausing{
    var eme;
    if keyboard_check_pressed(ord("X")){
        item_create(mouse_x,mouse_y,1,Emerald)
    }if keyboard_check_pressed(ord("C")){
        item_create(mouse_x,mouse_y,1,Ruby)
    }if keyboard_check_pressed(ord("V")){
        item_create(mouse_x,mouse_y,1,Diamond)
    }
    if keyboard_check_pressed(ord("B")){
        item_create(mouse_x,mouse_y,1,StarShard)
    }    
	
}

