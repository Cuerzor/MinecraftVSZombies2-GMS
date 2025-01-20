/// @param text
var text = argument0,
	returns,
	tip = "",
	keywords = "";
	
returns[0] = "";
returns[1] = "";
for (var i = 1; i <= string_length(text); i++)
{
			
	if (string_char_at(text, i) != "{")
	{
		tip += string_char_at(text, i);
		while (string_width(string_replace_all(keywords,"\n","")) < string_width(string_replace_all(tip,"\n","")))
		{
			keywords += " ";
		}
		if (string_char_at(text, i) == "\n")
		{
			keywords+="\n"
		}
	}
	else
	{
		var key = "{";
		do 
		{
			i ++;
			key += string_char_at(text,i)
		}until (string_char_at(text,i) == "}")
				
		#region 将关键字标示替换成汉字
		var newstr = chess_affix_get_string(key);
				
		keywords += newstr;
		while (string_width(string_replace_all(tip,"\n","")) < string_width(string_replace_all(keywords,"\n","")))
		{
			tip += " ";
		}
		#endregion
	}
}

returns[0] = tip;
returns[1] = keywords;
return returns;