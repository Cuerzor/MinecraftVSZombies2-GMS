if global.KourindouPlot != 2
{
	if  get_next_level(3)>0 and  get_next_level(12)<12 and global.GensokyoFound{
	    if !global.KourindouFound{
	        music_play(mscGensokyo)
	        global.KourindouFound = 1
	        save_write_user(userPath, UserSave.KourindouEntered,1)
	    }else music_play(mscTrapofAppointment)
	}else{
	    music_play(mscMainMenu)
	}
}
button_create(300,544,Button3,id,0,4,"返回",global.Back,0)