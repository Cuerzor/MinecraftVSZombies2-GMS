event_inherited()
x=1600
y=1200
shake=0
shake_x= 0
shake_y= 0
shake_size=5
flash = 0
sx=x
sy=y
warp_alpha=0
transition = 0;
special=0
bhand=0
lhand=0
ox=-4
oy=-4
spy=0
spx=0
spr=-4
ps=0
stop=0
moving=0
seirensen_a = 0
seirensen_y = 32
entering = 0
spinning_souls_angle = 0;
circle_radius = 0;
black_alpha = 0;
entering_crusher = 0;
move_progress = 0;
original_x = x;
original_y = y;

if global.AlmanacFound=1 instance_create_layer(132,22,"Buttons",AlmanacButton)
if room!=roomMainMap {
    if global.StoreFound=1 instance_create_layer(132+64,22,"Buttons",StoreButton)
    if  get_next_level(3)>=1 instance_create_layer(132+64*2,22,"Buttons",MapButton)
}

instance_create_depth(744,22,-101,SettingButton)
instance_create_layer(camera_get_view_x(view_camera[0])+16*camera_get_view_width(view_camera[0])/800,camera_get_view_y(view_camera[0])+16*camera_get_view_height(view_camera[0])/600,"Buttons",BackButton)

alarm[0]=150

nightmare = 0

if room = roomDreamlandMap{
	layer_background_visible(layer_background_get_id(layer_get_id("Background")),1)
    layer_background_visible(layer_background_get_id(layer_get_id("Nightmare")),0)
    layer_background_visible(layer_background_get_id(layer_get_id("bgCyan")),1)
    layer_background_visible(layer_background_get_id(layer_get_id("bgBlood")),0)
    if  get_next_level(2) >= 9 and  get_next_level(2) <= 11{
        nightmare =1
        layer_background_visible(layer_background_get_id(layer_get_id("Background")),0)
		layer_background_visible(layer_background_get_id(layer_get_id("Nightmare")),1)
		layer_background_visible(layer_background_get_id(layer_get_id("bgCyan")),0)
		layer_background_visible(layer_background_get_id(layer_get_id("bgBlood")),1)
    }
}

