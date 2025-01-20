event_inherited()
day=0
for (i=1;i<current_month;i+=1){
    if i==2{
        if current_year mod 4=0 && current_year mod 100!=0 || current_year mod 400=0{
            day+=29
        }else day+=28
    }else if (i==4||i==6||i==9||i==11){
        day+=30;
    }else day+=31
}day+=current_day-1
fuction=1.25*sin((2*day+20)/pi)
sr=24*(180+8*15-116.3-arccos(-tan(-23.4*cos(2*pi*(day+9)/365)*pi/180)*tan(39.9*pi/180))*180/pi)/360
//sr=fuction+5.75
d=sr+0.5
ss=24*(1+(8*15-116.3)/180)-sr
//ss=fuction+17.75
n=ss+0.5
b=-1
if current_hour=sr div 1 && current_minute>=sr mod 1*60||current_hour>=sr div 1 and 
(current_hour=d div 1 && current_minute<d mod 1*60 || current_hour<d div 1){
    b=0
}
if current_hour=d div 1 && current_minute>=d mod 1*60||current_hour>=d div 1 and 
(current_hour=ss div 1 && current_minute<ss mod 1*60 || current_hour<ss div 1){
    b=1
}
if current_hour=ss div 1 && current_minute>=ss mod 1*60||current_hour>=ss div 1 and 
(current_hour=n div 1 && current_minute<n mod 1*60 || current_hour<n div 1){
    b=2
}
if current_hour=n div 1 && current_minute>=n mod 1*60||current_hour>=n div 1 or
(current_hour=sr div 1 && current_minute<sr mod 1*60 || current_hour<sr div 1){
    b=3
}
alarm[0]=30
kourindou = 0
hasPlot = 0
image_alpha = 1

sx = camera_get_view_x(view_camera[0]);
sy = camera_get_view_y(view_camera[0]);
shake_x = 0
shake_y = 0
shake = 0
stop = 0

if  get_next_level(3)> 0 and  get_next_level(12)<12 and global.GensokyoFound kourindou = 1
if kourindou and !global.KourindouFound global.Plot = 14.01
if global.KourindouPlot > 0 
	global.Plot = 14.01 + global.KourindouPlot/100

if floor(global.Plot) == 14 hasPlot = 1 

if !hasPlot{


if !kourindou character_create(0,0,-1)
else character_create(3,0,-1)

}else{
    image_alpha = 0
}

var goods,i;
for (i=1;i<=2;i+=1){
    goods=instance_create_layer(393+i*80,220,"Goods",Goods)
    goods.type=i
    goods.image_alpha = image_alpha
}for (i=1;i<=2;i+=1){
    goods=instance_create_layer(393+i*80,300,"Goods",Goods)
    goods.type=4+i
    goods.image_alpha = image_alpha
}

if global.StoreLevel >= 1{
    goods=instance_create_layer(393+240,300,"Goods",Goods)
    goods.type=7
    goods.image_alpha = image_alpha
}
//黑曜石修补术
if global.StoreLevel >= 2{
    goods=instance_create_layer(393+240,220,"Goods",Goods)
    goods.type=3
    goods.image_alpha = image_alpha
}
