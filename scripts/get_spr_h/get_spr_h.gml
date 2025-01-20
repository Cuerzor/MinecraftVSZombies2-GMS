var spr,index,sur,w,h,con,t,b;
spr=argument0;
index=argument1;

w=sprite_get_width(spr);
h=sprite_get_height(spr);
sur = surface_create(w,h);
surface_set_target(sur);
draw_clear_alpha(c_white,0);
draw_sprite(spr,index,0,0);
con=sprite_create_from_surface(sur,0,0,w,h,0,0,0,0);
t=sprite_get_bbox_top(con);
b=sprite_get_bbox_bottom(con);
surface_reset_target();

sprite_delete(con);
surface_free(sur);

return b-t;
