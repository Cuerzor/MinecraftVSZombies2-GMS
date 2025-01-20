/// @param place
/// @param time
/// @param order


with Character{
if talking == 0{
	order = argument2
    var plc,tm;
    plc = argument0
    tm = argument1
    if villager
        character_create(0,villager-1,villager_position)
    if orant 
        character_create(1,orant-1,orant_position)
    if doremy 
        character_create(2,doremy-1,doremy_position)
    if tokiko 
        character_create(3,tokiko-1,tokiko_position)
    if raiko 
        character_create(4,raiko-1,raiko_position)
    if wakasagihime 
        character_create(5,wakasagihime-1,wakasagihime_position)
    if cuerzor 
        character_create(6,cuerzor-1,cuerzor_position)
    if sekibanki 
        character_create(7,sekibanki-1,sekibanki_position)
	if seija
        character_create(8,seija-1,seija_position)
	if kagerou
        character_create(9,kagerou-1,kagerou_position)
	if nazrin
        character_create(10,nazrin-1,nazrin_position)
	if shou
        character_create(11,shou-1,shou_position)
	if miko
        character_create(12,miko-1,miko_position)
	if futo
        character_create(13,futo-1,futo_position)
	if toziko
        character_create(14,toziko-1,toziko_position)
	if seiga
        character_create(15,seiga-1,seiga_position)
	if marisa
        character_create(16,marisa-1,marisa_position)
	if seiga_without_chisel
        character_create(CharacterType.SeigaWithoutChisel,seiga_without_chisel-1,seiga_without_chisel_position)
    talking = 1
	place = plc
	time = tm
	alarm[0]=15
}
}
character_init()
