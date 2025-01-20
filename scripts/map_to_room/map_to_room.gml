/// @param map_room

switch (argument0)
{
	case MapRoom.Gensokyo:
		return roomMainMap;
	case MapRoom.Halloween:
		return roomHalloweenMap;
	case MapRoom.Dreamland:
		return roomDreamlandMap;
	case MapRoom.Teruharijou:
		return roomTeruharijouMap;
	case MapRoom.Mausoleum:
		return roomMausoleumMap;
	case MapRoom.Seireisen:
		return noone;//roomSeireisenMap;
	case MapRoom.Chireiden:
		return noone;//roomChireidenMap;
	case MapRoom.Mountain:
		return noone;//roomMountainMap;
	case MapRoom.Garden:
		return noone;//roomGardenMap;
	case MapRoom.Eientei:
		return noone;//roomEienteiMap;
	case MapRoom.Hakugyokurou:
		return noone;//roomHakugyokurouMap;
	case MapRoom.Library:
		return noone;//roomLibraryMap;
	case MapRoom.Shrine:
		return noone;//roomShrineMap;
}