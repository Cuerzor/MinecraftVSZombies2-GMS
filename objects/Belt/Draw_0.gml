for(i=0;i<45;i+=1){
    if i>=44 draw_sprite_part(sprBeltPart,0,0,0,10,72,x+beltx+i*11,y+12)
    else draw_sprite(sprBeltPart,0,x+beltx+i*11,y+12)
}
draw_self()

