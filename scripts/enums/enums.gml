enum MapRoom
{
	Gensokyo = 0,
	Halloween = 1,
	Dreamland = 2,
	Teruharijou = 3,
	Mausoleum = 4,
	Seireisen = 5,
	Chireiden = 6,
	Mountain = 7,
	Garden = 8,
	Eientei = 9,
	Hakugyokurou = 10,
	Library = 11,
	Shrine = 12
}

enum TextureType
{
	Void  = 0,
	Flesh = 1,
	Bone = 2,
	Stone = 3,
	Metal = 4,
	Plant = 5,
	Ice = 6,
	Wood = 7,
	Leather = 8,
	Diamond = 9,
	Sand = 10,
	Barrier = 11,
}
enum DamageType
{
	Normal = 0,
	Fire = 1,
	Sharp = 2,
	Impact = 3,
	Electricity = 4,
	Cold = 5
}

enum WeaponType
{
	None = 0,
	Dispenser = 1,
	Furnace = 2,
	Obsidian = 3,
	MineTNT = 4,
	
	SmallDispenser = 5,
	MoonlightSensor = 6,
	Glowstone = 7,
	Impiston = 8,
	TNT = 9,
	SoulForge = 10,
	Silvenser = 11,
	Magichest = 12,
	
	LilyPad = 13,
	Drivenser = 14,
	GravityBlock = 15,
	VortexHopper = 16,
	Pistenser = 17,
	Totenser = 18,
	DreamCrystal = 19,
	DreamSilk = 20,
	
	WoodenDropper = 21,
	SpikeBlock = 22,
	StoneDropper = 23,
	ThunderDrum = 24,
	GoldenApple = 25,
	StoneFence = 26,
	TeslaCoil = 27,
	GiantBowl = 28,
	
	NoteBlock = 29,
	GravitationBomb = 30,
	Doublenser = 31,
	Devourer = 32,
	Necrotombstone = 33,
	LightningOrb = 34,
	HellFire = 35,
	DesirePot = 36,
	
	GunpowderBarrel = 37,
	
	Snipenser = 101,
	AntiGravityBlock = 102,
	GoldenDropper = 103,

	DiamondSpikes = 115,
	
	Anvil = 121,
	CommandBlock = 122
}

enum DeathMessageType
{
	None = 0,
	Zombie = 1,
	
    Skeleton = 2,
    Ghost = 3,
	Gargoyle = 4,
    Mummy = 5,
    Werewolf = 6,

	Spider = 7,
	CaveSpider = 8,
	Ghast = 9,
	MotherTerror = 10,
	ParasiteTerror = 11,
	
	Reverser = 12,
	Berserker = 13,
	Dullahan = 14,
	HellChariot = 15,
	Anubisand = 16,

	SpellZombie = 17,
	WickedHermitZombie = 18,
	ShikaisenZombie = 19,
	EmperorZombie = 20,
	
	MutantZombie = 59,
	Imp = 60,
	ReverseSatellite = 61,
	SkeletonHorse = 62,
	DullahanHead = 63,
	SoulSand = 64,
	SkeletonWarrior = 65,
	
	Nightmare = 100,
	Dancing = 101,
	Crusher = 102,
	
	ChessVillager = 200
}

enum EnemyType
{
	None = 0,
	Zombie = 1,
	LeatherCappedZombie = 2,
	IronHelmetedZombie = 3,
	FlagZombie = 4,
	
	Skeleton = 5,
	Ghost = 6,
	Gargoyle = 7,
	Mummy = 8,
	Werewolf = 9,
	
	Spider = 10,
	CaveSpider = 11,
	Ghast = 12,
	MotherTerror = 13,
	ParasiteTerror = 14,
	
	Reverser = 15,
	Berserker = 16,
	Dullahan = 17,
	HellChariot = 18,
	Anubisand = 19,
	
