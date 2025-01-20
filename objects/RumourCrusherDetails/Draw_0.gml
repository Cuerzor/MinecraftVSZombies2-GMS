if (RumourCrusher.researching or RumourCrusher.showing_details)
{
	var research_background = sprBlindness,
		mouse_xpos = mouse_x,
		mouse_ypos = mouse_y;
	switch (details_type)
	{
		case RumourDetailsType.NewspaperOfTheif:
			research_background = sprNewspaperTheif;
			break;
		case RumourDetailsType.TrueChisel:
			research_background = sprRumourCrusherDetailsTrueChisel;
			break;
	}
	draw_sprite_ext(research_background,0,0,0,1,1,0,c_white,details_alpha);
}


if (RumourCrusher.researching){
	
	var aim_image = 0;
	if (RumourCrusher.running and !card_updating and aim_scale >= 1)
	{
		if (mouse_xpos > 800 - 64 and mouse_ypos > 600 - 64)
		{
			if (mouse_clicked)
			{
				transition = 0;
				clickable = false;
				audio_play_sound(sndTap, 10, 0);
			}
		}
		else
		{
			switch (details_type)
			{
				#region 小偷报纸
				case RumourDetailsType.NewspaperOfTheif:
					#region 照片
					if (mouse_xpos > 44 and mouse_xpos < 412 and mouse_ypos > 305 and mouse_ypos < 532)
					{
						aim_image = 1;
						if (RumourCrusher.game_stage == 0)
						{
							if (researched[0,0])
								aim_image = 2;
							if (mouse_clicked)
							{
								rumour_research(7);
								researched[0,0] = true;
							}
						}
						else
						{
							if (researched[0,2])
								aim_image = 2;
							if (mouse_clicked)
							{
								rumour_research(18);
								researched[0,2] = true;
							}
						}
					}
					else
					#endregion 
					
					#region 文字
					if (mouse_xpos > 24 and mouse_xpos < 760 and mouse_ypos > 0 and mouse_ypos < 560)
					{
						aim_image = 1;
						if (researched[0,1])
							aim_image = 2;
						if (mouse_clicked)
						{
							rumour_research(8);
							researched[0,1] = true;
						}
					}
					else
					#endregion 
					
					#region 没有什么在意的地方
					{
						if (mouse_clicked)
						{
							rumour_research(-1);
						}
					}
					break;
					#endregion 
				#endregion 小偷报纸
				
				#region 簪子
				case RumourDetailsType.TrueChisel:
				
					var handle_left_bottom_x = 185,
						handle_left_bottom_y = 504,
						handle_right_bottom_x = 202,
						handle_right_bottom_y = 520,
						handle_left_top_x = 510,
						handle_left_top_y = 143,
						handle_right_top_x = 527,
						handle_right_top_y = 158,
						
						bead_x1 = 455,
						bead_y1 = 170,
						bead_x2 = 425,
						bead_y2 = 129,
						bead_x3 = 511,
						bead_y3 = 117;
					
				
					#region 簪子的吊珠
					if (point_in_triangle(mouse_xpos, mouse_ypos, 
						bead_x1,
						bead_y1,
						bead_x2,
						bead_y2,
						bead_x3,
						bead_y3))
					{
						aim_image = 1;
						if (researched[1,0])
							aim_image = 2;
						if (mouse_clicked)
						{
							rumour_research(21);
							researched[1,0] = true;
						}
					}
					else
					#endregion 
					
					#region 簪子头
					if (point_distance(mouse_xpos,mouse_ypos, 548, 128) < 40)
					{
						aim_image = 1;
						if (researched[1,1])
							aim_image = 2;
						if (mouse_clicked)
						{
							rumour_research(19);
							researched[1,1] = true;
						}
					}
					else
					#endregion 
					
					#region 下端
					if (point_in_triangle(mouse_xpos, mouse_ypos, 
						handle_left_bottom_x,
						handle_left_bottom_y,
						handle_right_bottom_x,
						handle_right_bottom_y,
						handle_left_top_x,
						handle_left_top_y)
						or
						point_in_triangle(mouse_xpos, mouse_ypos, 
						handle_right_top_x,
						handle_right_top_y,
						handle_right_bottom_x,
						handle_right_bottom_y,
						handle_left_top_x,
						handle_left_top_y))
					{
						aim_image = 1;
						if (researched[1,2])
							aim_image = 2;
						if (mouse_clicked)
						{
							rumour_research(20);
							researched[1,2] = true;
						}
					}
					else
					#endregion 
					
					#region 没有什么在意的地方
					{
						if (mouse_clicked)
						{
							rumour_research(-1);
						}
					}
					break;
					#endregion 
				#endregion 小偷报纸
			}
		}
	}
	
	
	
	if (aim_clicked)
	{
		draw_sprite_ext(sprRumourCrusherResearchingAimConfirmed,(aim_frame div 3) mod 2,aim_x, aim_y, aim_scale, aim_scale,0,c_white,details_alpha)
	}
	else
		draw_sprite_ext(sprRumourCrusherResearchingAim,aim_image,mouse_xpos, mouse_ypos, aim_scale, aim_scale,0,c_white,details_alpha)
	

	draw_sprite_ext(sprRumourCrusherResearchingBackButton, 0, 800, 600,1,1,0,c_white,details_alpha)
}
else if (RumourCrusher.showing_details)
{
	if (!aim_clicked and aim_scale >= 1)
	{
		switch (RumourCrusher.present_type)
		{
			#region 从报纸中寻找簪子
			case RumourPresentType.FindOutChiselInNewspaper:
				#region 簪子
				if (point_distance(290,324,mouse_xpos,mouse_ypos) < 16)
				{
					if (mouse_clicked)
					{
						rumour_present_details(17);
					}
				}
				else
				#endregion 
					
				#region 错误选项
				{
					if (mouse_clicked)
					{
						rumour_present_details(10);
					}
				}
				break;
				#endregion 
			#endregion
		}
	}
	
	
	if (aim_clicked)
	{
		draw_sprite_ext(sprRumourCrusherResearchingAimConfirmed,(aim_frame div 3) mod 2,aim_x, aim_y, aim_scale, aim_scale,0,c_white,details_alpha)
	}
	else
		draw_sprite_ext(sprRumourCrusherResearchingAim,0,mouse_xpos, mouse_ypos, aim_scale, aim_scale,0,c_white,details_alpha)
}