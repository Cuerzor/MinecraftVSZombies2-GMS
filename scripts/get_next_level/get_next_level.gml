var chapter = argument0,
	next_level = 0;
if (chapter < 0 or chapter > 12)
{
	show_error("get_next_level("+string(chapter)+"):\n章节参数不在范围内。", 1)
}

if (chapter == 0)
{
	next_level = global.ClearedLevels>0
}
else
{
	if (global.ClearedLevels-1 >= chapter * 11)
	{
		next_level = 12;
	}
	else if (global.ClearedLevels-1 < (chapter-1) * 11)
	{
		next_level = 0;
	}
	else
	{
		next_level = max(0, (global.ClearedLevels-1 - (chapter-1) * 11) mod 11 + 1)
	}
}
return next_level;