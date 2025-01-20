draw_sprite_ext(sprite_index,image_index,x,y,1,1,0,-1,image_alpha)
draw_sprite_ext(sprLogo,0,320,240,1,1,0,-1,image_alpha)
if mode=3{
    draw_sprite_part_ext(sprLogoDispenser,0,0,0,60,a,x+10,y+(70-a)/1.5,1,1,-1,image_alpha)
}
if mode>=2{
    draw_sprite_ext(sprChestCover,0,x,y,1,1,0,-1,image_alpha)
}


