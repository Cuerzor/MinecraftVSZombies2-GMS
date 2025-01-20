event_inherited()

var i;

if LevelMain.death == 1 or dead {
    if window_get_width() != ResolutionWidth
		window_set_size((ResolutionWidth + window_get_width())/2,ResolutionHeight)
    spike_expand = spike_expand/2
}
if dead{
    with Enemy{
		HP = 0
		deathReason = 1
	}
    EnemyController.wave = 42
    if sprite_index != sprNightmareDeath {
        if !cleared{
			color_screen_set_color(0, c_black);
			color_screen_set_alpha(0, 0);
			color_screen_set_alpha_speed(0, 1/150);
			color_screen_set_time(0, false, 210);
            hide_gui()
            global.Plot = 2.11
        }else{
			item_create(x,z,max(1,height),ClearItem)
        }
        music_stop(music)
        audio_play_sound(sndNightmareDeath,10,0)
        
    }
    with StarShard instance_destroy()
    sprite_index = sprNightmareDeath
    image_alpha-=1/150
    shadow_alpha-=1/150
    
    
    if !cleared LevelMain.clear = 1
    
    
    if image_alpha <= 0 {
        instance_destroy()
        if !cleared 
            EnemyController.wave = 43
        else {
            EnemyController.open = 0
            EnemyController.next_timer = 30
        }
    }
    if get_next_level(2)<12 {
        global.ClearedLevels = 23;
        save_write_user(userPath, UserSave.ClearedLevels,global.ClearedLevels)
    }
    part_type_color1(global.partDot,c_black)
    part_type_speed(global.partDot,-15,15,0,0)
    part_type_direction(global.partDot,0,360,0,0)
    part_type_life(global.partDot,30,60)
    part_particles_create(global.ps_above,x,y-sprite_height/2,global.partDot,30*ParticleModifier)
    part_type_color1(global.partDot,c_white)
    part_type_speed(global.partDot,0,0,0,0)
    part_type_direction(global.partDot,0,0,0,0)
    part_type_life(global.partDot,30,30)
}

if LevelMain.death or dead exit;

if HP<=maxHP/2+maxHP/2*(LevelMain.difficulty==game_difficulty.Hard) and debuted {

if !instance_exists(NightmareSpike) instance_create_depth(0,0,-841,NightmareSpike)

spike_expand +=3
window_width-=window_contract_speed
spike_expand  = min (120, spike_expand )
while (abs(round(window_width))>=1){
    var s,ww;
    ww=window_get_width()
    s=sign(window_width)
    window_width-=1*s
    ww+=1*s
    ww=max(min(ResolutionWidth,ww),120)
    window_set_size(ww,ResolutionHeight)
    if ww <= 120 LevelMain.death = 2
    
}

if  window_get_width()>120 and window_get_width()<ResolutionWidth{
window_x+=window_contract_speed/2
while (abs(round(window_x))>=1){
    var s,wx;
    wx=window_get_x()
    s=sign(window_x)
    window_x-=1*s
    wx+=1*s
    wx=max(0,wx)
    wx=min(wx+window_get_width(),wx)
    window_set_position(wx,window_get_y())
}
}

}

if (LevelMain.difficulty!=game_difficulty.Hard){
for (i = 0;i < 4;i+=1){
    if HP <= maxHP-(i+1)*maxHP/8 and error_shown[i] = 0{
        if debug_mode == 0 show_error(strNightmareError[i]+"\nAbort=中止 Ignore=忽略\n",0)
        error_shown[i] = 1
    }
}
}else{
	if debug_mode == 0 {
		if error_shown[4] == 0{
			show_error(strNightmareError[4]+"\nAbort=中止 Ignore=忽略\n",0)
			error_shown[4] = 1
		}
		if error_shown[5] == 0{
			show_error(strNightmareError[5]+"\nAbort=中止 Ignore=忽略\n",0)
			error_shown[5] = 1
		}
	}
}


if pulling_mouse and (LevelMain.difficulty != game_difficulty.Easy) {
    //window_mouse_set((x+(mouse_x-x)*0.95-view_xview[0])*window_get_width()/ResolutionWidth,
    //                    ((y-sprite_height/2)+(mouse_y-(y-sprite_height/2))*0.95-view_yview[0])*window_get_height()/ResolutionHeight)
    //window_mouse_set(/*window_mouse_get_x()*/mouse_x-camera_get_view_x(view_camera[0])+sign(x-mouse_x)*point_distance(x,y-sprite_height/2,mouse_x,mouse_y)*0.02,
    //                    window_mouse_get_y()+sign(y-sprite_height/2-mouse_y)*point_distance(x,y-sprite_height/2,mouse_x,mouse_y)*0.02)
	window_mouse_set(window_mouse_get_x()+(x-mouse_x)*0.02,
                        window_mouse_get_y()+(y-sprite_height/2-mouse_y)*0.02)
}



//if pausing exit;

if debuted {
    invisible = 0
    pulling_mouse = 1
    height = (80+height)/2
}else {
    portal_timer = 300
    card_refresh_timer = 200
}

if invisible {
    mask_index = sprEmpty
    row = -1
    image_alpha-=1/30
    image_alpha= max(0,image_alpha)
}else {
    mask_index= sprite_index
    image_alpha+=1/30
    image_alpha= min(1,image_alpha)
}
spectral = invisible

move_timer = timer_go(move_timer)
if !LevelMain.death and !LevelMain.pausing portal_timer = timer_go(portal_timer)
card_refresh_timer = timer_go(card_refresh_timer)

if move_timer = 0{
    move_timer=150
    do{
        target_x = irandom(8)*80+level_left_border + level_border_width + 40
        target_z = irandom(5)*80+120
    }until(target_x!=x and target_z!=z)
    moving = 1
}
if portal_timer = 0{
    portal_timer = 300
    var portal_x,portal_y,allow;
    for (i = 2;i>= 0;i-=1){
        portal_x[i] = 0
        portal_y[i] = 0
    }
    for (i = 0;i<= 2;i+=1){
        do {
            portal_x[i] = (irandom(4)+4)*80+level_left_border + level_border_width + 40
            portal_y[i] = irandom(5)*80+94
            switch i{
                case 0:allow = portal_x[0] != portal_x[1] and portal_x[0] != portal_x[2]
                break;
                case 1:allow = portal_x[1] != portal_x[2] and portal_x[0] != portal_x[1]
                break;
                case 2:allow = portal_x[2] != portal_x[1] and portal_x[2] != portal_x[0]
                break;
            }
        } until(allow)
        instance_create_depth(portal_x[i],portal_y[i],0,NightmarePortal)
    }
}
if card_refresh_timer = 0{
    card_refresh_timer=200
    with Card{
        refreshing = 1
    }
}


var i;
for (i = 6;i>=1;i-=1){
    tentacle_a[i]+=random(0.5)+0.5
    tentacle_a[i] = tentacle_a[i] mod (4*pi)
    tentacle_angle[i]=sin(tentacle_a[i]/4)*15-7.5
    tentacle_index[i]+=0.5
}


if moving = 1{
    moving_time+=1
    x = lerp(previous_x,target_x, ease_in_and_out(moving_time / 30))
    z = lerp(previous_z,target_z, ease_in_and_out(moving_time / 30))
    if moving_time >= 30 moving = 0
}else {
    moving_time=0
    previous_x= x
    previous_z = z
}
shadow_x = x
shadow_y = y-sprite_height/8
if shadow_alpha < 0.75 shadow_alpha += 0.05 

