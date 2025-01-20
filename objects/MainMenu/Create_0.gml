event_inherited()

var day,sunrise,noon,sunset,night,day_length;

day=0

var i;
for (i=1;i<current_month;i+=1){
    if i==2{
        if current_year mod 4=0 && current_year mod 100!=0 || current_year mod 400=0{
            day+=29
        }else day+=28
    }else if (i==4||i==6||i==9||i==11){
        day+=30;
    }else day+=31
}day+=current_day-1

sunrise=24*(180+8*15-116.3-arccos(-tan(-23.4*cos(2*pi*(day+9)/365)*pi/180)*tan(39.9*pi/180))*180/pi)/360

//24*radtodeg(180+8*15-116.3-arccos(-tan(degtorad(-23.4*cos(2*pi*(day+9)/365)))*tan(degtorad(39.9))))/360
        
noon=sunrise+0.5
sunset=24*(1+(8*15-116.3)/180)-sunrise
night=sunset+0.5
b=-1
if current_hour=sunrise div 1 && current_minute>=sunrise mod 1*60||current_hour>=sunrise div 1 and 
(current_hour=noon div 1 && current_minute<noon mod 1*60 || current_hour<noon div 1){
    b=0
}
if current_hour=noon div 1 && current_minute>=noon mod 1*60||current_hour>=noon div 1 and 
(current_hour=sunset div 1 && current_minute<sunset mod 1*60 || current_hour<sunset div 1){
    b=1
}
if current_hour=sunset div 1 && current_minute>=sunset mod 1*60||current_hour>=sunset div 1 and 
(current_hour=night div 1 && current_minute<night mod 1*60 || current_hour<night div 1){
    b=2
}
if current_hour=night div 1 && current_minute>=night mod 1*60||current_hour>=night div 1 or
(current_hour=sunrise div 1 && current_minute<sunrise mod 1*60 || current_hour<sunrise div 1){
    b=3
}
alarm[1]=1
dark=0
ps=0
input= ""
stop = 0
stop_previous = 0
keyboard_string = "";
