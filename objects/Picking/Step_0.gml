if type!=-2 and type!=-4 image_angle=0
x=mouse_x
y=mouse_y
with LevelMain{
	if showLevelName and (minigame=4 or stage == 13){
        other.type=-4
        if stage == 13 {
            other.x = camera_get_view_x(view_camera[0])+205
            other.y = min(other.y,camera_get_view_y(view_camera[0])+560)
            other.y = max(other.y,camera_get_view_y(view_camera[0])+160)
        }
    
	}
}

if (instance_exists(obj) and type > 0)
{
	price = obj.price;
	command = obj.command
}
else 
{
	command = false;
	obj = noone;
}

if instance_exists(BoundBoard){
    type=-1
}

var s;
switch(type){
    case -4:s=sprSword
    break;
    case -3:
        s=sprStarShard
        image_index=LevelMain.stage-1
    break;
    case -2:s=sprSpinningGear;image_angle+=12
    break;
    case -1:s=-1;image_index=0
    break;
    case 0:s=sprPickaxe
    break;
    case 4:image_index=15
    break;
}
if LevelMain.energy<=0 and type=-2 type=-1
if type>=1 s=card_get_sprite(type)

sprite_index=s

if LevelMain.pausing sprite_index = -4

if type=-4 and image_angle>0 image_angle-=6
var clear;
clear=0

if price > 0 and LevelMain.energy<price and instance_exists(Energy) 
	clear=1

if clear{
    price=0
    type=-1
    obj=-4
	command = false;
}