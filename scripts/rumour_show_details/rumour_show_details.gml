/// @param details
if (argument0 != RumourDetailsType.None)
{
	RumourCrusher.showing_details = true;
	RumourCrusherDetails.transition = 1;
	RumourCrusherDetails.details_type = argument0;
}
else
{
	RumourCrusherDetails.transition = 0;
}