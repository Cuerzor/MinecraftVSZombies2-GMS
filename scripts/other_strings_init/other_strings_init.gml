globalvar strColon,strSlash
,strKourindou,strLevelNameTutorial,strLevelName,strLevelDays,strLevelRounds,strMyourenji,
strNightmareError
,strStory,strUnableToUse,strReloading,strNotEnoughEnergy,strRequiresWeapon,strNotRecommendedForLevel,strNocturnalWarning,
strCurrentScore,strTargetScore,strTrueHelp,strMusic,strSound,strInstantActivation,strAllowLighting,strFullscreen,
strBack,strDynamicEffects,strBackToTheMap,strBackToTheMainmenu,strResume,strRestart,strOK,strRename,strDelete,
strMenu,strOptions,strWhatsYourName,strAddNewPlayer,strMoreOptions,
strConfirm,strCancel,strYes,strNo,strRetry,strContinue,strEnterYourName,strEnterNewPlayerName,strEnterNewName,
strTutorialQuery,strBackToTheMapQuery,strBackToTheMapWithoutSaveQuery,strCardSlotPurchaseQuery,
strRestartQuery,strSaveDeleteQuery,strQuitQuery,
strNotEnoughMoney,DeathMessages,
strDifficulty,strEasy,strNormal,strHard,
strNewCardObtained,strCardUpdated,strChooseYourWeapons;



var i,j,defaultString;
defaultString = ""

strColon = defaultString
strSlash = defaultString
strMyourenji = defaultString
strKourindou = defaultString
strLevelNameTutorial = defaultString
strLevelDays =  defaultString
strLevelRounds =  defaultString
strUnableToUse =  defaultString
strReloading = defaultString
strNotEnoughEnergy = defaultString
strRequiresWeapon = defaultString
strNotRecommendedForLevel = defaultString
strNocturnalWarning = defaultString
strCurrentScore = defaultString
strTargetScore = defaultString
strTrueHelp = defaultString
strMusic = defaultString
strSound = defaultString
strInstantActivation = defaultString
strAllowLighting = defaultString
strFullscreen = defaultString
strBack = defaultString
strDynamicEffects = defaultString
strBackToTheMap = defaultString
strBackToTheMainmenu = defaultString
strResume = defaultString
strRestart = defaultString
strOK = defaultString
strRename = defaultString
strDelete = defaultString
strMenu = defaultString
strOptions = defaultString
strWhatsYourName = defaultString
strAddNewPlayer = defaultString
strMoreOptions = defaultString

strConfirm = defaultString
strCancel = defaultString
strYes = defaultString
strNo = defaultString
strRetry = defaultString
strContinue = defaultString

strEnterYourName = defaultString
strEnterNewPlayerName = defaultString
strEnterNewName = defaultString

strTutorialQuery = defaultString
strBackToTheMapQuery = defaultString
strBackToTheMapWithoutSaveQuery  = defaultString
strCardSlotPurchaseQuery = defaultString
strRestartQuery = defaultString
strSaveDeleteQuery = defaultString
strQuitQuery = defaultString

strNotEnoughMoney = defaultString

strNewCardObtained = defaultString
strCardUpdated = defaultString;
strChooseYourWeapons = defaultString

global.strViewField = defaultString;
global.strClickToBack = defaultString;
global.strLetsRock = defaultString;

DeathMessages = ds_map_create()
death_message_add(DeathMessageType.None, "你去告诉58，说他忘了写死亡信\n息了。")
for(i = 5;i>=0;i-=1){
    strNightmareError[i] = defaultString
}
for(i = 9;i>=0;i-=1){
    for(j = 4;j>=1;j-=1){
        strStory[i,j] = defaultString
    }
}
for(i = 12;i>=0;i-=1){
    strLevelName[i] = defaultString
}

strDifficulty = defaultString
strEasy = defaultString
strNormal = defaultString
strHard = defaultString