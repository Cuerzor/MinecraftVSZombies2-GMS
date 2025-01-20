event_inherited();

warp_x=0
warp_y=0
a=random(pi/300)-pi/600
b=random(1)+2

psPoolSpark=part_system_create()
part_system_depth(psPoolSpark,19)

charged=0
chargeColor=0
clr = c_white
wave = 0
caustic_x=0
caustic_y=0

left_x = level_left_border + 280
right_x = left_x + 320
top_z = 160
bottom_z = 480

//pool_surface = surface_create(right_x-left_x,bottom_z-top_z)
elec_surface = surface_create(right_x-left_x,bottom_z-top_z)