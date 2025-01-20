/// @description
event_inherited();

if (pausing) exit;

frozen_timer=alarm_go(frozen_timer);
frozen = (frozen_timer > 0);
slowness_timer = alarm_go(slowness_timer);
slowness = (slowness_timer > 0);