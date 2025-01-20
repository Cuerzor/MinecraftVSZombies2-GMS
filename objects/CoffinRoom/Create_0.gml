event_inherited()

height=-109

rising = true;
risingtime = 0;
HP=900
maxHP=900
row=get_row(z)
once0=1

image_speed=0
with Weapon 
if row=other.row and x>other.x-34 and x<other.x+36 
    instance_destroy()
roomPlace=-4

texture=3

destroyed = 0

coffinLid=instance_create_depth(x,y,depth,CoffinLid)
coffinLid.coffinRoom=id
coffinLid.depth = depth - 0.01
