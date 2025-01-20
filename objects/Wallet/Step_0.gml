if instance_exists (LevelMain) {
    if LevelMain.pausing=1{
        display_timer = 150;
    }
} else {
    if !global.Plot {
        display_timer = 150;
    }
}

display_timer = timer_go(display_timer);
image_alpha = clamp(display_timer / 15, 0, 1);

if global.MoneyFound = 0 image_alpha = 0

global.Money=min(999990, global.Money)

