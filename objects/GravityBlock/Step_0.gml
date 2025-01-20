event_inherited()

if stopped exit;

depth=11
with (Bullet) 
{
	if (party == other.party and row=other.row and other.x-32<x and other.x+32>x and Theight<64+other.Theight and Theight>4+other.Theight)
	{
		height-=3;
	}
}

if bean=1
{
    bean=0
    anvil=instance_create_depth(x,y-3600,depth,Anvil)
    anvil.party=party
    with anvil position_init(other.z,3600)
    anvil.row = row
}

if instance_exists(anvil) nobean=1 else nobean=0

