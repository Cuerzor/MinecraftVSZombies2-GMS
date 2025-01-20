/// @param id
/// @param parent

var result,obj;
result = false;
if instance_exists(argument0){
obj = argument0.object_index

do{
	if object_get_parent(obj) == argument1 
	{	
		result = true;
		break;
	}else{
		obj = object_get_parent(obj)
	}
}until (obj==-100)
}
return result;