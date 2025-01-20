var tex;
tex = 0
switch (argument0){
	//皮革
    case 1: case 6: 
		tex=8;
		break;
	//铁
    case 2: case 4: case 7:
		tex=4;
		break;
	//石头
    case 5:
		tex=3;
		break;
}
return tex;
