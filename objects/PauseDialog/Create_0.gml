/// @description 在这里插入描述
// 你可以在此编辑器中写入代码
button = button_create(x+60,y+260,Button3,id,depth-1,5,"回到游戏",0,1)
drag_x = 0
drag_y = 0
dragging = 0
img_index =irandom(sprite_get_number(sprPauseImage)-1)
if LevelMain.nightmare sprite_index = sprPauseDialogDie