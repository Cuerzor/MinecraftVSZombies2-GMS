sprite_index = noone
chess=noone;
chess_type=0
image_speed = 0

able = false;
unable_advice = ChessAdvice.Unknown;

mask_index=sprPlaceable
base = -4
fence = -4
type=0
mined = false;
show_self = false;

position_init(y+72,0)
rank = floor(x/80)
row=get_row(z)
depth=-z+1