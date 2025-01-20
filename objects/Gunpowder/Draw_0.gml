/// @description 变红
var red_alpha;

if (disappear_timer < 0)
{
	red_alpha = 0;
}
else
{
	red_alpha = sqr(sin( power(min(disappear_timer-150,0) *pi / 125, 3)))
}

shader_set_brighten_rgba(255,0,0,red_alpha);
draw_self();
shader_reset();