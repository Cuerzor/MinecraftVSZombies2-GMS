var acs;
acs=""
for(i=1;i<=string_length(string(argument0));i+=1){
    acs=string_insert(string(ord(string_char_at(string(argument0),i))),acs,string_length(acs)+1)
}

return real(acs);
