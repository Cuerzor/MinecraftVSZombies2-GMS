var hasPlot,cleared;
hasPlot = false;
if argument0<12{
cleared = level_cleared(argument0);

switch (argument0)
{
    case 0:
    case 1.01: case 1.03: case 1.06: case 1.08:
    case 2.01: case 2.06: case 2.07: case 2.08: case 2.09:
    case 3.01: case 3.03: case 3.05: case 3.06: case 3.07: case 3.08: case 3.09: case 3.10: case 3.11:
	case 4.01: case 4.02: case 4.03: case 4.05: case 4.08: case 4.09:
        if !cleared
           hasPlot = true;
    break;
    case 1.02:
        if global.StarShardFound == false
            hasPlot = true;
    break;
    case 1.07:
        if (global.DriveFound=0 or (global.CardSlots < 7 and global.StoreFound == false))
            hasPlot = true;
    break;
}
}

return hasPlot;