	ReflectionBarrierZombie = 20,
	SpellZombie = 21,
	WickedHermitZombie = 22,
	ShikaisenZombie = 23,
	EmperorZombie = 24,
	
	ZombieUFO,
	
	MutantZombie = 63,
	Imp = 64,
	ReverseSatellite = 65,
	SkeletonHorse = 66,
	DullahanHead = 67,
	SoulSand = 68,
	SkeletonWarrior = 69,
	SkeletonMage = 70,
	Pot = 71,
}

enum ChessAttribute
{
	None,
	Attack,
	Health,
	MirrorShield,
	Pounce,
	Taunt,
	Stealth
}
enum ChessCardIndex
{
	Neutral,
	Taboo,
	Command,
	Mechanist,
	Warlock,
	Dullahan,
	Druid,
	Archer,
	Prophet,
	Priest,
	Warrior,
	Dryad
}
enum ChessTarget
{
	None,
	AttackTarget,
	Self,
	
	Heroes,
	Familiars,
	Characters,
	
}
enum ChessTargetModifier
{
	All,
	Self,
	Enemy,
	Other,
	Surrounding,
	VerticallyAdjacent,
	Ahead,
	Chosen
}
enum ChessType
{
	None,
	Dispenser,
	Furnace,
	Obsidian,
	MineTNT,
	SmallDispenser,
	MoonlightSensor,
	Glowstone,
	Impiston,
	TNT,
	SoulForge,
	Silvenser,
	Magichest,
	LilyPad,
	Drivenser,
	GravityBlock,
	VortexHopper,
	Pistenser,
	Totenser,
	DreamCrystal,
	DreamSilk,
	WoodenDropper,
	SpikeBlock,
	StoneDropper,
	ThunderDrum,
	GoldenApple,
	TeslaCoil,
	StoneFence,
	GiantBowl,
	NoteBlock,
	GravitationBomb,
	Doublenser,
	Devourer,
	Length
}
enum ChessHeroType
{
	Villager,
	SteveUnknown,
	Steve,
	Orant,
	Cuerzor,
	Artice,
	Megotten,
	Agerz,
	Warphas,
	Anna,
	Plancess,
	Length
}
enum ChessHeroClass
{
	Mechanist,
	Warlock,
	Dullahan,
	Druid,
	Archer,
	Prophet,
	Priest,
	Warrior,
	Dryad
}
enum ChessAbility
{
	MirrorShield,
	Pounce
}
enum ChessSpellTarget
{
	None,
	Place,
	FriendlyFamiliar,
	AllFamiliar,
	EnemyFamiliar
}
enum ChessAffixes
{
	Pounce,
	Taunt,
	Stealth,
	Nocturnal,
	Infiltration,
	SpecialAttack,
	Aquatic,
	Terrestrial,
	Amphibious,
	Startup,
	Deathwords,
	Freeze,
	Seal,
	Petrify,
	MirrorShield,
	Length
}
enum ChessLocationDirection
{
	FrontToRear,
	RearToFront
}
enum ChessLocationPriority
{
	None,
	Danger
}
enum ChessRace
{
	None,
	Mech,
	Undead,
	Beast,
	Insect
}
enum ChessAdvice
{
	Unknown,
	NeedOneTurnPreparation,
	JobsDone,
	ChooseYourPlace,
	ChooseAnEmptyPlace,
	ChooseAFamiliar,
	ChoossAHero,
	ChooseAnEnemy,
	ChooseAFriendly,
	ChooseAnEnemyFamiliar,
	ChooseAFriendlyFamilar,
	Aquatic,
	Terrestrial,
	NoTarget,
	InvaildTarget,
	NotEnoughEnergy,
	NeedReloading,
	UnableAttack,
	Immovable,
	OutOfRange,
	Frozen,
	Petrified,
	MirrorShielded,
	Stealth,
	Immune,
	NoAttack,
	BehindTaunt,
	HeroPowerOnce
}