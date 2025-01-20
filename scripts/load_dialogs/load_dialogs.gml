var tag,read,basicPath,path,file,newstr;

tag = "";
read = "";
basicPath = "";
path="";
file=0;
newstr="";

basicPath = working_directory+"texts\\Simplified Chinese\\";

path= basicPath + "Dialog_Level.txt";
file=file_text_open_read(path);
do{
    read = file_text_read_string(file);
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read;
        if newstr != ""{
            newstr=string_replace_all(newstr,"\n","\\n")
			newstr=string_replace_all(newstr,"%[","[")
            newstr+="\n"
			var prefix = string_copy(tag,15,4),
				suffix = string_copy(tag,19,2);
			if (ds_map_exists(DialogsLevel, prefix + suffix))
			{
				ds_map_set(DialogsLevel, prefix + suffix, ds_map_find_value(DialogsLevel, prefix + suffix) + newstr);
			}
			else
			{
				ds_map_set(DialogsLevel, prefix + suffix, newstr);
			}
            //DialogsLevel[real(prefix),real(suffix)] += newstr;
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)



path=basicPath + "Dialog_Map.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            
            newstr=string_replace_all(newstr,"\n","\\n")
			newstr=string_replace_all(newstr,"%[","[")
            newstr+="\n"
            var prefix = string_copy(tag,13,4),
				suffix = string_copy(tag,17,3);
			if (ds_map_exists(DialogsMap, prefix + suffix))
			{
				ds_map_set(DialogsMap, prefix + suffix, ds_map_find_value(DialogsMap, prefix + suffix) + newstr);
			}
			else
			{
				ds_map_set(DialogsMap, prefix + suffix, newstr);
			}
            //DialogsMap[real(prefix),real(suffix)] += newstr;
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)



path=basicPath + "Dialog_Note.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            
            newstr=string_replace_all(newstr,"\n","\\n")
			newstr=string_replace_all(newstr,"%[","[")
            newstr+="\n"
            var prefix = string_copy(tag,14,2),
				suffix = string_copy(tag,16,2);
			if (ds_map_exists(DialogsNote, prefix + suffix))
			{
				ds_map_set(DialogsNote, prefix + suffix, ds_map_find_value(DialogsNote, prefix + suffix) + newstr);
			}
			else
			{
				ds_map_set(DialogsNote, prefix + suffix, newstr);
			}
            //DialogsNote[real(prefix),real(suffix)] += newstr;
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)



path=basicPath + "Dialog_Store.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            
            newstr=string_replace_all(newstr,"\n","\\n")
			newstr=string_replace_all(newstr,"%[","[")
            newstr+="\n"
            var prefix = string_copy(tag,15,2),
				suffix = string_copy(tag,17,2);
            if (ds_map_exists(DialogsStore, prefix + suffix))
			{
				ds_map_set(DialogsStore, prefix + suffix, ds_map_find_value(DialogsStore, prefix + suffix) + newstr);
			}
			else
			{
				ds_map_set(DialogsStore, prefix + suffix, newstr);
			}
			//DialogsStore[real(prefix),real(suffix)] += newstr;
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)



path=basicPath + "Dialog_Crusher.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            
            newstr=string_replace_all(newstr,"\n","\\n")
			newstr=string_replace_all(newstr,"%[","[")
            newstr+="\n"
            var prefix = string_copy(tag,17,4),
				suffix = string_copy(tag,21,3);
			if (ds_map_exists(DialogsCrusher, prefix + suffix))
			{
				ds_map_set(DialogsCrusher, prefix + suffix, ds_map_find_value(DialogsCrusher, prefix + suffix) + newstr);
			}
			else
			{
				ds_map_set(DialogsCrusher, prefix + suffix, newstr);
			}
            //DialogsCrusher[real(prefix),real(suffix)] += newstr;
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)

path=basicPath + "Dialog_Plot.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            
            newstr=string_replace_all(newstr,"\n","\\n")
			newstr=string_replace_all(newstr,"%[","[")
            newstr+="\n"
            var prefix = string_copy(tag,14,2),
				suffix = string_copy(tag,16,2);
            if (ds_map_exists(DialogsPlot, prefix + suffix))
			{
				ds_map_set(DialogsPlot, prefix + suffix, ds_map_find_value(DialogsPlot, prefix + suffix) + newstr);
			}
			else
			{
				ds_map_set(DialogsPlot, prefix + suffix, newstr);
			}
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)
