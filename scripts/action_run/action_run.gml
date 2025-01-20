///@params start_frame
///@params end_Frame
///@params transition
//  0:linear
//  1:instant
//  2:ease in
//  3:ease out
//  4:ease in and out
///@params start_value
///@params end_value
///@params current_frame




    var value, frame, steps;
    value=argument3
    frame=argument5-argument0
    steps=argument1-argument0
                
    switch argument2{
        case 0:value = lerp(argument3,argument4,linear(frame / steps));
        break;
        case 1:value = lerp(argument3,argument4,instant(frame / steps));
        break;
        case 2:value = lerp(argument3,argument4,ease_in(frame / steps));
        break;
        case 3:value = lerp(argument3,argument4,ease_out(frame / steps));
        break;
        case 4:value = lerp(argument3,argument4,ease_in_and_out(frame / steps));
        break;
    }
    return value;


