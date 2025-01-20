event_inherited()
if pausing exit;

destroy_timer = timer_go(destroy_timer);
if (alarm_triggered(destroy_timer))
{
	instance_destroy();
}

if moving=0{
    moving=1
    destroy_timer = 150;
    show_text_box(8,1,150)
    audio_play_sound(sndPrize,10,0)
    depth = -821
    var ps;
    ps=part_system_create()
    part_system_depth(ps,depth-0.01)
    part_particles_create(ps,x,y,global.partStar,30)
    ps_destroy(ps)
    if type=0{
        global.MinigameFound=1
        save_write_user(userPath, UserSave.MinigameFound,1)
    }
}

