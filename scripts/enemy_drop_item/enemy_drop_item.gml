if (dropped == false and party != global.OwnParty)
{
	dropped = true;
	with (EnemyController)
	{
		dropx=other.x
		dropz=other.z
	}
	if (BEAN == true) 
	{
		instance_create_depth(x,y,-720,StarShard)
		BEAN = false;
	}
    
	if (REDSTONE == true) 
	{
		repeat (3)
		{
		    item_create(x,z,max(1,height),Redstone)
		}
		REDSTONE = false;
	}
    
	if (PRSNTM)
	{
		with (item_create(x,z,max(1,height),Present))
		{
			type=0
		}
		PRSNTM = false;
	}
    
	if (global.level>0 and NOMONEY == false)
	{
		reward_item_create(x,z,max(1,height),MUSTMONEY)
		MUSTMONEY = false;
		NOMONEY = true;
	}
}