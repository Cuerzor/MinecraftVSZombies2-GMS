pausing = LevelMain.pausing and pausable
charged=0

elec_surface = sur_create(elec_surface,right_x-left_x,bottom_z-top_z)
surface_set_target(elec_surface)
draw_clear_alpha(c_white,0)
surface_reset_target()