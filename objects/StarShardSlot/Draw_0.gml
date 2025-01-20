draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,image_blend,image_alpha)
if LevelMain.shard_count>0 and !instance_exists(Blindness) draw_sprite(sprStarShard,LevelMain.stage-1,x+16,y+16)

var a;
a=min(5,LevelMain.shard_count); 
for (var i=0;i<a;i+=1){
    if !instance_exists(Blindness) draw_sprite(sprStarShardPoint,0,x+37+i*14,y+12)
}

