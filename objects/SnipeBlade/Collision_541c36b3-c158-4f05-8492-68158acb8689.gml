if pausing exit;

var By,Bh,Brow;
Bh = (height+(Eheight-get_eheight(other.x,other.z)))
By = other.ground - Bh
Brow=roundx((By+32-1)/80-1)
if LevelMain.row_count==6 Brow=ceil((By+32+1)/80-1)
with other {
    if row=Brow and Theight<=other.Theight and Theight +sprite_height >Eheight+Bh and party!=other.party{
        behurt(other.damage,1,0,1)
    }
}

