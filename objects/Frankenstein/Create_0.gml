event_inherited()

steel=0
inAir=0
order=0
lightning_seed=0

rocketTargetx=0
rocketTargetg=0

action=-4
actiontimer=0
actionFrame=0
actPausing=0
discharging=0
jumping=0
jumptime=0
eyelight=0
eyelighttimer=0
explosiontimer=150
shorted=0
shortCountDown=240
death=0
x_offset=0

head_x=x
head_y=y
haveHead=1

eye_x=x
eye_y=y

body_x=x
body_y=y

head_angle=22.5
body_angle=45
RUarm_angle=45//90
LUarm_angle=45//90
RLarm_angle=-22.5
LLarm_angle=-22.5

RLarm_sprite=sprFrankLowerArm

RUleg_angle=-60
LUleg_angle=0
RLleg_angle=60
LLleg_angle=90
legheight=70//91

RUarm_x=x
RUarm_y=y

LUarm_x=x
LUarm_y=y

RLarm_x=x
RLarm_y=y

LLarm_x=x
LLarm_y=y

LUleg_x=x
LUleg_y=y

LLleg_x=x
LLleg_y=y

RUleg_x=x
RUleg_y=y

RLleg_x=x
RLleg_y=y

frank_action_save()

position_init(y+legheight,0)
oEheight=Eheight
row=get_row(z)


mode=0
HP=20000
maxHP=20000
debut_timer=30;
image_speed=0

texture=1

woken=0
dx=0
chargeSound=-1

xsp=0
ysp=0
Jtx=x
Jty=ground
atk=0
dead=0
party=!global.OwnParty

