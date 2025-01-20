/// @description 绘制提示
// You can write your code in this editor
var bottom_x,bottom_y;
bottom_x = 80
bottom_y = 500
if (!burning)
{
	draw_sprite_ext(sprCandleSmoke,0,bottom_x,bottom_y-candle_length + smoke_yoffset, smoke_xscale, smoke_yscale, smoke_angle, c_white, smoke_alpha);
}

draw_set_font(fntYahei28)
draw_set_color(c_white)
draw_set_halign(fa_center)
draw_set_alpha(tips_alpha)
if (card_updating)
{
	draw_text(400,75,tips_text + strColon + "\n" + rumour_card_get_name(last_obtained_card, card_update_to));
}
else
{
	draw_text(400,75,tips_text + strColon + "\n" + rumour_card_get_name(last_obtained_card, card_state[last_obtained_card]));
}

if (choice_alpha > 0)
{
	draw_set_alpha(choice_alpha)
	var title = "快去告诉58，文本出错了！",
		choice;
		
	choice[0] = "快去告诉58，文本出错了！";
	choice[1] = "快去告诉58，文本出错了！";
	choice[2] = "快去告诉58，文本出错了！";
		
	switch (current_choice)
	{
		case RumourChoiceType.WitnessOfConflict:
			title = "谁是能够证明冲突存在的证人？";
			choice[0] = "宫古芳香";
			choice[1] = "稗田阿求";
			choice[2] = "霍青娥";
			break;
			
		case RumourChoiceType.LeakyWords:
			title = "有破绽的一句话是？";
			choice[0] = "回收厂已经消失了";
			choice[1] = "断掉的吊珠是被踩掉的";
			choice[2] = "芳香被骗走，然后刺了她";
			break;
	}
	
	draw_text(400,75,title);
	
	if (choice_overlay > 0)
	{
		draw_set_alpha(choice_alpha * 0.5);
		draw_rectangle(200,75 + choice_overlay * 100, 600, 75 + choice_overlay * 100 + 52, 0);
		draw_set_alpha(choice_alpha);
	}
	
	for (var i = 0; i < choice_count; i ++)
	{
		draw_text(400,75 + (i + 1) * 100,choice[i]);
	}
	
	
	draw_set_alpha(1)
}


draw_set_alpha(1)
draw_set_halign(fa_left)
draw_set_font(fntArial12)
draw_set_color(c_white)