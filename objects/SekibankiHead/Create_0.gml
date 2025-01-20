event_inherited()
HP = 7521
maxHP=7521
stop = 0
image_speed = 0
flying = 0
fly_timer = 30;
spliting = 0
flying_frame=0
flying_angle = 180
flying_distance=0
flying_originx = 0
flying_originz = 0
image_a=0
action_mode=0
action_timer = 150
target_z = z
texture = 1
row = get_row(z)
dead = 0
phantom_sur = surface_create(room_width,room_height)

move_xspeed = -7
move_zspeed = 0

shooting_laser = false;
laser_angle = 225
laser_a = 0

for(var i=0;i<=15;i++){
	phantom_x[i] = x
	phantom_y[i] = y
}