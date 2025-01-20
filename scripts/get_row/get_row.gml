/// @param z

var rw;
rw=round((argument0-81)/80)
if instance_exists(LevelMain) {
    if LevelMain.row_count=6 
        rw=ceil((argument0-79)/80)
    if LevelMain.stage = 3 or LevelMain.stage = 4{
        rw=ceil((argument0-159)/80)
    }
}
else if (instance_exists(WeaponChess))
{
	rw = (argument0 - ((8 - WeaponChess.row_count) * 40)) div 80+1
}
        
return rw;
