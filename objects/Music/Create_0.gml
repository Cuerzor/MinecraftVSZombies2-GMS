event_inherited()
mm_init()
persistent=1

globalvar music,musicVolumeModifier,muted,musicVolumeSpeed,music_pitch;
music=-4
musicVolumeModifier = 1
muted = 0
musicVolumeSpeed = 0
music_pitch = 0
music_pitch_speed = 0

global.MusicCount = 41;

globalvar mscChoosing,
		mscHalloweenMap,
		mscDreamlandMap,
		mscDay,
		mscMainMenu,
		mscHalloween,
		mscDreamland,
		mscFrankenstein,
		mscMinigame1,
		mscMinigame2,
		mscMinigame2_,
		mscMinigame2_all,
		mscTrapofAppointment,
		mscTheBindingofIsaac,
		mscRepentant,
		mscSacrificial,
		mscBeDone,
		mscGensokyo,
		mscInterlude,
		mscTeruharijouMap,
		mscTeruharijou,
		mscWakasagihime,
		mscSekibanki,
		mscSuspension,
		mscGardenoftheSun,
		mscKagerou,
		mscSeija,
		mscTeruharijouBoss,
		mscRumourCrusherTeruharijou,
		mscTeruharijouFinal,
		mscTeruharijouOver,
		mscMausoleum,
		mscMausoleumMap,
		mscMausoleumChess,
		mscRumourCrusherMausoleum,
		mscLogicAndTrick,
		mscDaiSuspension2,
		mscRumourCrusherMausoleum2,
		mscObjection,
		mscPreludeOfPursuit,
		mscPursuit,
		mscIncredibleStory,
		mscMausoleumFinal;

mscChoosing=mm_music_load(working_directory+"\\music\\Choosing.mp3",1)
mscHalloweenMap=mm_music_load(working_directory+"\\music\\HalloweenMap.mp3",1)
mscDreamlandMap=mm_music_load(working_directory+"\\music\\DreamlandMap.mp3",1)
mscDay=mm_music_load(working_directory+"\\music\\Day.mp3",1)
mscMainMenu=mm_music_load(working_directory+"\\music\\MainMenu.mp3",1)
mscHalloween=mm_music_load(working_directory+"\\music\\Halloween.mp3",1)
mscDreamland=mm_music_load(working_directory+"\\music\\Dreamland.mp3",1)
mscFrankenstein=mm_music_load(working_directory+"\\music\\Frankenstein.mp3",1)
mscMinigame1=mm_music_load(working_directory+"\\music\\Minigame1.mp3",1)
mscMinigame2=mm_music_load(working_directory+"\\music\\Minigame2.mp3",1)
mscMinigame2_=mm_music_load(working_directory+"\\music\\Minigame2_.mp3",0)
mscMinigame2_all=mm_music_load(working_directory+"\\music\\Minigame2_all.mp3",1)
mscTheBindingofIsaac = mm_music_load(working_directory+"\\music\\TheBindingofIsaac.mp3",1)
mscRepentant = mm_music_load(working_directory+"\\music\\Repentant.mp3",1)
mscSacrificial = mm_music_load(working_directory+"\\music\\Sacrificial.mp3",1) 
mscBeDone = mm_music_load(working_directory+"\\music\\BeDone.mp3",1) 
mscGensokyo = mm_music_load(working_directory+"\\music\\Gensokyo.mp3",1) 
mscTeruharijouMap = mm_music_load(working_directory+"\\music\\TeruharijouMap.mp3",1) 
mscTeruharijou = mm_music_load(working_directory+"\\music\\Teruharijou.mp3",1) 
mm_set_music_loop_section(mscTeruharijou,42.009,168.502);
mscTrapofAppointment = mm_music_load(working_directory+"\\music\\TrapofAppointment.mp3",1)
mscInterlude = mm_music_load(working_directory+"\\music\\Interlude.mp3",1)
mscWakasagihime = mm_music_load(working_directory+"\\music\\Wakasagihime.mp3",1)
mscSekibanki = mm_music_load(working_directory+"\\music\\Sekibanki.mp3",1)
mscSuspension = mm_music_load(working_directory+"\\music\\Suspension.mp3",1)
mscGardenoftheSun = mm_music_load(working_directory+"\\music\\GardenoftheSun.mp3",1)
mscKagerou = mm_music_load(working_directory+"\\music\\Kagerou.mp3",1)
mscSeija = mm_music_load(working_directory+"\\music\\Seija.mp3",1)
mscTeruharijouBoss = mm_music_load(working_directory+"\\music\\TeruharijouBoss.mp3",1)
mscRumourCrusherTeruharijou = mm_music_load(working_directory+"\\music\\RumourCrusherTeruharijou.mp3",1)
mscTeruharijouFinal = mm_music_load(working_directory+"\\music\\TeruharijouFinal.mp3",1)
mscTeruharijouOver = mm_music_load(working_directory+"\\music\\TeruharijouOver.mp3",1)
mscMausoleum = mm_music_load(working_directory+"\\music\\Mausoleum.mp3",1)
mscMausoleumMap = mm_music_load(working_directory+"\\music\\MausoleumMap.mp3",1)
mscMausoleumChess = mm_music_load(working_directory+"\\music\\MausoleumChess.mp3",1)
mscRumourCrusherMausoleum  = mm_music_load(working_directory+"\\music\\RumourCrusherMausoleum.mp3",1);
mscLogicAndTrick = mm_music_load(working_directory+"\\music\\LogicAndTrick.mp3",1);
mscDaiSuspension2 = mm_music_load(working_directory+"\\music\\DaiSuspension2.mp3",1);
mscRumourCrusherMausoleum2 = mm_music_load(working_directory+"\\music\\RumourCrusherMausoleum2.mp3",1);
mm_set_music_loop_section(mscRumourCrusherMausoleum2,1.768,73.073);
mscObjection = mm_music_load(working_directory+"\\music\\Objection.mp3",1);
mm_set_music_loop_section(mscObjection,1.034,54.354);
mscPreludeOfPursuit = mm_music_load(working_directory+"\\music\\PreludeOfPursuit.mp3",1);
mm_set_music_loop_section(mscPreludeOfPursuit,2.069,62.062);
mscPursuit = mm_music_load(working_directory+"\\music\\Pursuit.mp3",1);
mm_set_music_loop_section(mscPursuit,2.069,89.59);
mscIncredibleStory = mm_music_load(working_directory+"\\music\\IncredibleStory.mp3",1);

mscMausoleumFinal = mm_music_load(working_directory+"\\music\\MausoleumFinal.mp3",1)
mm_set_music_loop_section(mscMausoleumFinal,12.312,182.149);