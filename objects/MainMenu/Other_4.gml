music_play(mscMainMenu)

if global.AlmanacFound=1 and !instance_exists(Almanac) instance_create_depth(0,312,-100,Almanac)
if global.StoreFound=1 and !instance_exists(Shop) instance_create_depth(611,337,-100,Shop)
if global.MinigameFound and !instance_exists(Minigame) instance_create_depth(0,169,-90,Minigame)
if get_next_level(3)>6 and !instance_exists(MusicRoomEntrance) instance_create_depth(565,143,-90,MusicRoomEntrance)