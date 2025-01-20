if global.PaperType=-1{
draw_sprite(sprPaperDonate,0,160,30)
}

if global.PaperType=0{
if !page draw_sprite(sprPaper1,0,160,30)
if page {
    draw_sprite(sprPaper0,0,160,30)
	draw_set_color(c_black)
    draw_text(196,62,strTrueHelp)
	draw_set_color(c_white)
}
}
if global.PaperType=1{
draw_sprite(sprPaper2,0,160,30)
}
if global.PaperType=2{
draw_sprite(sprPaper3,0,160,30)
}
if global.PaperType=3{
draw_sprite(sprPaper4,0,160,30)
}
if global.PaperType=4{
draw_sprite(sprPaper5,0,0,0)
}
if global.PaperType=14{
draw_sprite(sprPaper15,0,160,30)
}
draw_set_color(c_black)
draw_set_alpha(opa)
draw_rectangle(0,0,800,600,0)
draw_set_alpha(1)
opa-=1/60
draw_set_color(c_white)


