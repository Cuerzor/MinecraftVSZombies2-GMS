event_inherited()
position_init(y,0)

cold_resistance = 1

invisible = 1
row = get_row(z)
image_alpha = 0
shadow_init(2,5,0,x,y-sprite_height/8)
HP=5000
maxHP =5000

pausable = 0

NoGravity = true
var i;
for (i = 6;i>=1;i-=1){
    tentacle_angle[i]=0
    tentacle_index[i]=0
    tentacle_a[i]=random(0.5)+0.5
}
target_x = x
target_z = z
previous_x = x
previous_z = z
moving_time = 0
moving = 0
move_timer = 150
pulling_mouse = 0

window_width = 800
window_x = 0
window_contract_speed = 0.75
spike_expand = 0
debuted = 0
portal_timer = 0
card_refresh_timer = 0

error_shown[0] = 0
error_shown[1] = 0
error_shown[2] = 0
error_shown[3] = 0
error_shown[4] = 0
error_shown[5] = 0

cleared = get_next_level(2)>11

