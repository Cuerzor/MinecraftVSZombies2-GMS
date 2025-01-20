if !stop and !SoldOut{
    Goods.stop=1
    Button.stop=1
    dia=instance_create_depth(272,236,-1010,Dialog)
    dia.type=9
    dia.goods=type
    dia.price=price
    if global.Money<price {
        dia.type=8
        audio_play_sound(sndBuzzer,10,0)
    }
    dia.obj=id
}

