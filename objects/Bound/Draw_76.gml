/// @description

// Inherit the parent event
event_inherited();

bound_sur = sur_create(bound_sur,240,152);

if instance_exists(obj){
	x = obj.x
	z = obj.z
	height = obj.height
	sprite_index = obj.sprite_index
	mask_index = obj.mask_index
	var ox,oy,sur1;
	sur1 = surface_create(240,152)
	ox = 120
	oy = 120

	surface_set_target(sur1){
		draw_clear(c_black)
		gpu_set_blendmode(bm_subtract)
			
		if surface_exists(obj.weapon_surface) {
			shader_set(shdrOpaque)
			draw_surface_ext(obj.weapon_surface,0,0,1,1,0,c_black,obj.image_alpha)
			shader_reset()
		}
		gpu_set_blendmode(bm_normal)
	}surface_reset_target()

	surface_set_target(bound_sur){
		draw_clear_alpha(c_black,0)
		
		shader_set_enemy(hurt_alpha, 0, frozen_alpha, charm_alpha);
		
		for (var i=winding_height; i>=0;i--){
			var len;
			len = winding_length
			if i<winding_height len = 240
				
				
				
			if (i mod 2 == 0){
				for(var j=0;j<= len div 60;j++){
					draw_sprite_part_ext(sprBoundTexture,0,0,0,min(60,len-j*60),13,j*60,139-12*i,1,1,image_blend,image_alpha)
				}
			}else {
				for(var j=0;j<= (len+15) div 60;j++){
					draw_sprite_part_ext(sprBoundTexture,0,0,0,min(60,len-j*60),13,j*60-15,139-12*i,1,1,image_blend,image_alpha)
				}
			}
				
			for(var j=0;j<= (oblique_length[0]) div 60;j++){
				draw_sprite_general(sprBoundTexture,0,0,0,min(60,oblique_length[0]-j*60),13,48+lengthdir_x(60*j,30),152+lengthdir_y(60*j,30),1,1,30,image_blend,image_blend,image_blend,image_blend,image_alpha)
			}
				
			for(var j=0;j<= (oblique_length[1]) div 60;j++){
				draw_sprite_general(sprBoundTexture,0,0,0,min(60,oblique_length[1]-j*60),13,0+lengthdir_x(60*j,-45),-9.19+lengthdir_y(60*j,-45),1,1,-45,image_blend,image_blend,image_blend,image_blend,image_alpha)
			}
		}
			
			
		gpu_set_blendmode(bm_subtract)
		draw_surface(sur1,0,0)
		gpu_set_blendmode(bm_normal)
		
		shader_reset();
		
	}surface_reset_target()
			
	surface_free(sur1);
}