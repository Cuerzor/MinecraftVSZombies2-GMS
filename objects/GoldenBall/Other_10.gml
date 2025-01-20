/// @description 碰撞

event_inherited();

attacked_row = other.row
var sp;
sp = sqrt(sqr(xspeed) + sqr(zspeed));
xspeed = sign(xspeed) * sp/2;
if row == 1
	zspeed = sp / 2 * sqrt(3);
else if row == LevelMain.row_count 
	zspeed = -sp / 2 * sqrt(3);
else 
	zspeed = choose(-1,1) * sp / 2 * sqrt(3);