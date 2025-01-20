var atk = 0;
switch (argument0)
{
	case 11: case 18: case 22: case 23: case 29:
		atk = 1; 
		break;
		
	case 1: case 5: case 8: case 14: case 17: case 21: case 31:
		atk = 2; 
		break;
	
	case 26:
		atk = 3;
		break;
		
	case 10: 
		atk = 4; 
		break;
		
	case 9: 
		atk = 5; 
		break;
}
return atk;