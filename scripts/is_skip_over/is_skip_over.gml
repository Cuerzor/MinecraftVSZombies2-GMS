/// @param number
/// @param add_value
/// @param target_value
var num,value,target;
num = argument0
value = argument1
target = argument2

if value >0{
	return (num<=target and num+value>target) //or (num=target and num+value>target)
}else if value <0{
	return (num>=target and num+value<target) //or (num=target and num+value<target)
}else{
	return 0;
}