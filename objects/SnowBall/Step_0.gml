event_inherited()

if pausing exit;

move_timer = timer_go(move_timer)
if move_timer == 0{
    instance_destroy()
}

