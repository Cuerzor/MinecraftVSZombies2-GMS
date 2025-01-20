//Arguments:
//0: alpha

surface_set_target(global.darkSurface)

draw_set_color(c_black)
draw_set_alpha(argument0)
draw_rectangle(0,0,1400,600,0)
draw_set_alpha(1)
draw_set_color(c_white)

surface_reset_target()

