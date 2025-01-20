/// @param x
/// @param y
/// @param button
/// @param owner
/// @param depth
/// @param type
/// @param text
/// @param argument
/// @param in_level

var button;
button=instance_create_depth(argument0,argument1,argument4,argument2)

if argument3 < 100000
    button.obj = -4;
else 
    button.obj = argument3

button.type = argument5;

button.txt = argument6;

if argument5 = 4{
    if argument7 = 0
        button.returnRoom = -4;
    else 
        button.returnRoom = argument7
}else if argument5 = 15{
    button.option = argument7
}
    
button.inLevel = argument8

return button;
