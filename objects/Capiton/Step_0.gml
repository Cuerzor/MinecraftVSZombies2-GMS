var cap;
if capiton="random" {
	do {
		cap=capiton_choose()
	}until cap!="random"
	window_set_caption(string(version)+string(cap))
}

if (debug_mode == 1){
	if keyboard_check_pressed(vk_f1){
        gpu_set_texfilter(!gpu_get_texfilter())
    }
    if keyboard_check_pressed(vk_f3){
		var save_name;
		save_name = real(get_string("输入要解密的存档的关卡",""))
		text_crypt(get_save_path(save_name),"别再做这种事情了")
		show_message("存档已加/解密\n"+get_save_path(save_name))
    }
	if keyboard_check_pressed(vk_f4){
		global.Plot= real(get_string("global.Plot = ",""))
    }
	if keyboard_check_pressed(vk_f5){
		game_set_speed(real(get_string("设置游戏速度（帧每秒）","")),gamespeed_fps)
    }
	
}


if loading_order <= 6{
	switch (loading_order){
		case 0:
			load_dialogs();
		break;
		case 1:
			load_almanac_strings();
		break;
		case 2:
			load_store_strings();
		break;
		case 3:
			load_advice();
		break;
		case 4:
			load_other_strings();
		break;
		case 5:
			load_music_strings();
		break;
		case 6:
			load_chess_strings();
		break;
	}
	loading_order+=1
}


var objs,i,obj,allow,cursor;
objs[0]=Card
objs[1]=Button
objs[2]=Adventure
objs[3]=LevelButton
objs[4]=Goods
objs[5]=Item
objs[6]=Energy
objs[7]=Gear
objs[8]=PickaxeSlot
objs[9]=Paper
objs[10]=BackButton
objs[11]=ZombieButton
objs[12]=OtherButton
objs[13]=CardChooser
objs[14]=Dreamkey
objs[15]=MenuDialog
objs[16]=InputDialog
objs[17]=PauseDialog
objs[18]=CharacterButton
objs[19]=RumourCandle
objs[20]=RumourCard
objs[21]=StarShardSlot

cursor=0

//Cards
obj=instance_position(mouse_x,mouse_y,objs[0])
if (obj){
	if obj.clickable cursor=-21
}
//RumourCards
obj=instance_position(mouse_x,mouse_y,objs[20])
if (obj){
	if obj.clickable == 1 cursor=-21
}
//PauseDialog
obj=instance_position(mouse_x,mouse_y,objs[17])
if (obj){
	with obj{
		if mouse_check_button(mb_left) cursor=cr_drag
    }
}
//Buttons
obj=instance_position(mouse_x,mouse_y,objs[1])
if (obj){
	if obj.clickable {
		cursor=-21
    }
}
//Adventure
obj=instance_position(mouse_x,mouse_y,objs[2])
if (obj){
	if obj.clickable {
		cursor=-21
		obj.image_index=1
    }
}
//LevelButtons
obj=instance_position(mouse_x,mouse_y,objs[3])
if (obj){
	if !obj.stop && obj.image_index!=2 
		cursor=-21
}
//谣言烛
obj=instance_position(mouse_x,mouse_y,objs[19])
if (obj){
	if !obj.stop && obj.open
		cursor=-21
}
//Goods
obj=instance_position(mouse_x,mouse_y,objs[4])
if (obj){
	if !obj.stop{
		with Character{
			goods=1
            order=obj.type
        }
		//If good is soldout
        if obj.SoldOut=0 cursor=-21
    }
}
//Items
obj=instance_position(mouse_x,mouse_y,objs[5])
if (obj){
	with LevelMain{
		if !pausing and obj.moving=0
            cursor=-21
    }
}
//Energy , Gear and PickaxeSlot
obj=instance_position(mouse_x,mouse_y,objs[6])
if (obj){
	with LevelMain{
		if !clear and !choosing and !pausing
            cursor=-21
    }
}
obj=instance_position(mouse_x,mouse_y,objs[7])
if (obj){
	with LevelMain{
		if !clear and !choosing and !pausing
            cursor=-21
    }
}
obj=instance_position(mouse_x,mouse_y,objs[8])
if (obj){
	with LevelMain{
		if !clear and !choosing and !pausing
            cursor=-21
    }
}
//Paper
obj=instance_position(mouse_x,mouse_y,objs[9])
if (obj){
	cursor=-21
}
//BackButton
obj=instance_position(mouse_x,mouse_y,objs[10])
if (obj){
	if !obj.stop {
        cursor=-21
		obj.image_index=1
    }
}
//ZombieButton
obj=instance_position(mouse_x,mouse_y,objs[11])
if (obj){
	cursor=-21
}
//OtherButton
obj=instance_position(mouse_x,mouse_y,objs[12])
if (obj){
	if (OtherBook.exploring == false)
	{
		cursor=-21
	}
}
obj=instance_position(mouse_x,mouse_y,objs[18])
if (obj){
	cursor=-21
}

/*CardChooser
obj=instance_position(mouse_x,mouse_y,objs[13])
if (obj){
	if obj.pointing cursor=-21
}*/
with CardChooser {
	if pointing cursor=-21
}

//Dreamkey
obj=instance_position(mouse_x,mouse_y,objs[14])
if (obj){
	if !obj.stop cursor=-21
}

