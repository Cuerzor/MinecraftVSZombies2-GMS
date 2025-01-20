var tag,read,basicPath,path,file,newstr;

tag = "";
read = "";
basicPath = "";
path="";
file=0;
newstr="";

basicPath = working_directory+"texts\\Simplified Chinese\\"

path= basicPath + "Chess.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }
	else
	{
        newstr = read
        newstr=string_replace_all(newstr,"\n","\\n")
		
		var pos = 0,
			load_type = 0;
        switch (tag){
			case "[AGERZ]":strAgerz += newstr;break;
			case "[ANNA]":strAnna += newstr;break;
			case "[ARTICE]":strArtice += newstr;break;
			case "[CUERZOR]":strCuerzor += newstr;break;
			case "[MEGOTTEN]":strMegotten += newstr;break;
			case "[ORANT]":strOrant += newstr;break;
			case "[PLANCESS]":strPlancess += newstr;break;
			case "[STEVE]":strSteve += newstr;break;
			case "[VILLAGER]":strVillager += newstr;break;
			case "[WARPHAS]":strWarphas += newstr;break;
			
			case "[GO_FIRST]":strGoFirst += newstr;break;
			case "[GET_EXTRA_ENERGY]":strGetExtraEnergy += newstr;break;
			
			case "[POUNCE]": strChessPounce += newstr;break;
			case "[TAUNT]": strChessTaunt += newstr;break;
			case "[STEALTH]": strChessStealth += newstr;break;
			case "[NOCTURNAL]": strChessNocturnal += newstr;break;
			case "[INFILTRATION]": strChessInfiltration += newstr;break;
			case "[SPECIAL_ATTACK]": strChessSpecialAttack += newstr;break;
			case "[AQUATIC]": strChessAquatic += newstr;break;
			case "[TERRESTRIAL]": strChessTerrestrial += newstr;break;
			case "[AMPHIBIOUS]": strChessAmphibious += newstr;break;
			case "[STARTUP]": strChessStartup += newstr;break;
			case "[DEATHWORDS]": strChessDeathwords += newstr;break;
			case "[FREEZE]": strChessFreeze += newstr;break;
			case "[SEAL]": strChessSeal += newstr;break;
			case "[PETRIFY]": strChessPetrify += newstr;break;
			case "[MIRROR_SHIELD]": strChessMirrorShield += newstr;break;
				
			case "[POUNCE_EXPLAINATION]": strChessPounceExplaination += newstr + "\n";break;
			case "[TAUNT_EXPLAINATION]": strChessTauntExplaination += newstr + "\n";break;
			case "[STEALTH_EXPLAINATION]": strChessStealthExplaination += newstr + "\n";break;
			case "[NOCTURNAL_EXPLAINATION]": strChessNocturnalExplaination += newstr + "\n";break;
			case "[INFILTRATION_EXPLAINATION]": strChessInfiltrationExplaination += newstr + "\n";break;
			case "[SPECIAL_ATTACK_EXPLAINATION]": strChessSpecialAttackExplaination += newstr + "\n";break;
			case "[AQUATIC_EXPLAINATION]": strChessAquaticExplaination += newstr + "\n";break;
			case "[TERRESTRIAL_EXPLAINATION]": strChessTerrestrialExplaination += newstr + "\n";break;
			case "[AMPHIBIOUS_EXPLAINATION]": strChessAmphibiousExplaination += newstr + "\n";break;
			case "[STARTUP_EXPLAINATION]": strChessStartupExplaination += newstr + "\n";break;
			case "[DEATHWORDS_EXPLAINATION]": strChessDeathwordsExplaination += newstr + "\n";break;
			case "[FREEZE_EXPLAINATION]": strChessFreezeExplaination += newstr + "\n";break;
			case "[SEAL_EXPLAINATION]": strChessSealExplaination += newstr + "\n";break;
			case "[PETRIFY_EXPLAINATION]": strChessPetrifyExplaination += newstr + "\n";break;
			case "[MIRROR_SHIELD_EXPLAINATION]": strChessMirrorShieldExplaination += newstr + "\n";break;
				
			case "[END_TURN]":strEndTurn += newstr;break;
			case "[OPPONENT_TURN]":strOpponentTurn += newstr;break;
			case "[PLAYED_CARDS_COUNT]":strPlayedCardsCount += newstr;break;
				
			case "[MECH]":strMech += newstr;break;
			case "[BEAST]":strBeast += newstr;break;
			case "[INSECT]":strInsect += newstr;break;
			case "[UNDEAD]":strUndead += newstr;break;
			case "[SPELL]":strSpell += newstr;break;

				
			case "[FURNACE_TOOLTIP]": pos = ChessType.Furnace; break;
			case "[OBSIDIAN_TOOLTIP]": pos = ChessType.Obsidian;break;
			case "[MINE_TNT_TOOLTIP]": pos = ChessType.MineTNT;break;
			case "[SMALL_DISPENSER_TOOLTIP]": pos = ChessType.SmallDispenser;break;
			case "[MOONLIGHT_SENSOR_TOOLTIP]": pos = ChessType.MoonlightSensor;break;
			case "[GLOWSTONE_TOOLTIP]": pos = ChessType.Glowstone;break;
			case "[TNT_TOOLTIP]": pos = ChessType.TNT;break;
			case "[SOUL_FORGE_TOOLTIP]": pos = ChessType.SoulForge;break;
			case "[SILVENSER_TOOLTIP]": pos = ChessType.Silvenser;break;
			case "[MAGICHEST_TOOLTIP]": pos = ChessType.Magichest;break;
			case "[LILYPAD_TOOLTIP]": pos = ChessType.LilyPad;break;
			case "[DRIVENSER_TOOLTIP]": pos = ChessType.Drivenser;break;
			case "[GRAVITY_BLOCK_TOOLTIP]": pos = ChessType.GravityBlock;break;
			case "[VORTEX_HOPPER_TOOLTIP]": pos = ChessType.VortexHopper;break;
			case "[PISTENSER_TOOLTIP]": pos = ChessType.Pistenser;break;
			case "[TOTENSER_TOOLTIP]": pos = ChessType.Totenser;break;
			case "[DREAM_CRYSTAL_TOOLTIP]": pos = ChessType.DreamCrystal;break;
			case "[DREAM_SILK_TOOLTIP]": pos = ChessType.DreamSilk;break;
			case "[WOODEN_DROPPER_TOOLTIP]": pos = ChessType.WoodenDropper;break;
			case "[SPIKE_BLOCK_TOOLTIP]": pos = ChessType.SpikeBlock;break;
			case "[STONE_DROPPER_TOOLTIP]": pos = ChessType.StoneDropper;break;
			case "[THUNDER_DRUM_TOOLTIP]": pos = ChessType.ThunderDrum;break;
			case "[GOLDEN_APPLE_TOOLTIP]": pos = ChessType.GoldenApple;break;
			case "[TESLA_COIL_TOOLTIP]": pos = ChessType.TeslaCoil;break;
			case "[STONE_FENCE_TOOLTIP]": pos = ChessType.StoneFence;break;
			case "[GIANT_BOWL_TOOLTIP]": pos = ChessType.GiantBowl;break;
			case "[NOTE_BLOCK_TOOLTIP]": pos = ChessType.NoteBlock;break;
			case "[GRAVITATION_BOMB_TOOLTIP]": pos = ChessType.GravitationBomb;break;
			case "[DOUBLENSER_TOOLTIP]": pos = ChessType.Doublenser;break;
			case "[DEVOURER_TOOLTIP]": pos = ChessType.Devourer;break;
			
			case "[IRON_PICKAXE_NAME]": pos = ChessHeroPowerType.IronPickaxe; load_type = 1; break;
			case "[KNOWLEDGE_NAME]": pos = ChessHeroPowerType.Knowledge; load_type = 1; break;
			case "[DREAD_NAME]": pos = ChessHeroPowerType.Dread; load_type = 1; break;
			
			case "[IRON_PICKAXE_TOOLTIP]": pos = ChessHeroPowerType.IronPickaxe; load_type = 2; break;
			case "[KNOWLEDGE_TOOLTIP]": pos = ChessHeroPowerType.Knowledge; load_type = 2; break;
			case "[DREAD_TOOLTIP]": pos = ChessHeroPowerType.Dread; load_type = 2; break;
			
        }
		if (pos > 0)
		{
			switch (load_type)
			{
				case 0:
					newstr += "\n"
					if (ds_list_find_value(ChessTooltips, pos) != undefined)
					{
						ds_list_set(ChessTooltips, pos, ds_list_find_value(ChessTooltips, pos) + newstr);
					}
					else
					{
						ds_list_set(ChessTooltips, pos, newstr);
					}
					newstr = "";
					break;
				case 1:
					newstr += "\n"
					if (ds_list_find_value(ChessHeroPowerNames, pos) != undefined)
					{
						ds_list_set(ChessHeroPowerNames, pos, ds_list_find_value(ChessHeroPowerNames, pos) + newstr);
					}
					else
					{
						ds_list_set(ChessHeroPowerNames, pos, newstr);
					}
					newstr = "";
					break;
				case 2:
					newstr += "\n"
					if (ds_list_find_value(ChessHeroPowerTooltips, pos) != undefined)
					{
						ds_list_set(ChessHeroPowerTooltips, pos, ds_list_find_value(ChessHeroPowerTooltips, pos) + newstr);
					}
					else
					{
						ds_list_set(ChessHeroPowerTooltips, pos, newstr);
					}
					newstr = "";
					break;
				
			}	
		}
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)

