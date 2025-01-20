/// @description 放下头颅
// You can write your code in this editor
var xsc=image_xscale,
ysc=image_yscale,
f = sign(xsc)*sign(ysc),
imga= image_angle*f;

if head_holding = 1{
		head = enemy_create(x+rotary_x(17,-38,imga,xsc,ysc),y+rotary_y(17,-38,imga,xsc,ysc),67,original_party)
		with head{
			position_init(other.z,other.height+rotary_y(17,-38,imga,xsc,ysc))
			body = other.id
			charmed = other.charmed
			mind_clearable = other.mind_clearable
			charmer_party = other.charmer_party
			controller = other.controller
		}
		head_holding = 0
	}