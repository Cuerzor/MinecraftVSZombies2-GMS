event_inherited()
yspeed+=0.1
image_alpha-=1/30
if image_alpha  <= 0 {
    deathReason = 2
    instance_destroy()
}


