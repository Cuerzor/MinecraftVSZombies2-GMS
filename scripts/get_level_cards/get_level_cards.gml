/// @param chapter
var chapter = argument0,
	cards = 0;
if (chapter < 1 or chapter > 12)
{
	show_error("get_level_cards("+string(chapter)+"):\n章节参数不在范围内。", 1)
}
if (global.Cards >= chapter * 8 + 4)
{
	cards = 8;
}
else
{
	cards = max(0, (global.Cards - 4 - (chapter-1) * 8) mod 8)
}
return cards;