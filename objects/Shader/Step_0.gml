/// @description Insert description here
// You can write your code in this editor
event_inherited();
if pausing exit;

twilight_a += 0.01
twilight_a =  twilight_a  mod (2*pi)
twilight_alpha = sin(twilight_a)*0.1+0.9

for(var i = 31; i >= 0; i--)
{
	shine_a[i] += 0.1;
	shine_a[i] = shine_a[i] mod (2*pi)
}
if (dispersing and cloud_x > 0)
{
	cloud_x -= 2
}