//MenuDialog
obj=instance_position(mouse_x,mouse_y,objs[15])
if (obj){
	with obj{
		
		if type=2 and !stop{
			if mouse_x>x+9 && mouse_x<x+310 && mouse_y>y+31 && mouse_y<min(y+31+(global.TotalPlayers+1)*22.375,y+210) cursor=-21
        }
		if dragging cursor = cr_drag
    }
}
if room == roomMusicRoom{
    if MusicRoom.handed cursor = -21
}

//StarShardSlot
obj=instance_position(mouse_x,mouse_y,objs[21])
if (obj){
	with obj{
		if LevelMain.shard_count>0 and Picking.type == -1
			cursor = -21
    }
}

//Special
//InputDialog
obj=instance_position(mouse_x,mouse_y,objs[16])
if (obj){
	with obj{
		if mouse_x>x+24 and mouse_x < x+232 and mouse_y > y+65 and mouse_y < y+83 cursor=cr_beam
    }
}


with WeaponBook if pointing == 1 cursor = -21
//Handing Something
with Picking if type!=-1 and !LevelMain.pausing and room!=roomDancingRoom cursor=-1

//幻想乡大地图
if room == roomMainMap{
    if !Map.stop{
	var mouse_on_halloween = point_in_ellipse(mouse_x,mouse_y,camera_get_view_x(view_camera[0])+43,camera_get_view_y(view_camera[0])+565,32,32),
		mouse_on_dreamland = point_in_ellipse(mouse_x,mouse_y,camera_get_view_x(view_camera[0])+123,camera_get_view_y(view_camera[0])+565,32,32),
		mouse_on_kourindou = point_in_ellipse(mouse_x,mouse_y,camera_get_view_x(view_camera[0])+580,camera_get_view_y(view_camera[0])+175,32,32),
		mouse_on_teruharijou = point_in_ellipse(mouse_x,mouse_y,camera_get_view_x(view_camera[0])+430,camera_get_view_y(view_camera[0])+30,32,32) and global.KourindouFound,
		mouse_on_myourenji = point_in_ellipse(mouse_x,mouse_y,camera_get_view_x(view_camera[0])+32,camera_get_view_y(view_camera[0])+400,32,32) and (get_next_level(3)>=12 and global.TeruharijouLeft);
	if mouse_on_halloween or mouse_on_dreamland or mouse_on_kourindou or mouse_on_teruharijou
	or mouse_on_myourenji
	{
        cursor = -21
        if mouse_check_button_pressed(mb_left)
		{
            if mouse_on_halloween 
                room_goto(roomHalloweenMap)
            else if mouse_on_dreamland 
                room_goto(roomDreamlandMap)
            else if mouse_on_kourindou{
                room_goto(roomStore)
                global.Back=room
            }
			//辉针城
			else if mouse_on_teruharijou{
                if !global.TeruharijouVisited{
                    audio_play_sound(sndSwoosh,10,0)
                    Map.entering = 1
                    global.TeruharijouVisited = 1
                    save_write_user(userPath, UserSave.TeruharijouVisited,1)
                }else{
                    room_goto(roomTeruharijouMap)
                }
            }
			//命莲寺
			else if mouse_on_myourenji
			{
	            if !global.MausoleumVisited{
	                goto_plot_room(2)
	            }
				else 
				{
                    room_goto(roomMausoleumMap)
                }
				
            }
        }
    } 
	} 
}

    
window_set_cursor(cursor)

var zom,map,i,dpt,a,maxD,maxZ;
zom=-4
dpt=100000
with Enemy{
    if mode=0{
        if instance_position(mouse_x,mouse_y,id){
            if depth<dpt{
                zom=id
                dpt=depth
            }else if depth==dpt{
                if id>zom{
                    zom=id
                }
            }
        }
    }
}

with zom{
	if type <65{
		show_label(2,type,x,y);
	}
}

if !instance_exists(Map){
    view_xscale = 1;
    view_yscale = 1;
}

var window_mode;
window_mode = 0
if instance_exists(Nightmare){
    if Nightmare.HP<= Nightmare.maxHP/2+Nightmare.maxHP/2*(LevelMain.difficulty==game_difficulty.Hard){
		window_mode = 1
	}
}

if window_mode == 0{
	
	//if display_aa != global.AntiAliasingLevel display_reset(global.AntiAliasingLevel , 0);
	if window_get_fullscreen() != global.Fullscreen{
		window_set_fullscreen(global.Fullscreen)
	}
	
	
		display_set_gui_size(ResolutionWidth,ResolutionHeight)
		if window_get_width() != ResolutionWidth or window_get_height()!=ResolutionHeight 
			window_set_size(ResolutionWidth,ResolutionHeight)
    
		if surface_get_width(application_surface) != ResolutionWidth or  surface_get_height(application_surface) != ResolutionHeight 
			surface_resize(application_surface, ResolutionWidth, ResolutionHeight )
	
}else if window_mode == 1{
	if window_get_fullscreen()==1 {
		window_set_fullscreen(0)
	}
	display_set_gui_size(-1,-1)
	view_xscale = min(1,window_get_width()/ResolutionWidth)
	view_wport[0]=window_get_width()
	if surface_get_width(application_surface) != display_get_gui_width() or  surface_get_height(application_surface) != display_get_gui_height()
		surface_resize(application_surface, display_get_gui_width(), display_get_gui_height())
}


if window_get_width() > ResolutionWidth 
	window_set_size(ResolutionWidth,window_get_height())
if window_get_height()>ResolutionHeight 
	window_set_size(window_get_width(),ResolutionHeight)



camera_set_view_size(view_camera[0], ResolutionWidth*view_xscale, ResolutionHeight*view_yscale)
