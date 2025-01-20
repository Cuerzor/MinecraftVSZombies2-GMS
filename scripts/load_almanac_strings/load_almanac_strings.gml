var tag,read,basicPath,path,file,newstr;

tag = "";
read = "";
basicPath = "";
path="";
file=0;
newstr="";

basicPath = working_directory+"texts\\Simplified Chinese\\"

path= basicPath + "Almanac.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
            newstr=string_replace_all(newstr,"\n","\\n")
            newstr+="\n"
            switch (tag){
			
                case "[DISPENSER]":WeaponName[1] += newstr;break;
                case "[FURNACE]":WeaponName[2] += newstr;break;
                case "[OBSIDIAN]":WeaponName[3] += newstr;break;
                case "[MINE_TNT]":WeaponName[4] += newstr;break;
				
                case "[SMALL_DISPENSER]":WeaponName[5] += newstr;break;
                case "[MOONLIGHT_SENSOR]":WeaponName[6] += newstr;break;
                case "[GLOWSTONE]":WeaponName[7] += newstr;break;
                case "[IMPISTON]":WeaponName[8] += newstr;break;
                case "[TNT]":WeaponName[9] += newstr;break;
                case "[SOUL_FORGE]":WeaponName[10] += newstr;break;
                case "[SILVENSER]":WeaponName[11] += newstr;break;
                case "[MAGICHEST]":WeaponName[12] += newstr;break;
				
                case "[LILY_PAD]":WeaponName[13] += newstr;break;
                case "[DRIVENSER]":WeaponName[14] += newstr;break;
                case "[GRAVITY_BLOCK]":WeaponName[15] += newstr;break;
                case "[VORTEX_HOPPER]":WeaponName[16] += newstr;break;
                case "[PISTENSER]":WeaponName[17] += newstr;break;
                case "[TOTENSER]":WeaponName[18] += newstr;break;
                case "[DREAM_CRYSTAL]":WeaponName[19] += newstr;break;
                case "[DREAM_SILK]":WeaponName[20] += newstr;break;
				
                case "[WOODEN_DROPPER]":WeaponName[21] += newstr;break;
                case "[SPIKE_BLOCK]":WeaponName[22] += newstr;break;
                case "[STONE_DROPPER]":WeaponName[23] += newstr;break;
                case "[THUNDER_DRUM]":WeaponName[24] += newstr;break;
                case "[GOLDEN_APPLE]":WeaponName[25] += newstr;break;
				case "[TESLA_COIL]":WeaponName[26] += newstr;break;
				case "[STONE_FENCE]":WeaponName[27] += newstr;break;
				case "[GIANT_BOWL]":WeaponName[28] += newstr;break;
				
				case "[NOTE_BLOCK]":WeaponName[29] += newstr;break;
				case "[GRAVITATION_BOMB]":WeaponName[30] += newstr;break;
				case "[DOUBLENSER]":WeaponName[31] += newstr;break;
				case "[DEVOURER]":WeaponName[32] += newstr;break;
				case "[NECROTOMBSTONE]":WeaponName[33] += newstr;break;
				case "[LIGHTNING_ORB]":WeaponName[WeaponType.LightningOrb] += newstr;break;
				case "[HELL_FIRE]":WeaponName[WeaponType.HellFire] += newstr;break;
				case "[DESIRE_POT]":WeaponName[WeaponType.DesirePot] += newstr;break;
				
                case "[SNIPENSER]":WeaponName[101] += newstr;break;
                case "[ANTI_GRAVITY_BLOCK]":WeaponName[102] += newstr;break;
                case "[GOLDEN_DROPPER]":WeaponName[103] += newstr;break;
                case "[DIAMOND_SPIKES]":WeaponName[115] += newstr;break;
				
				case "[COMMAND_BLOCK]":WeaponName[WeaponType.CommandBlock] += newstr;break;
				case "[ANVIL]":WeaponName[WeaponType.Anvil] += newstr;break;
                
                case "[PEARL_RETURN]":strPearlReturn  += newstr;break;
                case "[LENGTHEN_PLATE]":strLengthenBoard += newstr;break;
                case "[BUY_PEARL]":strBuyPearl += newstr;break;
				
				


                case "[DISPENSER_TOOLTIP]":WeaponTooltip[1] += newstr;break;
                case "[FURNACE_TOOLTIP]":WeaponTooltip[2] += newstr;break;
                case "[OBSIDIAN_TOOLTIP]":WeaponTooltip[3] += newstr;break;
                case "[MINE_TNT_TOOLTIP]":WeaponTooltip[4] += newstr;break;
				
                case "[SMALL_DISPENSER_TOOLTIP]":WeaponTooltip[5] += newstr;break;
                case "[MOONLIGHT_SENSOR_TOOLTIP]":WeaponTooltip[6] += newstr;break;
                case "[GLOWSTONE_TOOLTIP]":WeaponTooltip[7] += newstr;break;
                case "[IMPISTON_TOOLTIP]":WeaponTooltip[8] += newstr;break;
                case "[TNT_TOOLTIP]":WeaponTooltip[9] += newstr;break;
                case "[SOUL_FORGE_TOOLTIP]":WeaponTooltip[10] += newstr;break;
                case "[SILVENSER_TOOLTIP]":WeaponTooltip[11] += newstr;break;
                case "[MAGICHEST_TOOLTIP]":WeaponTooltip[12] += newstr;break;
				
                case "[LILY_PAD_TOOLTIP]":WeaponTooltip[13] += newstr;break;
                case "[DRIVENSER_TOOLTIP]":WeaponTooltip[14] += newstr;break;
                case "[GRAVITY_BLOCK_TOOLTIP]":WeaponTooltip[15] += newstr;break;
                case "[VORTEX_HOPPER_TOOLTIP]":WeaponTooltip[16] += newstr;break;
                case "[PISTENSER_TOOLTIP]":WeaponTooltip[17] += newstr;break;
                case "[TOTENSER_TOOLTIP]":WeaponTooltip[18] += newstr;break;
                case "[DREAM_CRYSTAL_TOOLTIP]":WeaponTooltip[19] += newstr;break;
                case "[DREAM_SILK_TOOLTIP]":WeaponTooltip[20] += newstr;break;
				
                case "[WOODEN_DROPPER_TOOLTIP]":WeaponTooltip[21] += newstr;break;
                case "[SPIKE_BLOCK_TOOLTIP]":WeaponTooltip[22] += newstr;break;
                case "[STONE_DROPPER_TOOLTIP]":WeaponTooltip[23] += newstr;break;
                case "[THUNDER_DRUM_TOOLTIP]":WeaponTooltip[24] += newstr;break;
                case "[GOLDEN_APPLE_TOOLTIP]":WeaponTooltip[25] += newstr;break;
				case "[TESLA_COIL_TOOLTIP]":WeaponTooltip[26] += newstr;break;
				case "[STONE_FENCE_TOOLTIP]":WeaponTooltip[27] += newstr;break;
				case "[GIANT_BOWL_TOOLTIP]":WeaponTooltip[28] += newstr;break;
				
				case "[NOTE_BLOCK_TOOLTIP]":WeaponTooltip[29] += newstr;break;
				case "[GRAVITATION_BOMB_TOOLTIP]":WeaponTooltip[30] += newstr;break;
				case "[DOUBLENSER_TOOLTIP]":WeaponTooltip[31] += newstr;break;
				case "[DEVOURER_TOOLTIP]":WeaponTooltip[32] += newstr;break;
				case "[NECROTOMBSTONE_TOOLTIP]":WeaponTooltip[33] += newstr;break;
				case "[LIGHTNING_ORB_TOOLTIP]":WeaponTooltip[WeaponType.LightningOrb] += newstr;break;
				case "[HELL_FIRE_TOOLTIP]":WeaponTooltip[WeaponType.HellFire] += newstr;break;
				case "[DESIRE_POT_TOOLTIP]":WeaponTooltip[WeaponType.DesirePot] += newstr;break;
				
                case "[SNIPENSER_TOOLTIP]":WeaponTooltip[101] += newstr;break;
				case "[ANTI_GRAVITY_BLOCK_TOOLTIP]":WeaponTooltip[102] += newstr;break;
                case "[GOLDEN_DROPPER_TOOLTIP]":WeaponTooltip[103] += newstr;break;
                case "[DIAMOND_SPIKES_TOOLTIP]":WeaponTooltip[115] += newstr;break;
				
				case "[COMMAND_BLOCK_TOOLTIP]":WeaponTooltip[WeaponType.CommandBlock] += newstr;break;
				case "[ANVIL_TOOLTIP]":WeaponTooltip[WeaponType.Anvil] += newstr;break;
                
                case "[PEARL_RETURN_TOOLTIP]":strPearlReturnTooltip  += newstr;break;
                case "[LENGTHEN_PLATE_TOOLTIP]":strLengthenBoardTooltip += newstr;break;
                case "[BUY_PEARL_TOOLTIP]":strBuyPearlTooltip += newstr;break;


                case "[DISPENSER_DESCRIPTION]":WeaponDescription[1] += newstr;break;
                case "[FURNACE_DESCRIPTION]":WeaponDescription[2] += newstr;break;
                case "[OBSIDIAN_DESCRIPTION]":WeaponDescription[3] += newstr;break;
                case "[MINE_TNT_DESCRIPTION]":WeaponDescription[4] += newstr;break;
				
                case "[SMALL_DISPENSER_DESCRIPTION]":WeaponDescription[5] += newstr;break;
                case "[MOONLIGHT_SENSOR_DESCRIPTION]":WeaponDescription[6] += newstr;break;
                case "[GLOWSTONE_DESCRIPTION]":WeaponDescription[7] += newstr;break;
                case "[IMPISTON_DESCRIPTION]":WeaponDescription[8] += newstr;break;
                case "[TNT_DESCRIPTION]":WeaponDescription[9] += newstr;break;
                case "[SOUL_FORGE_DESCRIPTION]":WeaponDescription[10] += newstr;break;
                case "[SILVENSER_DESCRIPTION]":WeaponDescription[11] += newstr;break;
                case "[MAGICHEST_DESCRIPTION]":WeaponDescription[12] += newstr;break;
				
                case "[LILY_PAD_DESCRIPTION]":WeaponDescription[13] += newstr;break;
                case "[DRIVENSER_DESCRIPTION]":WeaponDescription[14] += newstr;break;
                case "[GRAVITY_BLOCK_DESCRIPTION]":WeaponDescription[15] += newstr;break;
                case "[VORTEX_HOPPER_DESCRIPTION]":WeaponDescription[16] += newstr;break;
                case "[PISTENSER_DESCRIPTION]":WeaponDescription[17] += newstr;break;
                case "[TOTENSER_DESCRIPTION]":WeaponDescription[18] += newstr;break;
                case "[DREAM_CRYSTAL_DESCRIPTION]":WeaponDescription[19] += newstr;break;
                case "[DREAM_SILK_DESCRIPTION]":WeaponDescription[20] += newstr;break;
				
                case "[WOODEN_DROPPER_DESCRIPTION]":WeaponDescription[21] += newstr;break;
                case "[SPIKE_BLOCK_DESCRIPTION]":WeaponDescription[22] += newstr;break;
                case "[STONE_DROPPER_DESCRIPTION]":WeaponDescription[23] += newstr;break;
                case "[THUNDER_DRUM_DESCRIPTION]":WeaponDescription[24] += newstr;break;
                case "[GOLDEN_APPLE_DESCRIPTION]":WeaponDescription[25] += newstr;break;
				case "[TESLA_COIL_DESCRIPTION]":WeaponDescription[26] += newstr;break;
				case "[STONE_FENCE_DESCRIPTION]":WeaponDescription[27] += newstr;break;
				case "[GIANT_BOWL_DESCRIPTION]":WeaponDescription[28] += newstr;break;
				
				case "[NOTE_BLOCK_DESCRIPTION]":WeaponDescription[29] += newstr;break;
				case "[GRAVITATION_BOMB_DESCRIPTION]":WeaponDescription[30] += newstr;break;
				case "[DOUBLENSER_DESCRIPTION]":WeaponDescription[31] += newstr;break;
				case "[DEVOURER_DESCRIPTION]":WeaponDescription[32] += newstr;break;
				case "[NECROTOMBSTONE_DESCRIPTION]":WeaponDescription[33] += newstr;break;
				case "[LIGHTNING_ORB_DESCRIPTION]":WeaponDescription[WeaponType.LightningOrb] += newstr;break;
				case "[HELL_FIRE_DESCRIPTION]":WeaponDescription[WeaponType.HellFire] += newstr;break;
				case "[DESIRE_POT_DESCRIPTION]":WeaponDescription[WeaponType.DesirePot] += newstr;break;
				
                case "[SNIPENSER_DESCRIPTION]":WeaponDescription[101] += newstr;break;
                case "[ANTI_GRAVITY_BLOCK_DESCRIPTION]":WeaponDescription[102] += newstr;break;
                case "[GOLDEN_DROPPER_DESCRIPTION]":WeaponDescription[103] += newstr;break;
                case "[DIAMOND_SPIKES_DESCRIPTION]":WeaponDescription[115] += newstr;break;

				case "[COMMAND_BLOCK_DESCRIPTION]":WeaponDescription[WeaponType.CommandBlock] += newstr;break;
				case "[ANVIL_DESCRIPTION]":WeaponDescription[WeaponType.Anvil] += newstr;break;

                case "[ZOMBIE]":ZombieName[01] += newstr;break;
                case "[LEATHER_HAT_ZOMBIE]":ZombieName[02] += newstr;break;
                case "[IRON_HELMETED_ZOMBIE]":ZombieName[03] += newstr;break;
                case "[FLAG_ZOMBIE]":ZombieName[04] += newstr;break;
                case "[SKELETON]":ZombieName[05] += newstr;break;
                case "[GHOST]":ZombieName[06] += newstr;break;
                case "[GARGOYLE]":ZombieName[07] += newstr;break;
                case "[MUMMY]":ZombieName[08] += newstr;break;
                case "[WEREWOLF]":ZombieName[09] += newstr;break;
                case "[SPIDER]":ZombieName[10] += newstr;break;
                case "[CAVE_SPIDER]":ZombieName[11] += newstr;break;
                case "[GHAST]":ZombieName[12] += newstr;break;
                case "[MOTHER_TERROR]":ZombieName[13] += newstr;break;
                case "[PARASITE_TERROR]":ZombieName[14] += newstr;break;
                case "[REVERSER]":ZombieName[15] += newstr;break;
                case "[BERSERKER]":ZombieName[16] += newstr;break;
                case "[DULLAHAN]":ZombieName[17] += newstr;break;
                case "[HELL_CHARIOT]":ZombieName[18] += newstr;break;
                case "[ANUBISAND]":ZombieName[19] += newstr;break;
				case "[REFLECTION_BARRIER_ZOMBIE]":ZombieName[20] += newstr;break;
                case "[SPELL_ZOMBIE]":ZombieName[21] += newstr;break;
                case "[WICKED_HERMIT_ZOMBIE]":ZombieName[22] += newstr;break;
                case "[SHIKAISEN_ZOMBIE]":ZombieName[23] += newstr;break;
                case "[EMPEROR_ZOMBIE]":ZombieName[24] += newstr;break;
				
				
				case "[MUTANT_ZOMBIE]":ZombieName[EnemyType.MutantZombie] += newstr;break;
                
                case "[SKELETON_HORSE]":ZombieName[66] += newstr;break;
                
                case "[ZOMBIE_DESCRIPTION]":ZombieDescription[01] += newstr;break;
                case "[LEATHER_HAT_ZOMBIE_DESCRIPTION]":ZombieDescription[02] += newstr;break;
                case "[IRON_HELMETED_ZOMBIE_DESCRIPTION]":ZombieDescription[03] += newstr;break;
                case "[FLAG_ZOMBIE_DESCRIPTION]":ZombieDescription[04] += newstr;break;
                case "[SKELETON_DESCRIPTION]":ZombieDescription[05] += newstr;break;
                case "[GHOST_DESCRIPTION]":ZombieDescription[06] += newstr;break;
                case "[GARGOYLE_DESCRIPTION]":ZombieDescription[07] += newstr;break;
                case "[MUMMY_DESCRIPTION]":ZombieDescription[08] += newstr;break;
                case "[WEREWOLF_DESCRIPTION]":ZombieDescription[09] += newstr;break;
                case "[SPIDER_DESCRIPTION]":ZombieDescription[10] += newstr;break;
                case "[CAVE_SPIDER_DESCRIPTION]":ZombieDescription[11] += newstr;break;
                case "[GHAST_DESCRIPTION]":ZombieDescription[12] += newstr;break;
                case "[MOTHER_TERROR_DESCRIPTION]":ZombieDescription[13] += newstr;break;
                case "[PARASITE_TERROR_DESCRIPTION]":ZombieDescription[14] += newstr;break;
                case "[REVERSER_DESCRIPTION]":ZombieDescription[15] += newstr;break;
                case "[BERSERKER_DESCRIPTION]":ZombieDescription[16] += newstr;break;
                case "[DULLAHAN_DESCRIPTION]":ZombieDescription[17] += newstr;break;
                case "[HELL_CHARIOT_DESCRIPTION]":ZombieDescription[18] += newstr;break;
                case "[ANUBISAND_DESCRIPTION]":ZombieDescription[19] += newstr;break;
				case "[REFLECTION_BARRIER_ZOMBIE_DESCRIPTION]":ZombieDescription[20] += newstr;break;
                case "[SPELL_ZOMBIE_DESCRIPTION]":ZombieDescription[21] += newstr;break;
                case "[WICKED_HERMIT_ZOMBIE_DESCRIPTION]":ZombieDescription[22] += newstr;break;
                case "[SHIKAISEN_ZOMBIE_DESCRIPTION]":ZombieDescription[23] += newstr;break;
                case "[EMPEROR_ZOMBIE_DESCRIPTION]":ZombieDescription[24] += newstr;break;
                
                case "[FURNACE_MINECART]":OtherName[01] += newstr;break;
                case "[MINE]":OtherName[02] += newstr;break;
                case "[PUMPKIN_WAGON]":OtherName[03] += newstr;break;
                case "[MAGICANDY]":OtherName[04] += newstr;break;
                case "[COFFIN]":OtherName[05] += newstr;break;
                case "[COFFIN_LID_ZOMBIE]":OtherName[06] += newstr;break;
                case "[ALMANAC]":OtherName[07] += newstr;break;
                case "[FRANKENSTEIN]":OtherName[08] += newstr;break;
                case "[DREAM_KEY]":OtherName[09] += newstr;break;
                case "[NYAN_CAT]":OtherName[10] += newstr;break;
                case "[BOAT_ZOMBIE]":OtherName[11] += newstr;break;
                case "[LUCID_DREAM]":OtherName[12] += newstr;break;
                case "[BLINDNESS]":OtherName[13] += newstr;break;
                case "[BLOCK_INCIDENT]":OtherName[14] += newstr;break;
                case "[ENDER_CHEST]":OtherName[15] += newstr;break;
                case "[NYANGHTMARE_CAT]":OtherName[16] += newstr;break;
                case "[NIGHTMARE]":OtherName[17] += newstr;break;
                case "[MISSING_OF_RINNOSUKE]":OtherName[18] += newstr;break;
                case "[SKULL_CHARIOT]":OtherName[19] += newstr;break;
                case "[UCHIDENOKODUCHI]":OtherName[20] += newstr;break;
                case "[REVERSE_SATELLITE]":OtherName[21] += newstr;break;
				case "[RUMOUR_CANDLE]":OtherName[22] += newstr;break;
				case "[WITHER]":OtherName[23] += newstr;break;
				case "[BALLISTA]":OtherName[24] += newstr;break;
				case "[SPAWNER]":OtherName[25] += newstr;break;
				case "[SPIRIT]":OtherName[26] += newstr;break;
				case "[NEWSPAPER_THEIF]":OtherName[27] += newstr;break;
                
                case "[FURNACE_MINECART_DESCRIPTION]":OtherDescription[01] += newstr;break;
                case "[MINE_DESCRIPTION]":OtherDescription[02] += newstr;break;
                case "[PUMPKIN_WAGON_DESCRIPTION]":OtherDescription[03] += newstr;break;
                case "[MAGICANDY_DESCRIPTION]":OtherDescription[04] += newstr;break;
                case "[COFFIN_DESCRIPTION]":OtherDescription[05] += newstr;break;
                case "[COFFIN_LID_ZOMBIE_DESCRIPTION]":OtherDescription[06] += newstr;break;
                case "[ALMANAC_DESCRIPTION]":OtherDescription[07] += newstr;break;
                case "[FRANKENSTEIN_DESCRIPTION]":OtherDescription[08] += newstr;break;
                case "[DREAM_KEY_DESCRIPTION]":OtherDescription[09] += newstr;break;
                case "[NYAN_CAT_DESCRIPTION]":OtherDescription[10] += newstr;break;
                case "[BOAT_ZOMBIE_DESCRIPTION]":OtherDescription[11] += newstr;break;
                case "[LUCID_DREAM_DESCRIPTION]":OtherDescription[12] += newstr;break;
                case "[BLINDNESS_DESCRIPTION]":OtherDescription[13] += newstr;break;
                case "[BLOCK_INCIDENT_DESCRIPTION]":OtherDescription[14] += newstr;break;
                case "[ENDER_CHEST_DESCRIPTION]":OtherDescription[15] += newstr;break;
                case "[NYANGHTMARE_CAT_DESCRIPTION]":OtherDescription[16] += newstr;break;
                case "[NIGHTMARE_DESCRIPTION]":OtherDescription[17] += newstr;break;
                case "[MISSING_OF_RINNOSUKE_DESCRIPTION]":OtherDescription[18] += newstr;break;
                case "[SKULL_CHARIOT_DESCRIPTION]":OtherDescription[19] += newstr;break;
                case "[UCHIDENOKODUCHI_DESCRIPTION]":OtherDescription[20] += newstr;break;
                case "[REVERSE_SATELLITE_DESCRIPTION]":OtherDescription[21] += newstr;break;
                case "[RUMOUR_CANDLE_DESCRIPTION]":OtherDescription[22] += newstr;break;
				case "[WITHER_DESCRIPTION]":OtherDescription[23] += newstr;break;
				case "[BALLISTA_DESCRIPTION]":OtherDescription[24] += newstr;break;
				case "[SPAWNER_DESCRIPTION]":OtherDescription[25] += newstr;break;
				case "[SPIRIT_DESCRIPTION]":OtherDescription[26] += newstr;break;
				case "[NEWSPAPER_THEIF_DESCRIPTION]":OtherDescription[27] += newstr;break;
				
                case "[VILLAGER]":CharacterName[01] += newstr;break;
                case "[ORANT]":CharacterName[02] += newstr;break;
                case "[DOREMY_SWEET]":CharacterName[03] += newstr;break;
                case "[TOKIKO]":CharacterName[04] += newstr;break;
                case "[HORIWAKA_RAIKO]":CharacterName[05] += newstr;break;
                case "[WAKASAGIHIME]":CharacterName[06] += newstr;break;
                case "[CUERZOR]":CharacterName[07] += newstr;break;
                case "[SEKIBANKI]":CharacterName[08] += newstr;break;
                case "[KIJIN_SEIJA]":CharacterName[09] += newstr;break;
				case "[IMAIZUMI_KAGEROU]":CharacterName[10] += newstr;break;
				case "[TORAMARU_SHOU]":CharacterName[11] += newstr;break;
				case "[NAZRIN]":CharacterName[12] += newstr;break;
				case "[TOYOSATOMIMI_NO_MIKO]":CharacterName[13] += newstr;break;
				case "[MONONOBE_NO_FUTO]":CharacterName[14] += newstr;break;
				case "[SOGA_NO_TOZIKO]":CharacterName[15] += newstr;break;
				case "[KAKU_SEIGA]":CharacterName[16] += newstr;break;
				case "[KIRISAME_MARISA]":CharacterName[17] += newstr;break;
				case "[HIEDA_NO_AKYUU]":CharacterName[18] += newstr;break;
				case "[MIYAKO_YOSHIKA]":CharacterName[19] += newstr;break;
				case "[FUTATSUIWA_MAMIZOU]":CharacterName[20] += newstr;break;
				
                
                case "[VILLAGER_DESCRIPTION]":CharacterDescription[01] += newstr;break;
                case "[ORANT_DESCRIPTION]":CharacterDescription[02] += newstr;break;
                case "[DOREMY_SWEET_DESCRIPTION]":CharacterDescription[03] += newstr;break;
                case "[TOKIKO_DESCRIPTION]":CharacterDescription[04] += newstr;break;
                case "[HORIWAKA_RAIKO_DESCRIPTION]":CharacterDescription[05] += newstr;break;
                case "[WAKASAGIHIME_DESCRIPTION]":CharacterDescription[06] += newstr;break;
                case "[CUERZOR_DESCRIPTION]":CharacterDescription[07] += newstr;break;
                case "[SEKIBANKI_DESCRIPTION]":CharacterDescription[08] += newstr;break;
                case "[KIJIN_SEIJA_DESCRIPTION]":CharacterDescription[09] += newstr;break;
				case "[IMAIZUMI_KAGEROU_DESCRIPTION]":CharacterDescription[10] += newstr;break;
				case "[TORAMARU_SHOU_DESCRIPTION]":CharacterDescription[11] += newstr;break;
				case "[NAZRIN_DESCRIPTION]":CharacterDescription[12] += newstr;break;
				case "[TOYOSATOMIMI_NO_MIKO_DESCRIPTION]":CharacterDescription[13] += newstr;break;
				case "[MONONOBE_NO_FUTO_DESCRIPTION]":CharacterDescription[14] += newstr;break;
				case "[SOGA_NO_TOZIKO_DESCRIPTION]":CharacterDescription[15] += newstr;break;
				case "[KAKU_SEIGA_DESCRIPTION]":CharacterDescription[16] += newstr;break;
				case "[KIRISAME_MARISA_DESCRIPTION]":CharacterDescription[17] += newstr;break;
				case "[HIEDA_NO_AKYUU_DESCRIPTION]":CharacterDescription[18] += newstr;break;
				case "[MIYAKO_YOSHIKA_DESCRIPTION]":CharacterDescription[19] += newstr;break;
				case "[FUTATSUIWA_MAMIZOU_DESCRIPTION]":CharacterDescription[20] += newstr;break;
				

                case "[COST]":strCost += newstr;break;
                case "[WAIT_TIME]":strWaittime += newstr;break;
                case "[WAIT_TIME_SHORT]":strWaittimeShort += newstr;break;
                case "[WAIT_TIME_LONG]":strWaittimeLong += newstr;break;
                case "[WAIT_TIME_VERY_LONG]":strWaittimeVeryLong += newstr;break;
				
				default:
					switch (string_upper(string_letters(tag)))
					{
						case "RUMOURCARD":
							var name_key = string_copy(tag, 14, 2),
								subtype_string = string_copy(tag, 17, 2);
							if (string_digits(subtype_string) == subtype_string and subtype_string != "")
							{
								name_key += "_" + subtype_string;
							}
							ds_map_add(RumourCardName, name_key, newstr);
							break;
						case "RUMOURCARDTOOLTIP":
							var tooltip_key = string_copy(tag, 14, 2),
								subtype_string = string_copy(tag, 17, 2);
							if (string_digits(subtype_string) == subtype_string and subtype_string != "")
							{
								tooltip_key += "_" + subtype_string;
							}
							ds_map_add(RumourCardTooltip, tooltip_key, newstr);
							break;
					}
					break;
            }
            newstr = "";
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)

