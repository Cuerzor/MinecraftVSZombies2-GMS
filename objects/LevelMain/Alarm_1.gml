/// @description 创建对话人物

var lvl = global.level;

var order;
order = 1
if lvl == 0 and branch == 1 order = 7
if lvl == 1.02 and branch == 1 order = 5
if lvl == 1.07{
	if branch == 1 order = 4
	if branch == 2 order = 5
}

character_start(code_to_chapter(lvl),code_to_level(lvl),order)

