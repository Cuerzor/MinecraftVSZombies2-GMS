
var i;
#region 万圣夜
if room=roomHalloweenMap{
	//gpu_set_texfilter(0)
	//draw_sprite(bgHalloweenMap,0,800,600)
	//gpu_set_texfilter(global.Texfilter)
    for (i=0;i<3;i+=1){
    for (var i2=1;i2<=3;i2+=1){
        switch(3*i+i2){
            case 1:spr=sprSmallDispenser
            break;
            case 2:spr=sprMoonlightSensor
            break;
            case 3:spr=sprGlowstone
            break;
            case 4:spr=sprImpiston
            break;
            case 5:spr=sprTNT
            break;
            case 6:spr=sprSoulForge
            break;
            case 7:spr=sprSilvenser
            break;
            case 8:spr=sprMagichest
            break;
        }
        if 3*i+i2<=get_level_cards(1) {
            draw_sprite(sprShadow,0,i2*64+1312-i*64,1056+i2*32+i*32+32)
            draw_sprite(spr,0,i2*64+1312-i*64,1056+i2*32+i*32)
            }
    }
    }
}
#endregion

#region 梦境世界
if room=roomDreamlandMap{
	if nightmare {
		layer_background_blend(layer_background_get_id(layer_get_id("BackgroundColour")),make_color_rgb(35,19,47))
		
	}
	layer_background_index(layer_background_get_id(layer_get_id("Land")),nightmare)
	draw_sprite(sprSleepingDispenser,nightmare,352,2144)
	draw_sprite_ext(sprDreamBubble,nightmare,470,2081,0.25,0.25,0,c_white,1)
	draw_sprite_ext(sprDreamBubble,nightmare,488,1993,0.5,0.5,0,c_white,1)
	draw_sprite_ext(sprDreamBubble,nightmare,514,1853,1,1,0,c_white,1)
	draw_sprite_ext(sprDreamBubble,nightmare,12,192,19,12,0,c_white,1)
	draw_sprite(bgDreamlandMap,nightmare,800,600)
    //Lilypad
	var got_card = get_level_cards(2);
    if got_card>=1 {
        draw_sprite(sprLilyPad,0,1930,1345)
    }if got_card>=3 {
        draw_sprite(sprGravityBlock,0,1103,1236)
    }if got_card>=4 {
        draw_sprite(sprShadow,0,2055,1327)
        draw_sprite_part(sprVortexHopper,0,0,0,64,40,2023,1287)
    }
    if nightmare == 0{
        if got_card>=2 {
            draw_sprite(sprShadow,0,1478,898)
            draw_sprite_ext(sprDrivenser,0,1478,866,-1,1,0,-1,1)
        }
        if got_card>=5 {
            draw_sprite(sprShadow,0,1398,1071)
            draw_sprite(sprPistenserLowerPillar,0,1398,1039)
            var i;
            for(i=0;i<=11;i+=1){
                draw_sprite(sprPistenserArm,0,1395,1040-i*16)
            }
            draw_sprite(sprPistenserLowerPillar,1,1398,1039)
            draw_sprite(sprPistenserUpperPillar,0,1398,870)
            draw_sprite(sprPistenserHead,0,1398,870)
        }if got_card>=6 {
            draw_sprite(sprShadow,0,1536,864)
            draw_sprite_ext(sprTotenser,0,1536,832,1,1,0,c_white,1)
        }
    }else{
        if got_card>=6 {
            draw_sprite(sprShadow,0,1472+96,1408-32)
            draw_sprite_ext(sprTotenser,0,1472+96,1408-64,1,1,0,c_white,1)
        }
        if got_card>=5 {
            draw_sprite(sprShadow,0,1472+48,1408)
            draw_sprite_ext(sprPistenser,0,1472+48,1408-32,1,1,0,c_white,1)
        }
        if got_card>=2 {
            draw_sprite(sprShadow,0,1472,1408+32)
            draw_sprite_ext(sprDrivenser,0,1472,1408,1,1,0,c_white,1)
        }
        
    }
    if got_card>=7 {
        draw_sprite(sprShadow,0,2048,1184+32)
        draw_sprite(sprDreamCrystal,0,2048,1184)
    }if got_card>=8 {
        draw_sprite(sprDreamSilk,0,448,2208)
    }
}
#endregion

