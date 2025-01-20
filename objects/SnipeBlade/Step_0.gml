event_inherited();
if pausing exit;

image_alpha -= 1/30
if image_alpha<= 0 instance_destroy()
mask_index=sprEmpty
