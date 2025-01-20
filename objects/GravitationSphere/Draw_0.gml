/// @description Insert description here
// You can write your code in this editor
draw_sprite_ext(sprGravitationVortex, 0, x, y,1, 1, image_angle, image_blend, image_alpha)
draw_sprite_ext(sprGravitationSphere, 0, x, y,image_xscale, image_yscale, image_angle, image_blend, image_alpha)
draw_set_color(c_blue)
draw_circle(x,y,circle_radius,1)
draw_set_color(c_white)

for(var i=0; i< 10; i++)
{
	draw_primitive_begin(pr_pointlist)
	for (var length = 0; length<=20; length ++)
	{
		var alpha = sin(light_line_alpha_a[i]) * (20-length)/20;
		draw_set_color(c_white)
		draw_set_alpha(alpha)
		draw_vertex(x + rotary_x(20+length,20+length,light_line_angle[i], 1, 1),y + rotary_y(20+length,20+length,light_line_angle[i], 1, 1))
	}
	draw_primitive_end()
	draw_set_alpha(1)
}

var ring_alpha;
for(var i=0; i< 3; i++)
{
	if (max(ring_xscale[i],ring_yscale[i]) <= 0.5)
	{
		ring_alpha = max(ring_xscale[i],ring_yscale[i]) * 4
	}
	if (max(ring_xscale[i],ring_yscale[i]) >= 0.5)
	{
		ring_alpha = (1-max(ring_xscale[i],ring_yscale[i])) * 4
	}
	ring_alpha = min(1,ring_alpha)

	draw_sprite_ext(sprGravitationRing, 0, x, y,ring_xscale[i], ring_yscale[i], image_angle, image_blend, ring_alpha)
}

if (type == 0)
{
	draw_set_color(c_blue)
	for (var i = 0; i < enemy_number; i++)
	{
		if (instance_exists(pulling_enemy[i])){
			draw_line_width(x,y,(pulling_enemy[i].bbox_right + pulling_enemy[i].bbox_left)/2, (pulling_enemy[i].bbox_bottom + pulling_enemy[i].bbox_top)/2, 5)
		}
	}

	for (var i = 0; i < bullet_number; i++)
	{
		if (instance_exists(pulling_bullet[i])){
			draw_line_width(x,y,(pulling_bullet[i].bbox_right + pulling_bullet[i].bbox_left)/2, (pulling_bullet[i].bbox_bottom + pulling_bullet[i].bbox_top)/2, 5)
		}
	}
	
	draw_set_color(c_white)
}