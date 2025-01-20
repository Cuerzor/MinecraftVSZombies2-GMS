global.shadowSurface = sur_create(global.shadowSurface,1400,600);

surface_set_target(global.shadowSurface)
draw_clear_alpha(c_black,0)
surface_reset_target()

if room == roomMainMap depth = 10000
else depth = 10