/// @param id
/// @param value
var queue = argument0,value = argument1,
	include,size = ds_queue_size(queue);
	
for (var i = 0; i < size; i++)
{
	include[i] = ds_queue_dequeue(queue);
}

ds_queue_enqueue(queue,value)
for (var i = 0; i < size; i++)
{
	ds_queue_enqueue(queue,include[i]);
}