var isEnemyInRange,isEnemyExisting,enemyDistance;
isEnemyInRange = false;
enemyDistance = 0;

#region 刷新攻击目标
if instance_exists(atkobj) {
    var inRange;

    if atkobj.dead 
		atkobj = noone;
    else if atkobj.Theight>ShootHeight+Theight 
		atkobj = noone;
    else if atkobj.party=party 
		atkobj = noone;
    else if atkobj.x>=level_right_border 
		atkobj = noone;
	else if atkobj.invisible and object_index!=SoulForge
		atkobj = noone;
    else 
	{
		if (object_index==Snipenser )
		{
		}
		else
		{
			if image_xscale>0
				inRange = (atkobj.x > x+ShootDis and atkobj.x <= x+ShootRange);
			else if image_xscale<0
				inRange = (atkobj.x < x-ShootDis and atkobj.x >= x-ShootRange);
			else 
				inRange = false;
	
	        if !(inRange and (row == atkobj.row or atkobj.row == -4) ) atkobj = noone;
		}
	}
}else atkobj = noone;
#endregion
	
#region 刷新后方攻击目标
if (object_index == Doublenser)
{
	if instance_exists(back_atkobj) {
		var inRange;

	    if back_atkobj.dead 
			back_atkobj = noone;
	    else if back_atkobj.Theight>ShootHeight+Theight 
			back_atkobj = noone;
	    else if back_atkobj.party==party 
			back_atkobj = noone;
		else if back_atkobj.invisible  
			back_atkobj = noone;
	    else if back_atkobj.x>=level_right_border 
			back_atkobj = noone;
		else 
		{
		if image_xscale>0
			inRange = (back_atkobj.x < x-ShootDis and back_atkobj.x >= x-ShootRange);
		else if image_xscale<0
			inRange = (back_atkobj.x > x+ShootDis and back_atkobj.x <= x+ShootRange);
		else 
			inRange = false;
	
	    if !(inRange and (row == back_atkobj.row or back_atkobj.row == -4) )
			back_atkobj = noone;
		}
	    
	}else back_atkobj = noone;
	
}
#endregion 刷新攻击目标
        
isEnemyExisting = instance_exists(atkobj);


if (object_index == Snipenser) {
    if (isEnemyExisting)
        atkdis=point_distance(atkobj.x,atkobj.ground-32,x,y) 
    else 
        atkdis=1200
}

with Object{
    if (x < level_right_border && HP > 0 && party != other.party && Theight <= other.ShootHeight+other.Theight){
    
        enemyDistance = point_distance(x,ground-32,other.x,other.y);
    
        if (other.object_index == Snipenser)
		{
            isEnemyInRange = (id == other.atkobj or enemyDistance <= other.atkdis);
		}
		else if (other.object_index == Doublenser)
		{
			var inRange;
            
            inRange = (x > other.x+other.ShootDis and x <= other.x+other.ShootRange) or (x < other.x-other.ShootDis and x >= other.x-other.ShootRange);
				
			if object_index == SoulSand and height>0 inRange = 0
                
            isEnemyInRange = (inRange and (other.row == row or row == -4))
		}
        else {
            var inRange;
            
            if other.image_xscale>0
                inRange = (x > other.x+other.ShootDis and x <= other.x+other.ShootRange);
            else if other.image_xscale<0
                inRange = (x < other.x-other.ShootDis and x >= other.x-other.ShootRange);
            else 
                inRange = false;
				
			if object_index == SoulSand and height>0 inRange = 0
                
            isEnemyInRange = (inRange and (other.row == row or row == -4))
            
            if other.object_index=Pistenser 
                isEnemyInRange = (isEnemyInRange and Theight>other.attacking_height);
        }
        
        if isEnemyInRange{
            if (invisible == 1){
                if (other.object_index == SoulForge)
                    other.atkobj = id;
            }
			else 
			{
				if (other.object_index == Doublenser)
				{
					if (x > other.x xor other.image_xscale <= 0 )
						other.atkobj = id;
					else
						other.back_atkobj = id;
				}
				else
					other.atkobj = id;
			}
        }
    }
}

attacking = instance_exists(atkobj);

if (object_index == Doublenser)
{
	back_attacking = instance_exists(back_atkobj);
}

