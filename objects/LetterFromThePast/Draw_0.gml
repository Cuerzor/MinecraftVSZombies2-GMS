if !quit {
    alpha+=0.03
    alpha=min(alpha,1)
}else{
    alpha-=0.03
    if alpha<=0 room_goto(roomLogo)
}

draw_set_font(fntArial12)
var txt;
txt=
"    ……您在"+string(timeDistance)+"年后今天还在玩这个游戏吗？"+"\n"+
"    我是这个游戏的作者……来自过去。"+"\n"+
"    本来以为这个游戏的寿命撑不了多久的，没想到……居然还有人记得这款游戏……我很欣慰。"+"\n"+
"	 那个时候，我已经毕业而步入社会了吧。那里有我梦想的岗位，那是个富强的社会……如果真"+"\n"+
"是这样的话，我真的感到前途充满了光明。"+"\n"+
"    然而我现在只是一名高中生而已……一个微不足道的游戏制作者。多年之后我们会相遇吧……"+"\n"+
"	 大概。"+"\n"+
"    我也要回去了，回到那个属于我的时代……然后，开始慢慢的制作……你眼前展现这的这一切。"+"\n"+
"    ……抱歉耽误您的时间了，如果您看完了这段话，就请按下Esc吧。"+"\n"+
"    有缘再会。"+"\n"+"\n"+
"2016.7.10"

draw_set_alpha(alpha)
draw_set_color(c_white)
draw_text(48,192,txt)
draw_set_alpha(1)

