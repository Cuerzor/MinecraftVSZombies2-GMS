/// @param color
/// @param row
/// @param rank

var zrow,Ty,Zx,Zy,ufo;

ufo=-4
if argument1=0 zrow=irandom(LevelMain.row_count-1)+1
else zrow=min(argument1,LevelMain.row_count)

Zy=(zrow+1.4)*80
if LevelMain.row_count=6 Zy=(zrow+0.9)*80

if argument2>0 Zx=80*argument2+level_left_border - 8
else Zx=80*(irandom(8)+1)+level_left_border - 8

ufo=instance_create_depth(Zx,Zy-800,0,ZombieUFO)
ufo.mode=1
ufo.type=EnemyType.ZombieUFO
ufo.row=zrow
ufo.color=argument0

return ufo;
