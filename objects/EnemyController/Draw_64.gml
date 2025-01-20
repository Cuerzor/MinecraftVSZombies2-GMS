/// @description 绘制传送门
// 你可以在此编辑器中写入代码


if LevelMain.portal=2 or LevelMain.transition == 2 {
	gpu_set_texfilter(false);
	draw_sprite_ext(sprPortal,-1,0,0,40,30,0,-1,LevelMain.warp_alpha)
	gpu_set_texfilter(global.Texfilter);
}
if LevelMain.snow_screen{
	var uvU = shader_get_uniform(shdrSnowscreen,"uv");
	var seedU = shader_get_uniform(shdrSnowscreen,"seed");
	shader_set(shdrSnowscreen)
		shader_set_uniform_f(uvU,800,600)
		shader_set_uniform_f(seedU,random_range(0,1.25));
		draw_surface(application_surface,0,0)
	shader_reset()
	
    if nightmare_timer <= 3{
        draw_sprite(sprSlenderMan,0,0,0)
    }
}