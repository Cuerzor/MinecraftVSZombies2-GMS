event_inherited();
if pausing exit;

drill_out_timer = timer_go(drill_out_timer);
if (alarm_triggered(drill_out_timer))
{
	with Object
    if row=other.row and party!=other.party and place_meeting(x,y,other.id){
        behurt(180,1,0,1)
    }
    
	start=1
	if !sounded audio_play_sound(sndGiantNeedle,10,0)
	with GiantNeedle sounded=1
}

sounded=0
row=get_row(z)
position_set(0,0)
depth = -z-6

if start{
if dxsc<1 dxsc+=1/5
if dysc<1 dysc+=1/5
shadow_xscale=image_xscale*dxsc
shadow_yscale=image_yscale*dxsc
if image_xscale>=1 and image_yscale>=1{
    image_alpha-=1/10
    if image_alpha=0 instance_destroy()
}shadow_alpha=image_alpha
}

