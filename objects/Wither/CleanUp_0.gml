/// @description Insert description here
// You can write your code in this editor
event_inherited()
if (surface_exists(drawing_surface))
{
	surface_free(drawing_surface);
}
if (surface_exists(halo_surface))
{
	surface_free(halo_surface);
}