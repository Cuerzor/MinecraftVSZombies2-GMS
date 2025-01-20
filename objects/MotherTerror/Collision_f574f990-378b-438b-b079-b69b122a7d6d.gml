event_inherited()
if (!dead and !other.dead and mode != 0 and other.party == party  and !isParasitized and isSpawnable and other.row = row and other.object_index != MotherTerror and other.object_index != ParasiteTerror and other.texture == 1){
    other.isParasitized = true;
    other.ParasiteHealth = -50;
    isSpawnable = false;
    spawntimer = 300
    audio_play_sound(sndParasitize,10,0)
}

