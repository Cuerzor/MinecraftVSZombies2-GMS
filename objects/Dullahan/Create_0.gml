event_inherited()
HP=300
basic_xspeed=-2/3
maxHP=300
cry_timer = irandom_range(100,200)
riding = 1
horse = enemy_create(x,y,66,party)
x=horse.x+rotary_x(0,-18,horse.image_angle,horse.image_xscale,horse.image_yscale)
y=horse.y+rotary_y(0,-18,horse.image_angle,horse.image_xscale,horse.image_yscale)
horse.owner = id
texture=2
fire_resistance=1
ileg_angle=-105
oleg_angle=-75
hand_angle = 0
leg_a=0
hand_a = 0
skeletal=1
attack_height = 75

body_index = 0
head= noone;
head_holding = 1