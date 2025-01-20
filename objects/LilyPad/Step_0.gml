event_inherited()
depth=11
NoShadow=1
if stopped exit;

if bean=1 {
    bean=0
    with Room {
        if type=1 and !lilypad and weaponType=0{
                if 
                (row=other.row and x>other.roomPlace.x and x<other.roomPlace.x+160) or
                (row=other.row and x<other.roomPlace.x and x>other.roomPlace.x-160) or
                (row=other.row+1 and x=other.roomPlace.x) or
                (row=other.row-1 and x=other.roomPlace.x){
                    var newLily;
                    newLily=instance_create_depth(other.x,other.y,depth,LilyPad)
                    newLily.moving=1
                    newLily.row=row
                    newLily.roomPlace=id
                    lilypad=newLily
                    newLily.targetx=x+40
                    newLily.targety=y+72
                    newLily.type=13
                }
        }
    }
}

