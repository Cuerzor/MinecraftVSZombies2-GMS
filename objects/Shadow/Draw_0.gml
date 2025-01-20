global.shadowSurface = sur_create(global.shadowSurface,1400,600);

if (surface_exists(global.shadowSurface))
{
	draw_surface(global.shadowSurface,0,0);
}

draw_set_color(c_white)
with (EmperorZombie)
{
	if (mode != 0)
	{
		var polygon_vertex_x_array,
			polygon_vertex_y_array,
			center_x = x,center_y = ground,
			sides = 5,
			angle;
		draw_primitive_begin(pr_linestrip)
		for (var vertex = 0; vertex <= sides; vertex ++)
		{
			angle = 360 / sides * vertex;
			polygon_vertex_x_array[vertex] = center_x + rotary_x(lengthdir_x(24, angle), lengthdir_y(24, angle), polygon_angle, 1, 1);
			polygon_vertex_y_array[vertex] = center_y + rotary_y(lengthdir_x(24, angle), lengthdir_y(24, angle), polygon_angle, 1, 1) / 2;
			draw_vertex(polygon_vertex_x_array[vertex], polygon_vertex_y_array[vertex])
		}
		draw_primitive_end()
		
		for (var i = 0 ; i < linked_number;i ++)
		{
			var zombie = linked_zombies[i];
			if (instance_exists(zombie))
			{
				if (!zombie.dead)
				{
					center_x = zombie.x;
					center_y = zombie.ground;
					sides = 5;
					draw_set_color(c_white);
					draw_primitive_begin(pr_linestrip)
					for (var vertex = 0; vertex <= sides; vertex ++)
					{
						angle = 360 / sides * vertex;
						polygon_vertex_x_array[vertex] = center_x + rotary_x(lengthdir_x(24, angle), lengthdir_y(24, angle), polygon_angle, 1, 1);
						polygon_vertex_y_array[vertex] = center_y + rotary_y(lengthdir_x(24, angle), lengthdir_y(24, angle), polygon_angle, 1, 1) / 2;
						draw_vertex(polygon_vertex_x_array[vertex], polygon_vertex_y_array[vertex])
					}
					draw_primitive_end()
					
					draw_set_color($FFFFE0)
					draw_line_width(zombie.x, zombie.ground, x, ground,3)
					draw_set_color($ffc8c8)
					
					var dis = point_distance(center_x, center_y, x, ground);
					for (var xx = laser_x; xx > max(0, laser_x - 0.2); xx -= 1 / dis)
					{
						if (xx > 1)
						{
							xx -= 1 / dis;
							continue;
						}
						var yy = sin(xx * pi * 3) * 10 + 2,
							dir = point_direction(center_x, center_y, x, ground);
							
						var line_x, line_y;
						line_x = center_x + rotary_x(xx * dis, yy, dir, 1, 1);
						line_y = center_y + rotary_y(xx * dis, yy, dir, 1, 1);
						draw_point(line_x,line_y);
						
						line_x = center_x + rotary_x(xx * dis, -yy, dir, 1, 1);
						line_y = center_y + rotary_y(xx * dis, -yy, dir, 1, 1);
						draw_point(line_x,line_y);
					}
				}
			}
		}
	}
}
draw_set_color(c_white)