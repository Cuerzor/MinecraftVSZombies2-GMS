var i,top,h,end_y,start_y,gun_length,sprw;
start_y = y
gun_length = length
sprw=64

for(i=0;i<=gun_length div sprw+1;i+=1){
    end_y = start_y-sprw*i-position
    
    if end_y >start_y-gun_length top = 0
    else top = start_y-gun_length - end_y
    
    top = max(0,top)
    top = min(sprw,top)
    
    h = gun_length
    if i == 0 h = min(gun_length,position)
    h = min(sprw-top,h)
    h = max(h,0)
    
    if end_y <start_y-gun_length
       end_y = start_y-gun_length
    draw_sprite_part(sprWaterColumnMiddle,0,0,top,40,h,x-20,end_y)
}
draw_sprite_part(sprWaterColumnEnd,0,0,0,64,min(length,40),x-32,y-length-8)

