/// @param variable
/// @param depth

if !part_system_exists(argument0){
    var ps;

        ps=part_system_create()
        part_system_depth(ps,argument1)

    return ps;
}else {
    part_system_depth(argument0,argument1)
    return argument0;
}