#region 辉针城
if room=roomTeruharijouMap{
    //gpu_set_texfilter(0)
	//draw_sprite(bgTeruharijouMap,0,800,600)
	//gpu_set_texfilter(global.Texfilter)
	
	var got_card = get_level_cards(3);
    if got_card>=1 {
        draw_sprite(sprShadow,0,1536,896+32)
        draw_sprite(sprWoodenDropper,0,1536,896)
    }if got_card>=2 {
        draw_sprite(sprSpikeBlock,0,1600,928)
    }if got_card>=3 {
        draw_sprite(sprShadow,0,1504,704+32)
        draw_sprite(sprStoneDropper,0,1504,704)
    }if got_card>=8 {
        draw_sprite_ext(sprGiantBowl,0,1820,990,2,2,0,c_white,1)
		draw_sprite_ext(sprShadow,0,1820,990+64,2,2,0,c_white,1)
    }if got_card>=4 {
        draw_sprite(sprShadow,0,1760,1088+32)
        draw_sprite(sprThunderDrum,0,1760,1088)
    }if got_card>=5 {
        draw_sprite(sprShadow,0,1632,926)
        draw_sprite_ext(sprGoldenApple,0,1632,32,1,-1,0,c_white,1)
    }if got_card>=7 {
        draw_sprite(sprStoneFenceBack,0,1640,1216)
    }if got_card>=6 {
        draw_sprite(sprShadow,0,1640,1216+32)
        draw_sprite(sprTeslaCoil,0,1640,1216)
    }if got_card>=7 {
        draw_sprite(sprStoneFenceCover,0,1640,1216)
    }
	
}
#endregion

#region 梦殿大祀庙
if room=roomMausoleumMap{
    //gpu_set_texfilter(0)
	//draw_sprite(bgMausoleumMap,0,0,0)
	//gpu_set_texfilter(global.Texfilter)
	
	var got_card = get_level_cards(4);
	if got_card>=1 {
        draw_sprite(sprShadow,0,1516,848+32)
        draw_sprite(sprNoteBlock,0,1516,848)
    }
	if got_card>=2 {
        draw_sprite(sprShadow,0,1824,844+32)
        draw_sprite(sprGravitationBomb,0,1824,844)
    }
	if got_card>=3 {
        draw_sprite(sprShadow,0,1012,1100+32)
        draw_sprite(sprDoublenser,0,1012,1100)
    }
	if got_card>=4 {
        draw_sprite(sprShadow,0,1040,1236+32)
        draw_sprite(sprDevourer,0,1040,1236)
    }
	if got_card>=5 {
        draw_sprite(sprShadow,0,2018,1092+32)
        draw_sprite(sprNecrotombstone,0,2018,1092)
    }
	if got_card>=6 {
        draw_sprite(sprShadow,0,1514,1344+32)
        draw_sprite(sprLightningOrb,0,1514,1344)
    }
	if got_card>=7 {
        draw_sprite(sprShadow,0,1262,1340+32)
        draw_sprite(sprHellFire,0,1262,1340)
    }
	if got_card>=8 {
        draw_sprite(sprShadow,0,2048,944+32)
        draw_sprite(sprDesirePot,0,2048,944)
    }
}
#endregion


if moving=1{
    draw_sprite(sprCrosshair,0,camera_get_view_x(view_camera[0])+ox,camera_get_view_y(view_camera[0])+oy)
    draw_arrow(camera_get_view_x(view_camera[0])+ox,camera_get_view_y(view_camera[0])+oy,mouse_x,mouse_y,10)
}

if room == roomMainMap {
	var back_id;
	back_id = layer_background_get_id(layer_get_id("Background"));
    draw_set_alpha(layer_background_get_alpha(back_id))
	var vx = 20,vy = 15;
	
    draw_sprite_ext(sprMapSeirensen,0,592+vx,seirensen_y+vy,1,1,0,c_white,layer_background_get_alpha(back_id))
    draw_text_outline_ext(20+vx,580+vy,strLevelName[1],make_color_rgb(165,120,20),1,c_black)
    draw_text_outline_ext(20+72+vx,580+vy,strLevelName[2],make_color_rgb(165,120,20),1,c_black)
    draw_text_outline_ext(574,210,strKourindou,make_color_rgb(165,120,20),1,c_black)
    if global.KourindouFound 
        draw_text_outline_ext(405+vx,46+vy,strLevelName[3],make_color_rgb(165,120,20),1,c_black)
	if (global.TeruharijouLeft and get_next_level(3)>=12)
        draw_text_outline_ext(0+vx,442+vy,strMyourenji,make_color_rgb(165,120,20),1,c_black)
    draw_set_alpha(1)
}
draw_set_font(fntArial12)

