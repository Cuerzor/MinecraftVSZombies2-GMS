var chapter = argument0,
	zombies = 0;
if (chapter < 1 or chapter > 12)
{
	show_error("get_zombies_met("+string(chapter)+"):\n章节参数不在范围内。", 1)
}
if (global.ZombiesMet >= chapter * 5 + 4)
{
	zombies = 5;
}
else
{
	zombies = max(0, (global.ZombiesMet - 4 - (chapter-1) * 5) mod 5)
}
return zombies;