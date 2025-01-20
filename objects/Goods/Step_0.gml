image_alpha = Store.image_alpha
stop = Store.stop
if instance_exists(FirstDialog) or instance_exists(SecondDialog){
	stop = 1
}
switch type{
    case 1:image_index=0
        switch global.CardSlots{
            case 6:price=750 
            break;
            case 7:price=5000 
            break;
            case 8:price=20000
            break;
            case 9:case 10:price=80000 
            break;
        }
		break;
    case 2:image_index=1
        switch global.StarShardSlots{
            case 3:price=7500 break;
            case 4:case 5:price=20000 break;
        }
		break;
	case 3:
		image_index=2
		price=2000;
		break;
    case 5:price=5000;
		break;
    case 6:price=5000;
		break;
    case 7:price=10000;
		break;
}SoldOut=0
switch type{
    case 1:if global.CardSlots>=10 SoldOut=1
    break;
    case 2:if global.StarShardSlots>=5 SoldOut=1
    break;
	case 3:if global.ObsidianFirstAidGot != false SoldOut=1
    break;
    case 5:case 6:case 7:case 8:case 9:case 10:case 11:case 12:if global.Taboo[type - 5]>=1 SoldOut=1
    break;
}

