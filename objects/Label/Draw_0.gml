if instance_exists(FirstDialog) or instance_exists(SecondDialog) exit;

if showLabel{

var name,tips,text,extra,txtLength,txtHeight,tipable;
name=""
tips=""
text=""
extra=""
var dx,dy,dx1,dy1,dx2,dy2;

if showType=1{
    
    name=card_get_name(type)
	if (command = 1)
		name = card_get_name(WeaponType.CommandBlock) + " " + name;
    tipable=0
    with LevelMain if choosing=1{
        tipable=1
    }
    if !otherTips and tipable tips=card_get_tips(type)
    text=card_get_tooltips(type)
    extra=card_get_extra(type)
    
    if !tipable {
        with Card 
		{
			if type == other.type and command == other.command{
				if Sable == 0{
					tips = strUnableToUse
				}else if tmable == 0{
					tips = strReloading
				}else if meable == 0{
					tips = strNotEnoughEnergy
				}
			}
		}
    }
    
    dx=obj_x+24
    dy=obj_y+72
    
    

}if showType=2{
    name=enemy_get_name(type)
    if type>4 and global.RecordedZombies < type {
		name = "？？？"
	}
	
    dx=obj_x
    dy=obj_y
}
if (showType == 3)
{
	name=rumour_card_get_name(type, rumour_card_state);
    text=rumour_card_get_tooltip(type, rumour_card_state);
    
    dx=obj_x+24
    dy=obj_y+72
}

    if instance_exists(Blindness){
        name="？？？"
        text="？？？？？"
    }
	draw_set_font(fntArial9)
    txtLength=max(string_width(name),string_width(tips),string_width(text),string_width(extra))
    txtHeight=3
    if name!="" txtHeight+=13
    if tips!="" txtHeight+=13
    if text!="" txtHeight+=13
    if extra!="" txtHeight+=13
    
    var allow;
    allow=1
	if (instance_exists(LevelMain))
	{
	    if instance_exists(CardChooser) {
	        if CardChooser.moving 
				allow=0
	    }else 
			if LevelMain.choosing=1 
				allow=0
	}

    if allow{
    
    dx1=round(dx-txtLength/2-5)
    dy2=round(dy+txtHeight)
    
    dx1=max(camera_get_view_x(view_camera[0]),dx1)
    dx1=min(camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])-(txtLength+6),dx1)
    
    if dy2>camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0]) dy2=obj_y
    
    dy1=dy2-txtHeight
    
    dx2=dx1+txtLength+8
    
    
    
    
    var color;
    color=make_color_rgb(255,255,200)
    draw_set_color(color)
    draw_rectangle(dx1,dy1,dx2,dy2,0)
    draw_set_color(c_black)
    draw_rectangle(dx1,dy1,dx2,dy2,1)
    draw_set_color(c_white)
    
    var cy;
    cy=dy1+2
    var i;
	draw_set_halign(fa_center)
    for (i=0;i<=3;i+=1){
        if i=0 if name!="" {
			draw_set_font(fntArial9)
			draw_set_color(c_black)
            draw_text_bold(dx1+5+txtLength/2-1,cy,name)
            cy+=13
        }
        if i=1 if tips!="" {
			draw_set_font(fntArial9)
			draw_set_color(c_red)
            draw_text(dx1+5+txtLength/2,cy,tips)
            cy+=13
        }
        if i=2 if text!="" {
			draw_set_font(fntArial9)
			draw_set_color(c_black)	
            draw_text(dx1+5+txtLength/2,cy,text)
            cy+=13
        }
        if i=3 if extra!="" {
			draw_set_font(fntArial9)
			draw_set_color(c_black)	
            draw_text(dx1+5+txtLength/2,cy,extra)
            cy+=13
        }
    }
    }
}
draw_set_halign(fa_left)
draw_set_color(c_white)
draw_set_font(fntArial12)