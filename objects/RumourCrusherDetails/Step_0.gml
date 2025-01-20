/// @description

if (transition == 1)
{
	details_alpha += 1/10;
}
else if (transition == 0)
{
	details_alpha -= 1/10;
}
details_alpha = clamp(details_alpha,0,1);

if (clickable)
{
	if (!aim_clicked)
	{
		if (transition == 1)
		{
			aim_scale += 1/5;
		}
		else if (transition == 0)
		{
			aim_scale -= 1/5;
		}
		aim_scale = clamp(aim_scale,0,1);
	}
	else
	{
		aim_frame ++;
		aim_frame = min(30, aim_frame);
	
		if (aim_frame <= 3)
			aim_scale = lerp(0.8, 1, ease_out(aim_frame / 3));
		else if (aim_frame <= 6)
			aim_scale = lerp(1, 1.2, ease_in((aim_frame - 3) / 3));
		else if (aim_frame <= 9)
			aim_scale = lerp(1.2, 1, ease_in_and_out((aim_frame - 6) / 3));
		else if (aim_frame > 15 and aim_frame <= 20)
			aim_scale = lerp(1, 0, linear((aim_frame - 15) / 5));

	}
}
else
{
	aim_scale = 0;
}

if (details_alpha <= 0)
{
	RumourCrusher.researching = false;
	RumourCrusher.showing_details = false;
}