event_inherited()

if pausing exit;

collect_timer = timer_go(collect_timer);
if (alarm_triggered(collect_timer))
{
	move_towards_point(Wallet.x+15,Wallet.y+14, point_distance(x, y, Wallet.x + 16, Wallet.y + 16)/10);
	collected = true;
}

if (!collected) 
{
	x += lengthdir_x(collect_timer/2, dir);
	y += lengthdir_y(collect_timer/2, dir);
}

