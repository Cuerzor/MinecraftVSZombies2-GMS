if (debug_mode)
{
for (var i = 0;i<=30;i++)
{
	var str = ""
	for(var j = 0; j< 10 ;j++)
	{
		str += string(i*10+j) + " = " + string(object_get_name(i*10+j)) + "\n"
	}
	show_message(str);
}
}