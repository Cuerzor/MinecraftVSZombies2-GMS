globalvar DialogsLevel,DialogsMap,DialogsNote,DialogsStore,DialogsCrusher,DialogsPlot;
var i,defaultString;
defaultString = ""

DialogsLevel = ds_map_create();
DialogsMap = ds_map_create();
DialogsNote = ds_map_create();
DialogsStore = ds_map_create();
DialogsCrusher = ds_map_create();
DialogsPlot = ds_map_create();
/*
for (i = 64;i>=0;i--){
	if (i <= 3)
	{
		//DialogsLevel[102,i+50] = defaultString
		//DialogsLevel[202,i+50] = defaultString
	    //DialogsLevel[206,i+50] = defaultString
	    //DialogsLevel[302,i+50] = defaultString
		//DialogsLevel[307,i+50] = defaultString
	    //DialogsLevel[209,i] = defaultString
	    //DialogsLevel[303,i] = defaultString
	    //DialogsLevel[303,i+10] = defaultString
		//DialogsLevel[311,i+50] = defaultString
	
	    //DialogsNote[3,i] = defaultString
		
		//DialogsCrusher[103,i] = defaultString
		//DialogsCrusher[106,i] = defaultString
		//DialogsCrusher[110,i] = defaultString
		//DialogsCrusher[114,i] = defaultString
		//DialogsCrusher[115,i] = defaultString
	}
	if (i <= 4){
	    //DialogsLevel[103,i] = defaultString
	    //DialogsLevel[103,i+50] = defaultString
	    //DialogsLevel[104,i+50] = defaultString
	    //DialogsLevel[107,i+50] = defaultString
	    //DialogsLevel[108,i+50] = defaultString
	    //DialogsLevel[109,i+50] = defaultString
	    //DialogsLevel[203,i+50] = defaultString
	    //DialogsLevel[204,i+50] = defaultString
	    //DialogsLevel[205,i+50] = defaultString
	    //DialogsLevel[207,i+50] = defaultString
	    //DialogsLevel[208,i] = defaultString
	    //DialogsLevel[208,i+50] = defaultString
	    //DialogsLevel[209,i+50] = defaultString
	    //DialogsLevel[211,i+50] = defaultString
	    //DialogsLevel[301,i+50] = defaultString
	    //DialogsLevel[302,i] = defaultString
	    //DialogsLevel[305,i+10] = defaultString
	    //DialogsLevel[305,i+50] = defaultString
	    //DialogsMap[103,i] = defaultString
		
		//DialogsCrusher[108,i] = defaultString
		//DialogsCrusher[113,i] = defaultString
		//DialogsCrusher[116,i] = defaultString
	}
	if (i <= 5){
	    //DialogsLevel[101,i+50] = defaultString
	    //DialogsLevel[106,i] = defaultString
	    //DialogsLevel[106,i+50] = defaultString
	    //DialogsLevel[108,i] = defaultString
	    //DialogsLevel[111,i+50] = defaultString
	    //DialogsLevel[207,i] = defaultString
	    //DialogsLevel[304,i] = defaultString
	    //DialogsLevel[305,i] = defaultString
	    //DialogsLevel[306,i+50] = defaultString
		//DialogsLevel[307,i+10] = defaultString
		//DialogsLevel[308,i] = defaultString
		//DialogsLevel[308,i+50] = defaultString
		//DialogsLevel[309,i] = defaultString
		//DialogsLevel[309,i+50] = defaultString
	    //DialogsMap[104,i] = defaultString
	    //DialogsMap[203,i] = defaultString
	    //DialogsMap[206,i] = defaultString
		//DialogsMap[210,i] = defaultString
		//DialogsMap[313,i] = defaultString
	    //DialogsNote[1,i] = defaultString
	    //DialogsNote[2,i] = defaultString
		//DialogsNote[4,i] = defaultString
		
		//DialogsCrusher[101,i] = defaultString
		//DialogsCrusher[112,i] = defaultString
	}
	if (i <= 6){
	    //DialogsLevel[105,i+50] = defaultString
	    //DialogsLevel[201,i] = defaultString
	    //DialogsLevel[201,i+50] = defaultString
	    //DialogsLevel[206,i] = defaultString
		
	    //DialogsMap[102,i] = defaultString
	    //DialogsMap[108,i] = defaultString
	    //DialogsMap[111,i] = defaultString
	    //DialogsMap[302,i] = defaultString
	}
	if (i <= 7){
	    //DialogsLevel[102,i] = defaultString
	    //DialogsLevel[304,i+50] = defaultString
	    //DialogsLevel[306,i] = defaultString
		//DialogsLevel[309,i+10] = defaultString
		//DialogsLevel[311,i] = defaultString
		
	    //DialogsMap[105,i] = defaultString
	    //DialogsMap[204,i] = defaultString
	    //DialogsMap[205,i] = defaultString
	}
	if (i <= 8){
	    //DialogsLevel[303,i+50] = defaultString
		//DialogsLevel[307,i] = defaultString
		//DialogsLevel[307,i+20] = defaultString
		//DialogsLevel[310,i] = defaultString
	    //DialogsMap[106,i] = defaultString
	    //DialogsMap[208,i] = defaultString
		
		//DialogsCrusher[104,i] = defaultString
		
	}
	if (i <= 9){

	    //DialogsLevel[101,i] = defaultString
	    //DialogsLevel[301,i] = defaultString
	    //DialogsMap[107,i] = defaultString
	    //DialogsMap[201,i] = defaultString
		//DialogsMap[308,i] = defaultString
	    //DialogsMap[1302,i] = defaultString
		//DialogsCrusher[102,i] = defaultString
		//DialogsCrusher[111,i] = defaultString
	}

	if (i <= 10){
	    //DialogsLevel[0,i] = defaultString
	    //DialogsLevel[107,i] = defaultString
	    //DialogsMap[209,i] = defaultString
	    //DialogsMap[1301,i] = defaultString
	    //DialogsNote[14,i] = defaultString
		
		//DialogsCrusher[107,i] = defaultString
		
	}
	if (i <= 11){
	    //DialogsMap[202,i] = defaultString
	    //DialogsMap[301,i] = defaultString
		
		//DialogsCrusher[111,i] = defaultString
	}
	if (i <= 12){
	    //DialogsMap[101,i] = defaultString
		//DialogsMap[310,i] = defaultString
		
		//DialogsMap[1303,i] = defaultString
	}
	if (i <= 13){
	    //DialogsMap[207,i] = defaultString
	    //DialogsMap[211,i] = defaultString
		
	}
	if (i <= 14){
	    //DialogsCrusher[100,i] = defaultString
		//DialogsCrusher[105,i] = defaultString
	}
	if (i <= 17){
	    //DialogsMap[307,i] = defaultString
	}
	if (i <= 18){
	    //DialogsCrusher[109,i] = defaultString
	}
	if (i <= 19){
	    DialogsStore[2,i] = defaultString
	}
	if (i <= 24){
	    //DialogsMap[303,i] = defaultString
		//DialogsMap[309,i] = defaultString
	}

	if (i <= 26){
	    //DialogsMap[306,i] = defaultString
		//DialogsMap[312,i] = defaultString
	}
	if (i <= 28){
	    //DialogsMap[305,i] = defaultString
	}
	if (i <= 30){
		//DialogsMap[304,i] = defaultString
	}
    if (i <= 32) 
	{
		DialogsStore[1,i] = defaultString
	}
	if (i <= 40) 
	{
		//DialogsMap[311,i] = defaultString
	}
}
