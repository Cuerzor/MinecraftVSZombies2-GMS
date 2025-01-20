
gpu_set_tex_filter(0)

draw_self()
draw_set_halign(fa_center)
if type=0 {
	draw_set_color(c_black)
    draw_set_font(fntYahei16)
    draw_text(round(x+sprite_width/2),y+10,strMenu)
	draw_set_color(c_white)
}else
if type=1 {
	draw_set_color(c_black)
    draw_set_font(fntYahei16)
    draw_text_transformed(round(x+sprite_width/2),y+10,strOptions,image_xscale,image_yscale,image_angle)
	draw_set_color(c_white)
}else
if type=2 {
    if choosing!=0 draw_rectangle_color(x+10,y+32+(choosing-1)*22.375,x+309,y+32+choosing*22.375,c_lime,c_lime,c_lime,c_lime,0)
    draw_set_font(fntYahei12)
	draw_set_color(c_black)
    draw_text(round(x+sprite_width/2),y+5,strWhatsYourName)
	
    draw_rectangle(x+8,y+30,x+311,y+211,1)
    draw_rectangle(x+9,y+31,x+310,y+210,1)
	draw_set_color(c_white)
    var j=0
	
    for(var i=1;i<=global.MaxNumber;i+=1){
        if file_exists("user_"+string(i)+".dat"){
            j+=1
            player[j]=i
            var txt = save_read_user("user_"+string(i)+".dat", UserSave.Name,"");
            if j=white 
				color=c_red 
			else 
				color=c_black
            draw_set_font(fntArial12)
			draw_set_color(color)
            draw_text(round(x+sprite_width/2),round(y+31+7.89+(j-1)*21.39),txt)
			draw_set_color(c_white)
		}
        if i=global.MaxNumber and j<8{
            if j=white-1 color=c_red else color=c_black
            draw_set_font(fntArial12)
			draw_set_color(color)
            draw_text(round(x+sprite_width/2),round(y+31+7.89+j*21.39),strAddNewPlayer)
			draw_set_color(c_white)
        }
    }
	
    
} 
draw_set_font(fntArial12)
draw_set_halign(fa_left)
gpu_set_tex_filter(global.Texfilter)
