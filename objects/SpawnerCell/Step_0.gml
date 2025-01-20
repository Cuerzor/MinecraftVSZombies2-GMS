/// @description Insert description here
// You can write your code in this editor
depth = -z-1;
pausable = 1
if LevelMain.choosing pausable = 0;
    
if LevelMain.pausing or LevelMain.death and pausable exit;

falling_time ++;
x = lerp(level_right_border + 16, target_x, linear(falling_time / 15));
height = lerp(600, 0, ease_in(falling_time / 15));

if (falling_time >= 15)
{
	audio_play_sound(sndOdd,10,0);
	with (Room)
	{
		if (other.x > x and other.x< x + 80 and row == other.row)
		{
			with (instance_create_depth(x+40, y+40, other.depth, Spawner))
			{
				position_init(other.z,0)
			};
		}
	}
	
	instance_destroy();
	repeat(10)
	{
		with (instance_create_depth(target_x, target_z,-709,DarkSmoke))
		{
			pausable = 0
			radius = random_range(5,10)
			angle = random(360)
			image_blend = c_dkgray
			type = 1;
		}
	}
}

position_set(0,-16)
row = get_row(z)