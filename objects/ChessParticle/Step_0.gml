/// @description Insert description here
// You can write your code in this editor

var spd = WeaponChess.animation_speed;

switch (type)
{
	case ChessParticleType.Dust:
		#region 灰尘
		if (!inited)
		{
			sprite_index = sprSmokeCloud;
			image_blend = make_color_rgb(185,133,92)
			inited = true;
		}
		image_alpha -= 0.05 * spd;
		if (image_alpha <= 0)
		{
			instance_destroy()
		}
		break;
		#endregion
	case ChessParticleType.Crack:
		#region 碎片
		if (!inited)
		{
			sprite_index = sprCrack;
			image_blend = c_dkgray
			inited = true;
		}
		image_xscale -= 0.1 * spd;
		image_yscale = image_xscale;
		if (image_xscale <= 0 or image_yscale <= 0)
		{
			instance_destroy()
		}
		break;
		#endregion
	case ChessParticleType.Gear:
		#region 齿轮
		if (!inited)
		{
			sprite_index = sprGear;
			inited = true;
		}
		image_xscale -= 0.1 * spd;
		image_yscale = image_xscale;
		image_angle += point_direction(0,0,xspeed,yspeed) * spd
		if (image_xscale <= 0 or image_yscale <= 0)
		{
			instance_destroy()
		}
		break;
		#endregion
	case ChessParticleType.CircularSaw:
		#region 圆锯
		if (!inited)
		{
			sprite_index = sprCircularSaw;
			image_alpha = 0;
			inited = true;
		}
		if (passed_time < 10)
		{
			image_alpha += 0.1 * spd
			image_alpha = min(1,image_alpha)
		}else
		{
			xspeed = 0;
			yspeed = 0;
		}
		if (passed_time >= 45)
		{
			image_alpha -= 0.1 * spd
			image_alpha = max(0,image_alpha)
			if (image_alpha <= 0)
			{
				instance_destroy()
			}
		}
		image_angle += sign(image_xscale)*100 * spd
		
		break;
		#endregion
	case ChessParticleType.Spark:
		#region 火花
		if (!inited)
		{
			sprite_index = sprDot;
			inited = true;
			image_index = 2;
			image_blend = make_color_rgb(214,146,65)
		}
		image_xscale -= 0.1 * spd;
		image_yscale = image_xscale;
		if (image_xscale <= 0 or image_yscale <= 0)
		{
			instance_destroy()
		}
		break;
		#endregion
	case ChessParticleType.WhiteSmoke:
		#region 白烟
		if (!inited)
		{
			sprite_index = sprSmokeCloud;
			image_blend = c_white
			inited = true;
		}
		image_alpha -= 0.05 * spd;
		if (image_alpha <= 0)
		{
			instance_destroy()
		}
		break;
		#endregion
	case ChessParticleType.BlackSmoke:
		#region 黑烟
		if (!inited)
		{
			sprite_index = sprSmokeCloud;
			image_blend = c_black
			inited = true;
		}
		image_alpha -= 0.05 * spd;
		if (image_alpha <= 0)
		{
			instance_destroy()
		}
		break;
		#endregion
	case ChessParticleType.YourTurn:
		#region 你的回合
		if (!inited)
		{
			sprite_index = sprChessYourTurn;
			inited = true;
		}
		if (passed_time < 5)
		{
			image_xscale += 0.2 * spd;
			image_yscale = image_xscale;
		}
		else if (passed_time < 7)
		{
			image_xscale -= 0.03 * spd;
			image_yscale = image_xscale;
		}

		if (passed_time >= 30)
		{
			image_xscale -= 0.2 * spd;
			image_yscale = image_xscale;
			if (image_xscale <= 0)
			{
				instance_destroy()
			}
		}
		break;
		#endregion
}
x += xspeed*spd;
y += yspeed*spd;
passed_time += spd;