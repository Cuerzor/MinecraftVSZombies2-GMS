var tag,read,basicPath,path,file,newstr;

tag = "";
read = "";
basicPath = "";
path="";
file=0;
newstr="";

basicPath = working_directory+"texts\\Simplified Chinese\\"

path= basicPath + "Other.txt"
file=file_text_open_read(path)
do{
    read = file_text_read_string(file)
    if (string_char_at(read,0) == "["){
        tag = read;
    }else{
        newstr = read
        newstr=string_replace_all(newstr,"\n","\\n")
            switch (string_letters(tag)){
				case "COLON":strColon += newstr;break;
				case "SLASH":strSlash += newstr;break;
				
                case "MUSIC":strMusic += newstr;break;
                case "SOUND":strSound += newstr;break;
                case "INSTANTACTIVATION":strInstantActivation += newstr;break;
                case "ALLOWLIGHTING":strAllowLighting += newstr;break;
                case "FULLSCREEN":strFullscreen += newstr;break;
                case "BACK":strBack += newstr;break;
                case "DYNAMICEFFECTS":strDynamicEffects += newstr;break;
                case "BACKTOTHEMAP":strBackToTheMap += newstr;break;
                case "BACKTOTHEMAINMENU":strBackToTheMainmenu += newstr;break;
                case "RESUME":strResume += newstr;break;
                case "RESTART":strRestart += newstr;break;
                case "OK":strOK += newstr;break;
                case "RENAME":strRename += newstr;break;
                case "DELETE":strDelete += newstr;break;
                case "MENU":strMenu += newstr;break;
                case "OPTIONS":strOptions += newstr;break;
                case "WHATSYOURNAME":strWhatsYourName += newstr;break;
                case "ADDNEWPLAYER":strAddNewPlayer += newstr;break;
				case "MOREOPTIONS":strMoreOptions += newstr;break;

                case "TRUEHELP":
                    newstr+="\n"
                    strTrueHelp += newstr;
                break;
                /*case "HALLOWEEN":
                    strHalloween += newstr;
                break;
                case "DREAMLAND":
                    strDreamland += newstr;
                break;
                
                case "TERUHARIJOU":
                    strTeruharijou += newstr;
                break;*/
				case "KOURINDOU":
                    strKourindou += newstr;
                break;
				case "MYOURENJI":
                    strMyourenji += newstr;
					break;
				
                case "LEVELNAMETUTORIAL":
                    strLevelNameTutorial += newstr;
                break;
                case "LEVELNAME":
                    strLevelName[real(string_digits(tag))] += newstr;
                break;
				case "LEVELDAYS":
                    strLevelDays += newstr;
                break;
				case "LEVELROUNDS":
                    strLevelRounds += newstr;
                break;
                case "NIGHTMAREERROR":
                    strNightmareError[real(string_digits(tag))] += newstr;
                break;
                case "STORY":
					var interlude = real(string_copy(tag,8,2)),
						page = real(string_char_at(tag,11));
                    newstr+="\n";
                    strStory[interlude,page] += newstr;
                break;
                case "UNABLETOUSE":
                    strUnableToUse += newstr;
                break;
                case "RELOADING":
                    strReloading += newstr;
                break;
                case "NOTENOUGHENERGY":
                    strNotEnoughEnergy += newstr;
                break;
                case "REQUIRESWEAPON":
                    strRequiresWeapon += newstr;
                break;
                case "NOTRECOMMENDEDFORLEVEL":
                    strNotRecommendedForLevel += newstr;
                break;
                case "NOCTURNALWARNING":
                    strNocturnalWarning += newstr;
                break;
                case "CURRENTSCORE":
                    strCurrentScore += newstr;
                break;
                case "TARGETSCORE":
                    strTargetScore += newstr;
                break;
				
				case "DIFFICULTY":
                    strDifficulty += newstr;
                break;
                case "EASY":
                    strEasy += newstr;
                break;
                case "NORMAL":
                    strNormal += newstr;
                break;
                case "HARD":
                    strHard += newstr;
                break;
                
                case "CONFIRM":strConfirm += newstr;break;
                case "CANCEL":strCancel += newstr;break;
                case "YES":strYes += newstr;break;
                case "NO":strNo += newstr;break;
                case "RETRY":strRetry += newstr;break;
				case "CONTINUE":strContinue += newstr;break;
                case "ENTERYOURNAME":strEnterYourName += newstr;break;
                case "ENTERNEWPLAYERNAME":strEnterNewPlayerName += newstr;break;
                case "ENTERNEWNAME":strEnterNewName += newstr;break;
                
                case "TUTORIALQUERY":newstr+="\n";strTutorialQuery += newstr;break;
                case "BACKTOTHEMAPQUERY":newstr+="\n";strBackToTheMapQuery += newstr;break;
                case "BACKTOTHEMAPWITHOUTSAVEQUERY":newstr+="\n";strBackToTheMapWithoutSaveQuery += newstr;break;
                case "CARDSLOTPURCHASEQUERY":newstr+="\n";strCardSlotPurchaseQuery += newstr;break;
                case "RESTARTQUERY":newstr+="\n";strRestartQuery += newstr;break;
                case "SAVEDELETEQUERY":newstr+="\n";strSaveDeleteQuery += newstr;break;
                case "QUITQUERY":newstr+="\n";strQuitQuery += newstr;break;
                
                case "NOTENOUGHMONEY":newstr+="\n";strNotEnoughMoney += newstr;break;
				
				case "NEWCARDOBTAINED":strNewCardObtained += newstr;break;
				case "CARDUPDATED":strCardUpdated += newstr;break;
				case "CHOOSEYOURWEAPONS":strChooseYourWeapons += newstr;break;
				case "VIEWFIELD": global.strViewField += newstr;break;
				case "CLICKTOBACK": global.strClickToBack += newstr;break;
				case "LETSROCK": global.strLetsRock += newstr;break;
				
                
                case "DEATHMESSAGEZOMBIE": newstr+="\n";death_message_add(DeathMessageType.Zombie,newstr);break;
                case "DEATHMESSAGESKELETON": newstr+="\n";death_message_add(DeathMessageType.Skeleton,newstr);break;
                case "DEATHMESSAGEGHOST": newstr+="\n";death_message_add(DeathMessageType.Ghost,newstr);break;
                case "DEATHMESSAGEGARGOYLE": newstr+="\n";death_message_add(DeathMessageType.Gargoyle,newstr);break;
                case "DEATHMESSAGEMUMMY": newstr+="\n";death_message_add(DeathMessageType.Mummy, newstr);break;
                case "DEATHMESSAGEWEREWOLF": newstr+="\n";death_message_add(DeathMessageType.Werewolf, newstr);break;
                case "DEATHMESSAGESPIDER": newstr+="\n";death_message_add(DeathMessageType.Spider, newstr);break;
                case "DEATHMESSAGECAVESPIDER": newstr+="\n";death_message_add(DeathMessageType.CaveSpider, newstr);break;
                case "DEATHMESSAGEGHAST": newstr+="\n";death_message_add(DeathMessageType.Ghast, newstr);break;
                case "DEATHMESSAGEMOTHERTERROR": newstr+="\n";death_message_add(DeathMessageType.MotherTerror, newstr);break;
                case "DEATHMESSAGEPARASITETERROR": newstr+="\n";death_message_add(DeathMessageType.ParasiteTerror, newstr);break;
                case "DEATHMESSAGEREVERSER": newstr+="\n";death_message_add(DeathMessageType.Reverser, newstr);break;
                case "DEATHMESSAGEBERSERKER": newstr+="\n";death_message_add(DeathMessageType.Berserker, newstr);break;
				case "DEATHMESSAGEDULLAHAN": newstr+="\n";death_message_add(DeathMessageType.Dullahan, newstr);break;
                case "DEATHMESSAGEHELLCHARIOT": newstr+="\n";death_message_add(DeathMessageType.HellChariot, newstr);break;
				case "DEATHMESSAGEANUBISAND": newstr+="\n";death_message_add(DeathMessageType.Anubisand, newstr);break;
				
				case "DEATHMESSAGESPELLZOMBIE": newstr+="\n";death_message_add(DeathMessageType.SpellZombie, newstr);break;
				case "DEATHMESSAGEWICKEDHERMITZOMBIE": newstr+="\n";death_message_add(DeathMessageType.WickedHermitZombie, newstr);break;
				case "DEATHMESSAGESHIKAISENZOMBIE": newstr+="\n";death_message_add(DeathMessageType.ShikaisenZombie, newstr);break;
				case "DEATHMESSAGEEMPERORZOMBIE": newstr+="\n";death_message_add(DeathMessageType.EmperorZombie, newstr);break;
				                
                case "DEATHMESSAGEMUTANTZOMBIE": newstr+="\n";death_message_add(DeathMessageType.MutantZombie, newstr);break;
                case "DEATHMESSAGEIMP": newstr+="\n";death_message_add(DeathMessageType.Imp, newstr);break;
                case "DEATHMESSAGESKELETONWARRIOR": newstr+="\n";death_message_add(DeathMessageType.SkeletonWarrior, newstr);break;
				
				case "DEATHMESSAGENIGHTMARE":  newstr+="\n";death_message_add(DeathMessageType.Nightmare, newstr);break;
                case "DEATHMESSAGEDANCING": newstr+="\n";death_message_add(DeathMessageType.Dancing, newstr);break;
				case "DEATHMESSAGECRUSHER": newstr+="\n";death_message_add(DeathMessageType.Crusher, newstr);break;
            
				case "DEATHMESSAGECHESSVILLAGER": newstr+="\n";death_message_add(DeathMessageType.ChessVillager, newstr);break;
			}
        newstr = "";
    }
    
    file_text_readln(file)

}until file_text_eof(file) 
file_text_close(file)
