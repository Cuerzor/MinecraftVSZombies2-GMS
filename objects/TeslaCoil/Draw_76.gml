/// @description Insert description here
// You can write your code in this editor

if shock_y<y and !unable{
	if shocking {
		draw_set_color(c_blue)
		draw_lightning(x,y-64,shock_x,shock_y,lightning_seed,10)
		draw_set_color(c_aqua)
		draw_lightning(x,y-64,shock_x,shock_y,lightning_seed*2,10)
		draw_set_color(c_white)
		draw_lightning(x,y-64,shock_x,shock_y,lightning_seed*3,10)
	}
}

event_inherited()




if shock_y>=y and !unable{
	if shocking {
		draw_set_color(c_blue)
		draw_lightning(x,y-64,shock_x,shock_y,lightning_seed,10)
		draw_set_color(c_aqua)
		draw_lightning(x,y-64,shock_x,shock_y,lightning_seed*2,10)
		draw_set_color(c_white)
		draw_lightning(x,y-64,shock_x,shock_y,lightning_seed*3,10)
	}
}
