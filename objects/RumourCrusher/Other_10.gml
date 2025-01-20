/// @description 对话开始
// You can write your code in this editor

var dialog = dialog_type;

character_init()
if (dialog >= 0)
{
	var order = 1;
	switch (global.CrusherLevel)
	{
		case 1:
			#region 第一章
			switch (dialog_type)
			{
				case 0:case 16:
					with (Character)
					{
						cuerzor = 1;
					}
					break;
				case 1:case 5:case 8:case 12:
					with (Character)
					{
						sekibanki = 1;
					}
					break;
				case 2:case 6:case 9:case 13:
					with (Character)
					{
						seija = 1;
					}
					break;
				case 4:
					with (Character)
					{
						sekibanki = 1;
						seija = 1;
						seija_position = -1;
					}
					break;
				case 7:
					with (Character)
					{
						sekibanki = 1;
						seija = 1;
						seija_position = -1;
						raiko = 1;
					}
					break;
				case 11:
					with (Character)
					{
						sekibanki = 1;
						seija = 1;
						seija_position = -1;
					}
					break;
			}
			break;
			#endregion

		case 2:
			#region 第二章
			with (Character)
			{
				switch (dialog)
				{
					case 0: 
						cuerzor = 1;  
						break;
					case 2: case 4: case 11: case 13: case 25: 
						seiga_without_chisel = 1;  
						break;
					case 3: case 5: case 15: case 22: 
						seiga = 1;  
						break
					case 16: 
						seiga_without_chisel = 1;  
						seiga = 1;  
						seiga_position = -1;
						break
					case 10: 
						seiga = 1;  
						miko = 1;
						sekibanki = 1;  
						break;
					case 26: 
						miko = 1;
						break;
				}
			}
			break;
		
			#endregion
	}

	character_start(global.CrusherLevel, dialog, order)
}
else
{
	character_start(0, 0, 1)
}