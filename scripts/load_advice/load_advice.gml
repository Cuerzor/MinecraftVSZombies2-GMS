var tag,read,basicPath,path,file,newstr;

tag = "";
read = "";
basicPath = "";
path="";
file=0;
newstr="";

basicPath = working_directory+"texts\\Simplified Chinese\\"

path= basicPath + "Advice.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        if newstr != ""{
            newstr=string_replace_all(newstr,"\n","\\n")
            //newstr+="\n"
            switch (string_letters(tag)){
                case "ADVICETUTORIAL":
                    AdviceTutorial[real(string_digits(tag))] += newstr;
                break;
                case "ADVICEMONEY":
                    AdviceMoney[real(string_digits(tag))] += newstr;
                break;
                case "ADVICESTARSHARD":
                    AdviceStarShard[real(string_digits(tag))] += newstr;
                break;
                case "ADVICEDRIVE":
                   AdviceDrive += newstr;
                break;
                case "ADVICEWEAPONREFRESH":
                   AdviceWeaponRefresh += newstr;
                break;
                case "ADVICECANTAFFORDWEAPON":
                   AdviceCantAffordWeapon += newstr
                ;break;
                case "ADVICEPUTLILYPAD":
                   AdvicePutLilyPad += newstr;
                break;
                case "ADVICECANTPUTONWATER":
                   AdviceCantPutOnWater += newstr;
                break;
                case "ADVICECANTPUTONLAND":
                   AdviceCantPutOnLand += newstr;
                break;
                case "ADVICEONLYONBASE":
                   AdviceOnlyOnBase += newstr;
                break;
                case "ADVICEUNLOCKMINIGAME":
					AdviceUnlockMiniGame += newstr;
					break;
                case "ADVICEPUTONSLEEPABLEWEAPON":
					AdvicePutOnSleepableWeapon += newstr;
					break;
				case "ADVICEMOREENEMIES":
					AdviceMoreEnemies += newstr;
					break;
				case "ADVICECANTPUTONSPAWNER":
					AdviceCantPutOnSpawner += newstr;
					break;
				case "ADVICEONLYONSPAWNER":
					AdviceOnlyOnSpawner += newstr;
					break;
				
                case "LOWENEMY":
					strLowEnemy += newstr;
					break;
                case "FLYINGENEMY":
					strFlyingEnemy += newstr;
					break;
				case "BACKATTACKER":
					strBackAttacker += newstr;
					break;

                case "WEAPONCHOOSERSTRIKERWARNING":
					newstr+="\n";strWeaponChooserStrikerWarning += newstr;
					break;
                case "WEAPONCHOOSERREDSTONEWARNING":
					newstr+="\n";strWeaponChooserRedstoneWarning += newstr;
					break;
                case "WEAPONCHOOSERSMALLDISPENSERWARNING":
					newstr+="\n";strWeaponChooserSmallDispenserWarning  += newstr;
					break;
                case "WEAPONCHOOSERTABOOWARNING":
                   newstr+="\n";strWeaponChooserTabooWarning += newstr;
                break;
                case "WEAPONCHOOSERWATERWARNING":
                   newstr+="\n";strWeaponChooserWaterWarning += newstr;
                break;
                case "WEAPONCHOOSERNIGHTWARNING":
                   newstr+="\n";strWeaponChooserNightWarning += newstr;break;
				
				case "CHESSADVICEUNKNOWN":
					strChessAdviceUnknown += newstr;break;
				case "CHESSADVICEAQUATIC":
					strChessAdviceAquatic += newstr;break;
				case "CHESSADVICEBEHINDTAUNT":
					strChessAdviceBehindTaunt += newstr;break;
				case "CHESSADVICECHOOSEAFAMILIAR":
					strChessAdviceChooseAFamiliar += newstr;break;
				case "CHESSADVICECHOOSEAFRIENDLY":
					strChessAdviceChooseAFriendly += newstr;break;
				case "CHESSADVICECHOOSEAFRIENDLYFAMILAR":
					strChessAdviceChooseAFriendlyFamilar += newstr;break;
				case "CHESSADVICECHOOSEANEMPTYPLACE":
					strChessAdviceChooseAnEmptyPlace += newstr;break;
				case "CHESSADVICECHOOSEANENEMY":
					strChessAdviceChooseAnEnemy += newstr;break;
				case "CHESSADVICECHOOSEANENEMYFAMILIAR":
					strChessAdviceChooseAnEnemyFamiliar += newstr;break;
				case "CHESSADVICECHOOSEYOURPLACE":
					strChessAdviceChooseYourPlace += newstr;break;
				case "CHESSADVICECHOOSSAHERO":
					strChessAdviceChoossAHero += newstr;break;
				case "CHESSADVICEFROZEN":
					strChessAdviceFrozen += newstr;break;
				case "CHESSADVICEHEROPOWERONCE":
					strChessAdviceHeroPowerOnce += newstr;break;
				case "CHESSADVICEIMMOVABLE":
					strChessAdviceImmovable += newstr;break;
				case "CHESSADVICEIMMUNE":
					strChessAdviceImmune += newstr;break;
				case "CHESSADVICEINVAILDTARGET":
					strChessAdviceInvaildTarget += newstr;break;
				case "CHESSADVICEJOBSDONE":
					strChessAdviceJobsDone += newstr;break;
				case "CHESSADVICEMIRRORSHIELDED":
					strChessAdviceMirrorShielded += newstr;break;
				case "CHESSADVICENEEDONETURNPREPARATION":
					strChessAdviceNeedOneTurnPreparation += newstr;break;
				case "CHESSADVICENEEDRELOADING":
					strChessAdviceNeedReloading += newstr;break;
				case "CHESSADVICENOATTACK":
					strChessAdviceNoAttack += newstr;break;
				case "CHESSADVICENOTARGET":
					strChessAdviceNoTarget += newstr;break;
				case "CHESSADVICENOTENOUGHENERGY":
					strChessAdviceNotEnoughEnergy += newstr;break;
				case "CHESSADVICEOUTOFRANGE":
					strChessAdviceOutOfRange += newstr;break;
				case "CHESSADVICEPETRIFIED":
					strChessAdvicePetrified += newstr;break;
				case "CHESSADVICESTEALTH":
					strChessAdviceStealth += newstr;break;
				case "CHESSADVICETERRESTRIAL":
					strChessAdviceTerrestrial += newstr;break;
				case "CHESSADVICEUNABLEATTACK":
					strChessAdviceUnableAttack += newstr;break;
            }
            
            newstr = "";
        }
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)


