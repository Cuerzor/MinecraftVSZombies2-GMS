event_inherited()
level_clear = 0;
action_init()
action_timer = 150;
butt_angle = 0;
waist_angle = 0;
chest_angle = 0;
neck_angle = 0;
head_angle = 0;
jaws_angle = 0;
outer_upper_arm_angle = 0;
outer_lower_arm_angle = 0;
inner_upper_arm_angle = 0;
inner_lower_arm_angle = 0;
inner_upper_arm_yscale = 1;
outer_upper_arm_yscale = 1;
giant_action_save();
giant_action_play(0);

dead = false;
died = false;
death_timer = 0;
cry_timer = 240;
position_init(y,0)
row=get_row(z)

for (var i = 0; i < 12; i ++)
{
	carcasses[i] = noone;
}


HP=10000
maxHP=10000

texture=TextureType.Flesh;
party = !global.OwnParty;