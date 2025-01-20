if !(stop or image_index==2){
	switch page_type{
	    case 0:
	        CardChooser.page+=turnto
			if (CardChooser.moving or CardChooser.page + turnto < 0 or CardChooser.page + turnto > 2)
				image_index=2
	    break;
	    case 1:
	        WeaponBook.page+=turnto
			if (WeaponBook.page + turnto < 0 or WeaponBook.page + turnto > 2)
				image_index=2
	    break;
		case 5:
	        MusicRoom.page+=turnto
			if (MusicRoom.page + turnto < 0 or MusicRoom.page + turnto > MusicRoom.max_page)
				image_index=2
	    break;
	}
	audio_play_sound(sndClick,10,0)
}