for(i = 1;i<=122;i+=1){
    WeaponName[i]=string_replace_all(WeaponName[i],"\n","")
    //WeaponTooltip[i]=string_replace_all(WeaponTooltip[i],"\n","")
}for(i = 1;i<=64;i+=1){
    ZombieName[i]=string_replace_all(ZombieName[i],"\n","")
}for(i = 1;i<=21;i+=1){
    OtherName[i]=string_replace_all(OtherName[i],"\n","")
}for(i = 1;i<=9;i+=1){
    CharacterName[i]=string_replace_all(CharacterName[i],"\n","")
}
strCost = string_replace_all(strCost,"\n","");
strWaittime = string_replace_all(strWaittime,"\n","");
strWaittimeShort = string_replace_all(strWaittimeShort,"\n","");
strWaittimeLong = string_replace_all(strWaittimeLong,"\n","");
strWaittimeVeryLong = string_replace_all(strWaittimeVeryLong,"\n","");
strPearlReturn = string_replace_all(strPearlReturn,"\n","");
strLengthenBoard = string_replace_all(strLengthenBoard,"\n","");
strBuyPearl = string_replace_all(strBuyPearl,"\n","");
strPearlReturnTooltip = string_replace_all(strPearlReturnTooltip,"\n","");
strLengthenBoardTooltip = string_replace_all(strLengthenBoardTooltip,"\n","");
strBuyPearlTooltip = string_replace_all(strBuyPearlTooltip,"\n","");
