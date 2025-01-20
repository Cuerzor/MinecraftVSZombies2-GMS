/// @description Insert description here
// You can write your code in this editor

event_inherited();

if discharging=1{
    draw_set_color(c_blue)
    repeat 3 draw_lightning(x-70,y-140,dx,y-get_eheight(dx,z),lightning_seed,10)
    draw_set_color(c_white)
    repeat 3 draw_lightning(x-70,y-140,dx,y-get_eheight(dx,z),lightning_seed*2,10)
}