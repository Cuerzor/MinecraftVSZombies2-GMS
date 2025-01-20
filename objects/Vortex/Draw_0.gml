//var left,right,top,bottom,width,height//,sprleft,sprtop;

if (LevelMain.stage == 2){
    right = min(x+120*image_xscale,912)
    bottom = min(y+120*image_yscale,480)
    
    left = max(x-120*image_xscale,592)
    top = max(y-120*image_yscale,170)
    
    
    
    
    if image_xscale == 0 or image_yscale == 0{
        width = 0
        height = 0
        
        sprleft=0
        sprtop=0
    }else{
        width = min(912-left,(right - left))/image_xscale
        height = min(480-top,(bottom - top))/image_yscale
        
        sprleft=max(0,(left-(x-120*image_xscale))/image_xscale)
        sprtop=max(0,(top-(y-120*image_yscale))/image_yscale)
    }
}
draw_surface_part_ext(VortexSurface,sprleft,sprtop,width,height,left,top,image_xscale,image_yscale,image_blend,1)

