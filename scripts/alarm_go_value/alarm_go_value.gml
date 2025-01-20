/// @params alarm
/// @param value



var working,value,reduce;
value = argument0
if !is_time_stopping(){
	reduce = argument1
	if reduce = 0 reduce = 1
	if value>-1 {
		if value >0 and value-reduce<=0{
			value = 0
		}else if value ==0 and value-reduce<0{
			value = -1
		}else value -= reduce
	}
}
return value;