for(var i = 0; i <=ds_list_size(ChessTooltips); i++)
{
	if (ds_list_find_value(ChessTooltips, i) == undefined or string(ds_list_find_value(ChessTooltips, i)) == "0")
	{
		ds_list_replace(ChessTooltips, i, "");
	}
}
for(var i = 0; i <=ds_list_size(ChessHeroPowerNames); i++)
{
	if (ds_list_find_value(ChessHeroPowerNames, i) == undefined or string(ds_list_find_value(ChessHeroPowerNames, i)) == "0")
	{
		ds_list_replace(ChessHeroPowerNames, i, "那是个错误");
	}
}
for(var i = 0; i <=ds_list_size(ChessHeroPowerTooltips); i++)
{
	if (ds_list_find_value(ChessHeroPowerTooltips, i) == undefined or string(ds_list_find_value(ChessHeroPowerTooltips, i)) == "0")
	{
		ds_list_replace(ChessHeroPowerTooltips, i, "");
	}
}

strPlayedCardsCount					= string_delete_end_newline(strPlayedCardsCount);

strChessPounceExplaination			= string_delete_end_newline(strChessPounceExplaination);
strChessTauntExplaination			= string_delete_end_newline(strChessTauntExplaination);
strChessStealthExplaination			= string_delete_end_newline(strChessStealthExplaination);
strChessNocturnalExplaination		= string_delete_end_newline(strChessNocturnalExplaination);
strChessInfiltrationExplaination	= string_delete_end_newline(strChessInfiltrationExplaination);
strChessSpecialAttackExplaination	= string_delete_end_newline(strChessSpecialAttackExplaination);
strChessAquaticExplaination			= string_delete_end_newline(strChessAquaticExplaination);
strChessTerrestrialExplaination		= string_delete_end_newline(strChessTerrestrialExplaination);
strChessAmphibiousExplaination		= string_delete_end_newline(strChessAmphibiousExplaination);
strChessStartupExplaination			= string_delete_end_newline(strChessStartupExplaination);
strChessDeathwordsExplaination		= string_delete_end_newline(strChessDeathwordsExplaination);
strChessFreezeExplaination			= string_delete_end_newline(strChessFreezeExplaination);
strChessSealExplaination			= string_delete_end_newline(strChessSealExplaination);
strChessPetrifyExplaination			= string_delete_end_newline(strChessPetrifyExplaination);
strChessMirrorShieldExplaination	= string_delete_end_newline(strChessMirrorShieldExplaination);