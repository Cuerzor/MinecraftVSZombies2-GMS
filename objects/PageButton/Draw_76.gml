/// @description

if turnto=-1 sprite_index=sprLastPageButton
if turnto=1 sprite_index=sprNextPageButton

switch page_type{
    case 0:
        if (CardChooser.speed>0 or CardChooser.page + turnto < 0 or CardChooser.page + turnto > 2)
			image_index=2
        if (turnto == -1)
		{
			x = CardChooser.x + 340;
		}
		if (turnto == 1)
		{
			x = CardChooser.x + 360;
		}
		y = CardChooser.y + 440;
	    break;
    case 1:
        if (WeaponBook.page + turnto < 0 or WeaponBook.page + turnto > 2)
			image_index=2
		break;
	case 5:
        if (MusicRoom.page + turnto < 0 or MusicRoom.page + turnto > MusicRoom.max_page)
			image_index=2
		break;
}
