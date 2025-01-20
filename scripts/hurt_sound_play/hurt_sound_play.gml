/// @param texture
/// @param bullet_type 0:Normal;1:Fire;2:Sharp
/// @param small_hit

var i;
i=-1

switch argument1{
    case 0:
        switch argument0{
            case 0:case 1:case 5:i=0
            break;
            case 2:i=1
            break;
            case 3:case 6:i=2
            break;
            case 4:i=3
            break;
            case 7:i=4
            break;
            case 8:i=5
            break;
			case 10:i=8
            break;
			case 11:i=9
            break;
        }
        
    break;
    
    case 1:
        switch argument0{
            case 3:case 6:i=2
            break;
            case 4:i=3
            break;
			case 11:i=9
            break;
            default:i=7
            break;
			
        }
		break;
    
    case 2:
        switch argument0{
            case 0:i=0
            break;
            case 1:case 5:i=6
            break;
            case 2:i=1
            break;
            case 3:case 6:i=2
            break;
            case 4:i=3
            break;
            case 7:i=4
            break;
            case 8:i=5
            break;
			case 10:i=8
            break;
			case 11:i=9
            break;
        }
		break;
		
	case DamageType.Electricity:
        i = 10;
		break;
}

switch i{
	//普通
    case 0:
        if argument2 = 0 audio_play_sound(choose(sndSplat1,sndSplat2,sndSplat3),10,0)
        else audio_play_sound(choose(sndSmallHit1,sndSmallHit2),10,0)
    break;
	//骨头
    case 1:audio_play_sound(choose(sndBoneHit1,sndBoneHit2,sndBoneHit3),10,0)
    break;
	//石头
    case 2:audio_play_sound(choose(sndStone1,sndStone2,sndStone3,sndStone4),10,0)
    break;
	//金属
    case 3:audio_play_sound(choose(sndShieldHit1,sndShieldHit2),10,0)
    break;
	//木头
    case 4:audio_play_sound(choose(sndWood1,sndWood2,sndWood3,sndWood4),10,0)
    break;
	//皮革
    case 5:audio_play_sound(choose(sndLeatherHit1,sndLeatherHit2),10,0)
    break;
	//锐利
    case 6:audio_play_sound(choose(sndSlice1,sndSlice2),10,0)
    break;
	//火焰
    case 7:audio_play_sound(sndFire,10,0)
    break;
	//沙子
    case 8:audio_play_sound(choose(sndSandDig1,sndSandDig2,sndSandDig3,sndSandDig4,sndSandDig5),10,0)
    break;
	//屏障
    case 9: var sound = audio_play_sound(sndReflection,10,0);
		audio_sound_pitch(sound,random_range(0.75,1.5))
    break;
	//电击
    case 10:
		audio_play_sound(choose(sndZap1, sndZap2, sndZap3, sndZap4),10,0);
    break;
}
