event_inherited()
type= 1
handed=0
bgm = 0
music_playing = 0
looping = 0
highlight = 0
playing_music = 0
bar_length = 0
point_dragging = 0
page = 0;
max_page = 0;
for(var i=30;i<=global.MusicCount;i+=1){
	
	if (global.UnlockedMusic[i])
	{
		max_page = floor(i / 30);
	}
}
if (max_page > 0)
{
	with (instance_create_depth(190, 566, depth, PageButton))
	{
		turnto = -1;
		page_type = 5;
	}
	with (instance_create_depth(210, 566, depth, PageButton))
	{
		turnto = 1;
		page_type = 5;
	}
}