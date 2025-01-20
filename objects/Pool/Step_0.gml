if pausing exit;

wave += 1/20
wave = wave mod (2*pi)

chargeColor+=1
chargeColor = chargeColor mod 6
if chargeColor<3{
    clr=c_yellow
}if chargeColor>=3{
    clr=c_blue
}


warp_x += random_range( pi / 60, pi / 30);
warp_y += random_range( pi / 60, pi / 30);
warp_x = warp_x mod (4*pi);
warp_y = warp_y mod (4*pi);
caustic_x+=-0.004
caustic_y+=-0.003
caustic_x = caustic_x mod 1
caustic_y = caustic_y mod 1

if !LevelMain.nightmare{
    psPoolSpark=ps_create(psPoolSpark,19)
    var pe;
    pe=part_emitter_create(psPoolSpark)
    part_emitter_region(psPoolSpark,pe,level_left_border + 400,level_left_border + 620,181,321,ps_shape_ellipse,ps_distr_gaussian)
    part_emitter_burst(psPoolSpark,pe,global.partPoolSpark,1)
    part_emitter_destroy(psPoolSpark,pe)
}



if charged=1{
    var pe;
    pe=part_emitter_create(psPoolSpark)
    part_emitter_region(psPoolSpark,pe,left_x,right_x,150,470,ps_shape_rectangle,ps_distr_linear)
    part_emitter_burst(psPoolSpark,pe,global.partStatic,5)
    part_emitter_destroy(psPoolSpark,pe)
}

