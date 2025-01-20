draw_self()
draw_set_color(c_black)
draw_text(x+16,y+16,txt)
draw_text(x+25,y+66,input)
draw_set_font(fntArial12)
if show_end_line_timer<=15 and inputing {
	draw_line(x+25+string_width(string_copy(input,0,inputing_index-1)),
		y+66,x+25+string_width(string_copy(input,0,inputing_index-1)),y+82)
	//draw_text(x+25,y+66,string_insert("|",input,inputing_index))
}else{
	//draw_text(x+25,y+66,string_insert(" ",input,inputing_index))
}
draw_set_color(c_white)