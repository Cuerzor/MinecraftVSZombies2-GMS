if showBubble=1 and abs(bubble_xscale)>=1 and bubble_yscale>=1 and click_to_continue{
	switch (position)
	{
		case 0:
			character_click_level()
			break;
		case 1:
			character_click_map()
			break;
		case 2:
			character_click_note()
			break;
		case 3:
			character_click_store()
			break;
		case 4:
			character_click_crusher()
			break;
		case 5:
			character_click_plot()
			break;
	}
}
