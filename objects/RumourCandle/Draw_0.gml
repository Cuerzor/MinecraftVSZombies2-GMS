draw_self()
if open {
	if shake>2{
		draw_sprite(sprRumourCandleLit,(shake-2)/2,x,y)
	}else{
		draw_sprite(sprRumourCandleShake,shake,x,y)
	}
	
}else{
	draw_sprite(sprRumourCandle,0,x,y)
}