stop=0
choice=0
pausable = 0

button[1] = button_create(x+16,y+144,Button2,id,depth-1,7,strRestart,0,0)
button[2] = button_create(x+142,y+144,Button2,id,depth-1,14,strResume,0,0)
button[3] = button_create(x+268,y+144,Button2,id,depth-1,4,strBack,get_last_map(),0)
if room = roomPrologue button[3].returnRoom = roomMainMenu

