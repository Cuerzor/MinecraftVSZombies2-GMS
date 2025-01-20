var tag,read,basicPath,path,file,newstr;

tag = "";
read = "";
basicPath = "";
path="";
file=0;
newstr="";

basicPath = working_directory+"texts\\Simplified Chinese\\"

path= basicPath + "Store.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            newstr=string_replace_all(newstr,"\n","\\n")
            
            switch string_letters(tag){
                case "VILLAGERINSTRUCTION":
                    newstr+="\n";strVillagerInstruction[real(string_digits(tag))] += newstr;
                break;
                case "VILLAGERCHAT":
                    newstr+="\n";strVillagerChat[real(string_digits(tag))] += newstr;
                break;
                case "TOKIKOINSTRUCTION":
                    newstr+="\n";strTokikoInstruction[real(string_digits(tag))] += newstr;
                break;
                case "TOKIKOCHAT":
                    newstr+="\n";strTokikoChat[real(string_digits(tag))] += newstr;
                break;
                case "STORECARDSLOT":
                    strStoreCardSlot += newstr;
					break;
				case "OBSIDIANFIRSTAID":
                    strObsidianFirstAid += newstr;
					break;
				
                case "STORESTARSHARDSLOT":
                    strStoreStarShardSlot += newstr;
					break;
                case "PURCHASECONFIRM":
                    strPurchaseConfirm += newstr;
					break;
            }
            newstr = "";
            
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)

