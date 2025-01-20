var i;
for(i=1;i<=3;i+=1){
    if alpha_adding[i]=1 and !ending
        alpha[i]+=1/30
    else if ending{
        alpha[i]-=1/30
    }
    alpha[1]=min(alpha[1],1)
    alpha[2]=min(alpha[2],1)
    alpha[3]=min(alpha[3],1)
}
index = global.entering

if timeline_position >= 300 and timeline_position < 750{
    painting_position[1]-=4/3
    if timeline_position >=720 light_alpha -=1/30
    else light_alpha+=0.05
}else

if timeline_position >= 750 and timeline_position < 1200{
    if current_text == 1 {
        current_text = 2
        text_index = 0
    }
    painting_position[1]=800
    painting_position[2]-=4/3
    if timeline_position >=1170 light_alpha -=1/30
    else light_alpha+=0.05
}else

if timeline_position >= 1200 and timeline_position < 1650{
    if current_text == 2 {
        current_text = 3
        text_index = 0
    }
    painting_position[2]=800
    painting_position[3]-=4/3
    if timeline_position >=1620 light_alpha -=1/30
    else light_alpha+=0.05
}else

if timeline_position >= 1650 and timeline_position < 2100{
    if current_text == 3 {
        current_text = 4
        text_index = 0
    }
    painting_position[3]=800
    painting_position[4]-=4/3
    if timeline_position >=2070 light_alpha -=1/30
    else light_alpha+=0.05
}else text_index = 0
light_alpha = min(light_alpha,1)
light_alpha = max(light_alpha,0)

