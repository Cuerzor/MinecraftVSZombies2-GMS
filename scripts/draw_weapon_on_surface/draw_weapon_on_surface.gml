/// @param white_alpha
/// @param magenta_alpha

surface_set_target(weapon_surface)
	draw_clear_alpha(c_white,0)

var ox,oy,xsc,ysc,imga,imgb,i,alp,walp,malp,r;

ox = 120
oy = 120
xsc = image_xscale;
ysc = image_yscale;
imga = image_angle;
imgb = image_blend;
alp = image_alpha;
walp = argument0;
malp = argument1;
if sign(xsc)==sign(ysc){
	r= 1
}else{
	r = -1
}
    
    if alp>0 {
        
        switch object_index{
            case Dispenser:
				#region 发射器
                draw_sprite_ext(sprPlankPillar,1,ox,oy,xsc,ysc,imga,imgb,alp);
                draw_sprite_ext(sprDispenserHead,0,ox+headx*xsc,oy,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
            case MineTNT:
				#region 地雷TNT
                draw_sprite_part_ext(sprMineTNTBomb,0,2,0,64,Head-5,ox-32*xsc,oy+(32-Head)*ysc,xsc,ysc,imgb,alp)
                draw_sprite_ext(sprDirtGround,drt,ox,oy,xsc,ysc,imga,imgb,alp)
				#endregion
				break;
            case Impiston:
				#region 冲击活塞
                draw_sprite_ext(sprImpistonBody,0,ox,oy,xsc,ysc,imga,imgb,alp)
                var armNumber;
                for (armNumber = floor((arm_x - 14) div 36);armNumber > 0 ;armNumber -= 1){
                    draw_sprite_ext(sprImpistonArm,0,ox+(arm_x - armNumber*36)*xsc,oy-4*ysc,xsc,ysc,imga,imgb,alp*hand_alpha);
                }
                if arm_x > 9 draw_sprite_ext(sprImpistonArm,0,ox+arm_x*xsc,oy-4*ysc,xsc,ysc,imga,imgb,alp*hand_alpha);
                draw_sprite_ext(sprImpistonCover,0,ox,oy,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprImpistonHand,0,ox+hand_x*xsc,oy+hand_y*xsc,xsc,ysc,hand_angle,imgb,alp*hand_alpha)
				#endregion
				break;
            case Silvenser:
				#region 银质发射器
                draw_sprite_ext(sprIronPillar,0,ox,oy,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprSilvenserHead,0,ox+headx*xsc,oy,xsc,ysc,imga,imgb,alp)
				#endregion
				break;
            case Magichest:
				#region 魔术箱
                draw_sprite_ext(sprMagichestBottom,0,ox-30*xsc,oy-8*ysc,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprMagicFlash,0,flash_x,flash_y,flash_xscale*flash_shake,flash_yscale*flash_shake,0,c_white,1)
                draw_sprite_ext(sprLoms,0,ox,oy+loms_y*ysc,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprMagichestBottom,1,ox-30*xsc,oy-8*ysc,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprMagichestCover,cover_index,ox-29*xsc,oy+9*ysc,xsc,ysc,imga,imgb,alp)
				#endregion
				break;
            case Drivenser:
				#region 驱动发射器
                draw_sprite_ext(sprStonePillar,0,ox,oy,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprDispenserHead,0,ox+headx*xsc,oy,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprDrivenserGear,0,ox+(headx-6)*xsc,oy-4*ysc,xsc,ysc,gear,imgb,alp)
				#endregion
				break;
            case VortexHopper:
				#region 漩涡漏斗
                if height>0 
                    draw_sprite_ext(sprite_index,image_index,ox,oy,xsc,ysc,imga,imgb,alp)
                else 
                    draw_sprite_part_ext(sprite_index,-1,0,0,64,64+height,ox-sprite_width/2,oy-(sprite_height/2),xsc,ysc,imgb,alp)
				#endregion
				break;
            case Pistenser:
				#region 活塞发射器
                draw_sprite_ext(sprPistenserLowerPillar,0,ox,oy,xsc,ysc,imga,imgb,alp);
                for (i=0;i<=Length/16+1;i+=1){
                    draw_sprite_ext(sprPistenserArm,0,ox-3*xsc,oy+(-Length+i*16-2)*ysc,xsc,ysc,imga,imgb,alp);
                }
                draw_sprite_ext(sprPistenserLowerPillar,1,ox,oy,xsc,ysc,imga,imgb,alp);
                draw_sprite_ext(sprPistenserUpperPillar,1,ox,oy-Length*ysc,xsc,ysc,imga,imgb,alp);
                draw_sprite_ext(sprPistenserHead,0,ox+headx*xsc,oy-Length*ysc,xsc,ysc,imga,imgb,alp);
                draw_sprite_ext(sprPistenserHoleOpen,HoleImg,ox+(headx-7)*xsc,oy-(Length+24)*ysc,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
            case Totenser:
				#region 图腾发射器
                //if showSpear
                //draw_sprite_ext(sprSpear,0,ox+(headx-10)*xsc,oy-20*ysc,xsc,ysc,atlatl_angle,imgb,alp);
                
                draw_sprite_ext(sprTotenserHead,0,ox+(headx-15)*xsc,oy-18*ysc,xsc,ysc,imga,imgb,alp);
                for (i=0;i<=-pillar_y/10+1;i+=1){
                    draw_sprite_ext(sprAtlatlPillar,0,ox+(headx-5)*xsc,oy+(pillar_y+i*10-2)*ysc,xsc,ysc,imga,imgb,alp);
                }
                
                draw_sprite_ext(sprAtlatlAxis,0,ox+(headx-5)*xsc,oy+pillar_y*ysc,xsc,ysc,imga + atlatl_angle*r,imgb,alp);
                draw_sprite_ext(sprAtlatlMain,0,ox+(headx-5)*xsc,oy+pillar_y*ysc,xsc,ysc,imga + atlatl_angle*r,imgb,alp);
                var atla,ax,ay;
                atla = imga + atlatl_angle*r
                ax = ox+(headx-5)*xsc + rotary_x(-28,-7,atla,xsc,ysc)
                ay = oy+pillar_y*ysc + rotary_y(-28,-7,atla,xsc,ysc)
                
                
                if showSpear {
                    if spear_stage == 0{
                        ax += rotary_x(0,-5,imga + spear_angle*r,xsc,ysc)
                        ay += rotary_y(0,-5,imga + spear_angle*r,xsc,ysc)
                        draw_sprite_general(sprSpear,0,0,0,-pillar_y + 25,10,ax,ay,xsc,ysc,imga + spear_angle*r,imgb,imgb,imgb,imgb,alp)
                    }else{
                        ax += rotary_x(48,0,imga + spear_angle*r,xsc,ysc)
                        ay += rotary_y(48,0,imga + spear_angle*r,xsc,ysc)
                        draw_sprite_ext(sprSpear,0,ax,ay,xsc,ysc,imga + spear_angle*r,imgb,alp);
                    }
                }
                ax = ox+(headx-5)*xsc + rotary_x(-18,0,atla,xsc,ysc)
                ay = oy+pillar_y*ysc + rotary_y(-18,0,atla,xsc,ysc)
                draw_sprite_ext(sprAtlatlHandle,0,ax,ay,xsc,ysc,atla,imgb,alp);

                draw_sprite_ext(sprTotenserHole,0,ox+(headx-5)*xsc,oy+hole_y*ysc,xsc,ysc,imga,imgb,alp);
                
                draw_sprite_ext(sprTotenserBottom,1,ox-15*xsc,oy+1*ysc,xsc,ysc,imga,imgb,alp);
                draw_sprite_ext(sprTotenserHead,1,ox+(headx-15)*xsc,oy-18*ysc,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
			case Doublenser:
				#region 双头发射器
                draw_sprite_ext(sprPlankPillar,1,ox,oy,xsc,ysc,imga,imgb,alp);
                draw_sprite_ext(sprDoublenserHead,0,ox+headx*xsc,oy,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
			case LightningOrb:
				#region 闪电之珠
                draw_sprite_ext(sprLightningOrbBall,0,ox,oy,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
			case HellFire:
				#region 地狱火
                draw_sprite_ext(sprHellFireStone,0,ox,oy,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
            case Snipenser:
				#region 狙击发射器
                draw_sprite_ext(sprStonePillar,1,ox,oy,xsc,ysc,imga,imgb,alp)
                draw_sprite_ext(sprSnipenserHead,img,ox+headx*xsc,oy+heady*ysc,xsc,ysc,imga,imgb,alp)
				#endregion
				break;
            case DiamondSpikes:
				#region 钻石尖刺
                var bottom_y;
                bottom_y=oy+28*ysc
                draw_sprite_ext(sprDiamondSpikesBack,image_index,ox,bottom_y-2*ysc,xsc,ysc,imga,imgb,alp);
                if HP > maxHP*2/3 
                    draw_sprite_ext(sprDiamondSpikesBigSpike,image_index,ox+rotary_x(19,-4,imga,xsc,ysc),bottom_y+rotary_y(19,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
                if HP > maxHP*1/3 
                    draw_sprite_ext(sprDiamondSpikesBigSpike,image_index,ox+rotary_x(0,-4,imga,xsc,ysc),bottom_y+rotary_y(0,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
                if HP > 0
                    draw_sprite_ext(sprDiamondSpikesBigSpike,image_index,ox+rotary_x(-16,-4,imga,xsc,ysc),bottom_y+rotary_y(-16,-4,imga,xsc,ysc),xsc,ysc,imga,imgb,alp);
                draw_sprite_ext(sprDiamondSpikesFore,image_index,ox,bottom_y+1*ysc,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
            default:
				#region 默认
                draw_sprite_ext(sprite_index,image_index,ox,oy,xsc,ysc,imga,imgb,alp);
				#endregion
				break;
        }
    }
    
	surface_reset_target()
