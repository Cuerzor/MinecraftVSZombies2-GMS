if type=0 {
    button[1] = button_create(x+78,y+96,Button2,id,depth-1,0,strConfirm,0,0)
}else{
    button[1] = button_create(x+16,y+96,Button2,id,depth-1,0,strConfirm,0,0)
    button[2] = button_create(x+142,y+96,Button2,id,depth-1,1,strCancel,0,0)
}
switch (type){
    case 0:txt=strEnterYourName
    break;
    case 1:txt=strEnterNewPlayerName
    break;
    case 2:txt=strEnterNewName
    break;
}

