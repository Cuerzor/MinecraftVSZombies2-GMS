var tag,read,basicPath,path,file,newstr;

tag = "";
read = "";
basicPath = "";
path="";
file=0;
newstr="";

basicPath = working_directory+"texts\\Simplified Chinese\\"

path= basicPath + "Music_Room.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            newstr=string_replace_all(newstr,"\n","\\n")
            newstr+="\n"
            if string_letters(tag) == "TITLE" strMusicTitle[real(string_digits(tag))] += newstr;
            if string_letters(tag) == "DESCRIPTION" strMusicDescription[real(string_digits(tag))] += newstr;
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)



