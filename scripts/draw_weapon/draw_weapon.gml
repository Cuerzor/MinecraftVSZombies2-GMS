/// @param white_alpha
/// @param magenta_alpha

var xsc,ysc,imga,imgb,i,alp,walp,malp,f;

xsc = image_xscale;
ysc = image_yscale;
imga = image_angle;
imgb = image_blend;
alp = image_alpha;
walp = argument0;
malp = argument1;

shader_set_weapon(command, walp, malp, curtain_alpha);

f = sign(xsc)*sign(ysc);
    
if alp>0 {
        
    switch object_index{
        case Dispenser:
			#region 发射器
            draw_sprite_ext(sprPlankPillar,1,x,y,xsc,ysc,imga,imgb,alp);
            draw_sprite_ext(sprDispenserHead,0,x+headx*xsc,y,xsc,ysc,imga,imgb,alp);
			#endregion
			break;
        case MineTNT:
			#region 地雷TNT
            draw_sprite_part_ext(sprMineTNTBomb,0,2,0,64,Head-5,x-32*xsc,y+(32-Head)*ysc,xsc,ysc,imgb,alp)
            draw_sprite_ext(sprDirtGround,drt,x,y,xsc,ysc,imga,imgb,alp)
			#endregion
			break;
        case Impiston:
			#region 冲击活塞
            draw_sprite_ext(sprImpistonBody,0,x,y,xsc,ysc,imga,imgb,alp)
            var armNumber;
            for (armNumber = floor((arm_x - 14) div 36);armNumber > 0 ;armNumber -= 1){
                draw_sprite_ext(sprImpistonArm,0,x+(arm_x - armNumber*36)*xsc,y-4*ysc,xsc,ysc,imga,imgb,alp*hand_alpha);
            }
            if arm_x > 9 draw_sprite_ext(sprImpistonArm,0,x+arm_x*xsc,y-4*ysc,xsc,ysc,imga,imgb,alp*hand_alpha);
            draw_sprite_ext(sprImpistonCover,0,x,y,xsc,ysc,imga,imgb,alp)
            draw_sprite_ext(sprImpistonHand,0,x+hand_x*xsc,y+hand_y*xsc,xsc,ysc,hand_angle,imgb,alp*hand_alpha);
			#endregion
			break;
		case TNT: case GravitationBomb:
			#region TNT和重力炸弹
            draw_sprite_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp)
			#endregion
			break;
        case Silvenser:
			#region 银质发射器
            draw_sprite_ext(sprIronPillar,0,x,y,xsc,ysc,imga,imgb,alp)
            draw_sprite_ext(sprSilvenserHead,0,x+headx*xsc,y,xsc,ysc,imga,imgb,alp)
			#endregion
			break;
        case Magichest:
			#region 魔术箱
            draw_sprite_ext(sprMagichestBottom,0,x-30*xsc,y-8*ysc,xsc,ysc,imga,imgb,alp)
			shader_set_weapon(0, 0, 0, 0);
            draw_sprite_ext(sprMagicFlash,0,flash_x,flash_y,flash_xscale*flash_shake,flash_yscale*flash_shake,0,c_white,1)
            shader_set_weapon(command, walp, malp, curtain_alpha);
			draw_sprite_ext(sprLoms,0,x,y+loms_y*ysc,xsc,ysc,imga,imgb,alp)
            draw_sprite_ext(sprMagichestBottom,1,x-30*xsc,y-8*ysc,xsc,ysc,imga,imgb,alp)
            draw_sprite_ext(sprMagichestCover,cover_index,x-29*xsc,y+9*ysc,xsc,ysc,imga,imgb,alp)
			#endregion
			break;
        case Drivenser:
			#region 驱动发射器
            draw_sprite_ext(sprStonePillar,0,x,y,xsc,ysc,imga,imgb,alp)
			draw_sprite_ext(sprDrivenserPillarGroove,0,x + rotary_x(-6, 13, imga, xsc, ysc),y + rotary_y(-6, 13, imga, xsc, ysc),xsc,ysc,imga,imgb,alp)
			draw_sprite_ext(sprDrivenserLever,0,x + rotary_x(-6, 25 - lever_height, imga, xsc, ysc),y + rotary_y(-6, 25 - lever_height, imga, xsc, ysc),xsc,ysc,imga,imgb,alp)
            draw_sprite_ext(sprDispenserHead,0,x+headx*xsc,y,xsc,ysc,imga,imgb,alp)
            draw_sprite_ext(sprDrivenserGear,0,x+(headx-6)*xsc,y-4*ysc,xsc,ysc,gear,imgb,alp)
			#endregion
			break;
        case VortexHopper:
			#region 漩涡漏斗
            if height>0 
                draw_sprite_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp)
            else 
                draw_sprite_part_ext(sprite_index,-1,0,0,64,64+height,x-sprite_width/2,y-(sprite_height/2),xsc,ysc,imgb,alp)
			#endregion
			break;
        case Pistenser:
			#region 活塞发射器
            draw_sprite_ext(sprPistenserLowerPillar,0,x,y,xsc,ysc,imga,imgb,alp);
            for (i=0;i<=Length/16+1;i+=1){
                draw_sprite_ext(sprPistenserArm,0,x-3*xsc,y+(-Length+i*16-2)*ysc,xsc,ysc,imga,imgb,alp);
            }
            draw_sprite_ext(sprPistenserLowerPillar,1,x,y,xsc,ysc,imga,imgb,alp);
            draw_sprite_ext(sprPistenserUpperPillar,1,x,y-Length*ysc,xsc,ysc,imga,imgb,alp);
            draw_sprite_ext(sprPistenserHead,0,x+headx*xsc,y-Length*ysc,xsc,ysc,imga,imgb,alp);
            draw_sprite_ext(sprPistenserHoleOpen,HoleImg,x+(headx-7)*xsc,y-(Length+24)*ysc,xsc,ysc,imga,imgb,alp);
			#endregion
			break;
        case Totenser:
			#region 图腾发射器
            //if showSpear
            //draw_sprite_ext(sprSpear,0,x+(headx-10)*xsc,y-20*ysc,xsc,ysc,atlatl_angle,imgb,alp);
                
            draw_sprite_ext(sprTotenserHead,0,x+(headx-15)*xsc,y-18*ysc,xsc,ysc,imga,imgb,alp);
            for (i=0;i<=-pillar_y/10+1;i+=1){
                draw_sprite_ext(sprAtlatlPillar,0,x+(headx-5)*xsc,y+(pillar_y+i*10-2)*ysc,xsc,ysc,imga,imgb,alp);
            }
                
            draw_sprite_ext(sprAtlatlAxis,0,x+(headx-5)*xsc,y+pillar_y*ysc,xsc,ysc,imga + atlatl_angle*f,imgb,alp);
            draw_sprite_ext(sprAtlatlMain,0,x+(headx-5)*xsc,y+pillar_y*ysc,xsc,ysc,imga + atlatl_angle*f,imgb,alp);
            var atla,ax,ay;
            atla = imga + atlatl_angle*f
            ax = x+(headx-5)*xsc + rotary_x(-28,-7,atla,xsc,ysc)
            ay = y+pillar_y*ysc + rotary_y(-28,-7,atla,xsc,ysc)
                
                
            if showSpear {
                if spear_stage == 0{
                    ax += rotary_x(0,-5,imga + spear_angle*f,xsc,ysc)
                    ay += rotary_y(0,-5,imga + spear_angle*f,xsc,ysc)
                    draw_sprite_general(sprSpear,0,0,0,-pillar_y + 25,10,ax,ay,xsc,ysc,imga + spear_angle*f,imgb,imgb,imgb,imgb,alp)
                }else{
                    ax += rotary_x(48,0,imga + spear_angle*f,xsc,ysc)
                    ay += rotary_y(48,0,imga + spear_angle*f,xsc,ysc)
                    draw_sprite_ext(sprSpear,0,ax,ay,xsc,ysc,imga + spear_angle*f,imgb,alp);
                }
            }
            ax = x+(headx-5)*xsc + rotary_x(-18,0,atla,xsc,ysc)
            ay = y+pillar_y*ysc + rotary_y(-18,0,atla,xsc,ysc)
            draw_sprite_ext(sprAtlatlHandle,0,ax,ay,xsc,ysc,atla,imgb,alp);

            draw_sprite_ext(sprTotenserHole,0,x+(headx-5)*xsc,y+hole_y*ysc,xsc,ysc,imga,imgb,alp);
                
            draw_sprite_ext(sprTotenserBottom,1,x-15*xsc,y+1*ysc,xsc,ysc,imga,imgb,alp);
            draw_sprite_ext(sprTotenserHead,1,x+(headx-15)*xsc,y-18*ysc,xsc,ysc,imga,imgb,alp);
			#endregion
			break;
		case TeslaCoil:
			#region 磁暴线圈
			if use_shader == 1{
				shader_set(shdrElectric)
				draw_sprite_ext(sprite_index,atk_index,x,y,xsc,ysc,imga,imgb,alp);
				if !unable draw_sprite_ext(sprTeslaCoilElectricity,elec_index,x,y,xsc,ysc,imga,imgb,alp);
				shader_reset()
			}
            else {
				draw_sprite_ext(sprite_index,atk_index,x,y,xsc,ysc,imga,imgb,alp);
				if !unable draw_sprite_ext(sprTeslaCoilElectricity,elec_index,x,y,xsc,ysc,imga,imgb,alp);
			}
			#endregion
			break;
		case StoneFence:
			#region 石护罩
			if !instance_exists(protected){
				event_user(1)
					
			}else{
				if protected.depth>depth{
					event_user(0)
				}
			}
			event_user(0)
			#endregion
			break;
        case GoldenApple:
			#region 金苹果
            draw_sprite_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp);
            if bean and !unable {
                var halo_color,halo_alpha;
                halo_color = color_mix(imgb,make_color_hsv(halo_hue,255,255))
                halo_alpha = -4*sqr((halo_scale-1)-1.5)+1
                draw_sprite_ext(sprMagicHalo,0,x,y,xsc*(halo_scale-1),ysc*(halo_scale-1),imga,halo_color,alp*halo_alpha);
                halo_alpha = -4*sqr((halo_scale-0.5)-1.5)+1
                draw_sprite_ext(sprMagicHalo,0,x,y,xsc*(halo_scale-0.5),ysc*(halo_scale-0.5),imga,halo_color,alp*halo_alpha);
                halo_alpha = -4*sqr(halo_scale-1.5)+1
                draw_sprite_ext(sprMagicHalo,0,x,y,xsc*halo_scale,ysc*halo_scale,imga,halo_color,alp*halo_alpha);
			}
			#endregion
			break;
		case GiantBowl:
			#region 巨碗
            draw_sprite_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp);
			var center_x = x+rotary_x(0,-8,imga,xsc,ysc),
				center_y = y+rotary_y(0,-8,imga,xsc,ysc),
				distance = sin(dis_a)*8+24;
            for (var i =1;i<=store;i++){
				var ang = angle+360/(store)*i
                draw_sprite_ext(sprGiantBowlPoint,0,center_x+lengthdir_x(distance,ang),center_y+lengthdir_y(distance,ang)/2,xsc,ysc,imga,imgb,alp);
            }
			#endregion
			break;
		case Doublenser:
			#region 双头发射器
            draw_sprite_ext(sprPlankPillar,1,x,y,xsc,ysc,imga,imgb,alp);
            draw_sprite_ext(sprDoublenserHead,0,x + rotary_x(headx,0,imga,xsc,ysc),y + rotary_y(headx,0,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
			if (bean == 1){
				draw_sprite_ext(sprDoublenserLauncher,0,x + rotary_x(headx - 13,-17,imga,xsc,ysc),y + rotary_y(headx - 13,-17,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
			}
			#endregion
			break;
		case LightningOrb:
			#region 闪电之珠
            draw_sprite_ext(sprLightningOrbBall,0,x,y,xsc,ysc,imga,imgb,alp);
			if (!unable)
			{
				var inner_color = c_white,
					outer_color = c_aqua;
				if (bean)
				{
					inner_color = choose(c_white,c_aqua,c_yellow);
					do
					{
						outer_color = choose(c_white,c_aqua,c_yellow);
					}until (outer_color != inner_color)
				}
				draw_sprite_ext(sprLightningOrbInnerRing,white_lightning_index,x,y,xsc * white_ring_scale,ysc * white_ring_scale,imga,color_mix(imgb,inner_color),alp);
				draw_sprite_ext(sprLightningOrbOuterRing,lightning_index,x,y,xsc * ring_scale,ysc * ring_scale,imga,color_mix(imgb,outer_color),alp);
			}
			#endregion
			break;
		case HellFire:
			#region 地狱火
			var fire_spr = sprFire;
			if (cursed_fire) 
			{
				fire_spr = sprCursedFire;
			}
			if (!unable)
			{
				draw_sprite_ext(fire_spr,fire_image_index,x,y + rotary_x(0, -23,imga,xsc,ysc),xsc / 4 * 5,ysc * 2,imga,imgb,alp);
				draw_sprite_ext(fire_spr,fire_image_index,x + rotary_x(-12, 0,imga,xsc,ysc),y + rotary_x(0, -16,imga,xsc,ysc),xsc / 16 * 6,ysc * 2,imga,imgb,alp);
				draw_sprite_ext(fire_spr,fire_image_index,x + rotary_x(12, 0,imga,xsc,ysc),y + rotary_x(0, -16,imga,xsc,ysc),xsc / 16 * 6,ysc * 2,imga,imgb,alp);
			}
            draw_sprite_ext(sprHellFireStone,cursed_fire,x,y,xsc,ysc,imga,imgb,alp);
			if (!unable)
			{
					
				draw_sprite_ext(fire_spr,fire_image_index,x,y + rotary_y(0, -19,imga,xsc,ysc),xsc / 8 * 13,ysc * 2,imga,imgb,alp);
				draw_sprite_ext(fire_spr,fire_image_index,x,y + rotary_y(0, -16,imga,xsc,ysc),xsc * 2,ysc * 2,imga,imgb,alp);
			}
			#endregion
			break;
		case Snipenser:
			#region 狙击发射器
            draw_sprite_ext(sprStonePillar,1,x,y,xsc,ysc,imga,imgb,alp)
            draw_sprite_ext(sprSnipenserHead,img,x+headx*xsc,y+heady*ysc,xsc,ysc,imga,imgb,alp)
			#endregion
			break;
        case DiamondSpikes:
			#region 钻石尖刺
            var bottom_y;
            bottom_y=y+28*ysc
            draw_sprite_ext(sprDiamondSpikesBack,image_index,x,bottom_y-2*ysc,xsc,ysc,imga,imgb,alp);
            if HP > maxHP*2/3 
                draw_sprite_ext(sprDiamondSpikesBigSpike,image_index,x+rotary_x(19,-4,imga,xsc,ysc),bottom_y+rotary_y(19,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
            if HP > maxHP*1/3 
                draw_sprite_ext(sprDiamondSpikesBigSpike,image_index,x+rotary_x(0,-4,imga,xsc,ysc),bottom_y+rotary_y(0,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
            if HP > 0
                draw_sprite_ext(sprDiamondSpikesBigSpike,image_index,x+rotary_x(-16,-4,imga,xsc,ysc),bottom_y+rotary_y(-16,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
            draw_sprite_ext(sprDiamondSpikesFore,image_index,x,bottom_y+1*ysc,xsc,ysc,imga,imgb,alp);
			#endregion
			break;
        default:
			#region 默认
            draw_sprite_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp);
			#endregion
        break;
    }
}
	

shader_reset();

/*

/// @param white_alpha
/// @param magenta_alpha

var xsc,ysc,imga,imgb,i,alp,walp,malp,f;

xsc = image_xscale;
ysc = image_yscale;
imga = image_angle;
imgb = image_blend;
alp = image_alpha;
walp = argument0;
malp = argument1;
f = sign(xsc)*sign(ysc);
    
    if alp>0 {
        
        switch object_index{
            case Dispenser:
				#region 发射器
                draw_color_ext(sprPlankPillar,1,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
                draw_color_ext(sprDispenserHead,0,x+headx*xsc,y,xsc,ysc,imga,imgb,alp,walp,malp);
				#endregion
				break;
            case MineTNT:
				#region 地雷TNT
                draw_color_part_ext(sprMineTNTBomb,0,2,0,64,Head-5,x-32*xsc,y+(32-Head)*ysc,xsc,ysc,imgb,alp,walp,malp)
                draw_color_ext(sprDirtGround,drt,x,y,xsc,ysc,imga,imgb,alp,walp,malp)
				#endregion
				break;
            case Impiston:
				#region 冲击活塞
                draw_color_ext(sprImpistonBody,0,x,y,xsc,ysc,imga,imgb,alp,walp,malp)
                var armNumber;
                for (armNumber = floor((arm_x - 14) div 36);armNumber > 0 ;armNumber -= 1){
                    draw_color_ext(sprImpistonArm,0,x+(arm_x - armNumber*36)*xsc,y-4*ysc,xsc,ysc,imga,imgb,alp*hand_alpha,walp,malp);
                }
                if arm_x > 9 draw_color_ext(sprImpistonArm,0,x+arm_x*xsc,y-4*ysc,xsc,ysc,imga,imgb,alp*hand_alpha,walp*hand_alpha,malp*hand_alpha);
                draw_color_ext(sprImpistonCover,0,x,y,xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprImpistonHand,0,x+hand_x*xsc,y+hand_y*xsc,xsc,ysc,hand_angle,imgb,alp*hand_alpha,walp*hand_alpha,malp*hand_alpha)
				#endregion
				break;
			case TNT: case GravitationBomb:
				#region TNT和重力炸弹
                draw_color_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp,walp+(sin(degtorad(shinning_timer*18-90)))/2+0.5,malp)
				#endregion
				break;
            case Silvenser:
				#region 银质发射器
                draw_color_ext(sprIronPillar,0,x,y,xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprSilvenserHead,0,x+headx*xsc,y,xsc,ysc,imga,imgb,alp,walp,malp)
				#endregion
				break;
            case Magichest:
				#region 魔术箱
                draw_color_ext(sprMagichestBottom,0,x-30*xsc,y-8*ysc,xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprMagicFlash,0,flash_x,flash_y,flash_xscale*flash_shake,flash_yscale*flash_shake,0,c_white,1,0,0)
                draw_color_ext(sprLoms,0,x,y+loms_y*ysc,xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprMagichestBottom,1,x-30*xsc,y-8*ysc,xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprMagichestCover,cover_index,x-29*xsc,y+9*ysc,xsc,ysc,imga,imgb,alp,walp,malp)
				#endregion
				break;
            case Drivenser:
				#region 驱动发射器
                draw_color_ext(sprStonePillar,0,x,y,xsc,ysc,imga,imgb,alp,walp,malp)
				draw_color_ext(sprDrivenserPillarGroove,0,x + rotary_x(-6, 13, imga, xsc, ysc),y + rotary_y(-6, 13, imga, xsc, ysc),xsc,ysc,imga,imgb,alp,walp,malp)
				draw_color_ext(sprDrivenserLever,0,x + rotary_x(-6, 25 - lever_height, imga, xsc, ysc),y + rotary_y(-6, 25 - lever_height, imga, xsc, ysc),xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprDispenserHead,0,x+headx*xsc,y,xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprDrivenserGear,0,x+(headx-6)*xsc,y-4*ysc,xsc,ysc,gear,imgb,alp,walp,malp)
				#endregion
				break;
            case VortexHopper:
				#region 漩涡漏斗
                if height>0 
                    draw_color_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp)
                else 
                    draw_color_part_ext(sprite_index,-1,0,0,64,64+height,x-sprite_width/2,y-(sprite_height/2),xsc,ysc,imgb,alp,walp,malp)
				#endregion
				break;
            case Pistenser:
				#region 活塞发射器
                draw_color_ext(sprPistenserLowerPillar,0,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
                for (i=0;i<=Length/16+1;i+=1){
                    draw_color_ext(sprPistenserArm,0,x-3*xsc,y+(-Length+i*16-2)*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                }
                draw_color_ext(sprPistenserLowerPillar,1,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
                draw_color_ext(sprPistenserUpperPillar,1,x,y-Length*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                draw_color_ext(sprPistenserHead,0,x+headx*xsc,y-Length*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                draw_color_ext(sprPistenserHoleOpen,HoleImg,x+(headx-7)*xsc,y-(Length+24)*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
				#endregion
				break;
            case Totenser:
				#region 图腾发射器
                //if showSpear
                //draw_color_ext(sprSpear,0,x+(headx-10)*xsc,y-20*ysc,xsc,ysc,atlatl_angle,imgb,alp,walp,malp);
                
                draw_color_ext(sprTotenserHead,0,x+(headx-15)*xsc,y-18*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                for (i=0;i<=-pillar_y/10+1;i+=1){
                    draw_color_ext(sprAtlatlPillar,0,x+(headx-5)*xsc,y+(pillar_y+i*10-2)*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                }
                
                draw_color_ext(sprAtlatlAxis,0,x+(headx-5)*xsc,y+pillar_y*ysc,xsc,ysc,imga + atlatl_angle*f,imgb,alp,walp,malp);
                draw_color_ext(sprAtlatlMain,0,x+(headx-5)*xsc,y+pillar_y*ysc,xsc,ysc,imga + atlatl_angle*f,imgb,alp,walp,malp);
                var atla,ax,ay;
                atla = imga + atlatl_angle*f
                ax = x+(headx-5)*xsc + rotary_x(-28,-7,atla,xsc,ysc)
                ay = y+pillar_y*ysc + rotary_y(-28,-7,atla,xsc,ysc)
                
                
                if showSpear {
                    if spear_stage == 0{
                        ax += rotary_x(0,-5,imga + spear_angle*f,xsc,ysc)
                        ay += rotary_y(0,-5,imga + spear_angle*f,xsc,ysc)
                        draw_color_general(sprSpear,0,0,0,-pillar_y + 25,10,ax,ay,xsc,ysc,imga + spear_angle*f,imgb,alp,walp,malp)
                    }else{
                        ax += rotary_x(48,0,imga + spear_angle*f,xsc,ysc)
                        ay += rotary_y(48,0,imga + spear_angle*f,xsc,ysc)
                        draw_color_ext(sprSpear,0,ax,ay,xsc,ysc,imga + spear_angle*f,imgb,alp,walp,malp);
                    }
                }
                ax = x+(headx-5)*xsc + rotary_x(-18,0,atla,xsc,ysc)
                ay = y+pillar_y*ysc + rotary_y(-18,0,atla,xsc,ysc)
                draw_color_ext(sprAtlatlHandle,0,ax,ay,xsc,ysc,atla,imgb,alp,walp,malp);

                draw_color_ext(sprTotenserHole,0,x+(headx-5)*xsc,y+hole_y*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                
                draw_color_ext(sprTotenserBottom,1,x-15*xsc,y+1*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                draw_color_ext(sprTotenserHead,1,x+(headx-15)*xsc,y-18*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
				#endregion
				break;
			case TeslaCoil:
				#region 磁暴线圈
				if use_shader == 1{
					shader_set(shdrElectric)
					draw_color_ext(sprite_index,atk_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
					if !unable draw_color_ext(sprTeslaCoilElectricity,elec_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
					shader_reset()
				}
                else {
					draw_color_ext(sprite_index,atk_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
					if !unable draw_color_ext(sprTeslaCoilElectricity,elec_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
				}
				#endregion
				break;
			case StoneFence:
				#region 石护罩
				if !instance_exists(protected){
					event_user(1)
					
				}else{
					if protected.depth>depth{
						event_user(0)
					}
				}
				event_user(0)
				#endregion
				break;
            case GoldenApple:
				#region 金苹果
                draw_color_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
                if bean and !unable {
                    var halo_color,halo_alpha;
                    halo_color = color_mix(imgb,make_color_hsv(halo_hue,255,255))
                    halo_alpha = -4*sqr((halo_scale-1)-1.5)+1
                    draw_color_ext(sprMagicHalo,0,x,y,xsc*(halo_scale-1),ysc*(halo_scale-1),imga,halo_color,alp*halo_alpha,walp*halo_alpha,malp*halo_alpha);
                    halo_alpha = -4*sqr((halo_scale-0.5)-1.5)+1
                    draw_color_ext(sprMagicHalo,0,x,y,xsc*(halo_scale-0.5),ysc*(halo_scale-0.5),imga,halo_color,alp*halo_alpha,walp*halo_alpha,malp*halo_alpha);
                    halo_alpha = -4*sqr(halo_scale-1.5)+1
                    draw_color_ext(sprMagicHalo,0,x,y,xsc*halo_scale,ysc*halo_scale,imga,halo_color,alp*halo_alpha,walp*halo_alpha,malp*halo_alpha);
                }
				#endregion
				break;
			case GiantBowl:
				#region 巨碗
                draw_color_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
				var center_x = x+rotary_x(0,-8,imga,xsc,ysc),
					center_y = y+rotary_y(0,-8,imga,xsc,ysc),
					distance = sin(dis_a)*8+24;
                for (var i =1;i<=store;i++){
					var ang = angle+360/(store)*i
                    draw_color_ext(sprGiantBowlPoint,0,center_x+lengthdir_x(distance,ang),center_y+lengthdir_y(distance,ang)/2,xsc,ysc,imga,imgb,alp,walp,malp);
                }
				#endregion
				break;
			case Doublenser:
				#region 双头发射器
                draw_color_ext(sprPlankPillar,1,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
                draw_color_ext(sprDoublenserHead,0,x + rotary_x(headx,0,imga,xsc,ysc),y + rotary_y(headx,0,imga,xsc,ysc),xsc,ysc,imga,imgb,alp,walp,malp);
				if (bean == 1){
					draw_color_ext(sprDoublenserLauncher,0,x + rotary_x(headx - 13,-17,imga,xsc,ysc),y + rotary_y(headx - 13,-17,imga,xsc,ysc),xsc,ysc,imga,imgb,alp,walp,malp);
				}
				#endregion
				break;
			case LightningOrb:
				#region 闪电之珠
                draw_color_ext(sprLightningOrbBall,0,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
				if (!unable)
				{
					var inner_color = c_white,
						outer_color = c_aqua;
					if (bean)
					{
						inner_color = choose(c_white,c_aqua,c_yellow);
						do
						{
							outer_color = choose(c_white,c_aqua,c_yellow);
						}until (outer_color != inner_color)
					}
					draw_color_ext(sprLightningOrbInnerRing,white_lightning_index,x,y,xsc * white_ring_scale,ysc * white_ring_scale,imga,color_mix(imgb,inner_color),alp,walp,malp);
					draw_color_ext(sprLightningOrbOuterRing,lightning_index,x,y,xsc * ring_scale,ysc * ring_scale,imga,color_mix(imgb,outer_color),alp,walp,malp);
				}
				#endregion
				break;
			case HellFire:
				#region 地狱火
				var fire_spr = sprFire;
				if (cursed_fire) 
				{
					fire_spr = sprCursedFire;
				}
				if (!unable)
				{
					draw_color_ext(fire_spr,fire_image_index,x,y + rotary_x(0, -23,imga,xsc,ysc),xsc / 4 * 5,ysc * 2,imga,imgb,alp,walp,malp);
					draw_color_ext(fire_spr,fire_image_index,x + rotary_x(-12, 0,imga,xsc,ysc),y + rotary_x(0, -16,imga,xsc,ysc),xsc / 16 * 6,ysc * 2,imga,imgb,alp,walp,malp);
					draw_color_ext(fire_spr,fire_image_index,x + rotary_x(12, 0,imga,xsc,ysc),y + rotary_x(0, -16,imga,xsc,ysc),xsc / 16 * 6,ysc * 2,imga,imgb,alp,walp,malp);
				}
                draw_color_ext(sprHellFireStone,cursed_fire,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
				if (!unable)
				{
					
					draw_color_ext(fire_spr,fire_image_index,x,y + rotary_y(0, -19,imga,xsc,ysc),xsc / 8 * 13,ysc * 2,imga,imgb,alp,walp,malp);
					draw_color_ext(fire_spr,fire_image_index,x,y + rotary_y(0, -16,imga,xsc,ysc),xsc * 2,ysc * 2,imga,imgb,alp,walp,malp);
				}
				#endregion
				break;
			case Snipenser:
				#region 狙击发射器
                draw_color_ext(sprStonePillar,1,x,y,xsc,ysc,imga,imgb,alp,walp,malp)
                draw_color_ext(sprSnipenserHead,img,x+headx*xsc,y+heady*ysc,xsc,ysc,imga,imgb,alp,walp,malp)
				#endregion
				break;
            case DiamondSpikes:
				#region 钻石尖刺
                var bottom_y;
                bottom_y=y+28*ysc
                draw_color_ext(sprDiamondSpikesBack,image_index,x,bottom_y-2*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
                if HP > maxHP*2/3 
                    draw_color_ext(sprDiamondSpikesBigSpike,image_index,x+rotary_x(19,-4,imga,xsc,ysc),bottom_y+rotary_y(19,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp,walp,malp);
                if HP > maxHP*1/3 
                    draw_color_ext(sprDiamondSpikesBigSpike,image_index,x+rotary_x(0,-4,imga,xsc,ysc),bottom_y+rotary_y(0,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp,walp,malp);
                if HP > 0
                    draw_color_ext(sprDiamondSpikesBigSpike,image_index,x+rotary_x(-16,-4,imga,xsc,ysc),bottom_y+rotary_y(-16,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp,walp,malp);
                draw_color_ext(sprDiamondSpikesFore,image_index,x,bottom_y+1*ysc,xsc,ysc,imga,imgb,alp,walp,malp);
				#endregion
				break;
            default:
				#region 默认
                draw_color_ext(sprite_index,image_index,x,y,xsc,ysc,imga,imgb,alp,walp,malp);
				#endregion
            break;
        }
    }
	


