text_gradual = 0;
text_length = 0;
text_gradual_speed = 0;
instance_create_depth(0,0,-830,SpeechBubble)

alarm[0]=-1
if room=roomStore alarm[2]=600
goods=0
OrderAdd=-1
Falling=0
depth=-750
click_to_continue = 1

maxNumber=32

background_sprite = noone;
background_alpha = 0;
showing_background = false;

enum CharacterItem
{
	None = 0,
	Newspaper = 1,
	Chisel = 2,
	BrokenBeads = 3
}

is_showing_item = false;
item_showing = CharacterItem.None;
item_hpos = 0;
item_vpos = 0;
item_scale = 0;

enum CharacterType
{
	NooneBottom = -3,
	Noone = -2,
	Self = -1,
	Villager = 0,
	Orant = 1,
	Doremy = 2,
	Tokiko = 3,
	Raiko = 4,
	Wakasagihime = 5,
	Cuerzor = 6,
	Sekibanki = 7,
	Seija = 8,
	Kagerou = 9,
	Nazrin = 10,
	Shou = 11,
	Miko = 12,
	Futo = 13,
	Toziko = 14,
	Seiga = 15,
	Marisa = 16,
	SeigaWithoutChisel = 17,
	Akyuu = 18,
	YoshikaWounded = 19,
	Mamizou = 20
}
var i;
chr_number=0        //人物的数量

for (i=0;i<=maxNumber-1;i+=1){
chr_order[i]=i
chr_exists[i]=false //人物是否存在

chr_image[i]=0      //人物的表情
chr_position[i]=-1  //人物的位置
chr_x[i]=0          //人物的X值
chr_y[i]=0          //人物的Y值
chr_alpha[i]=1      //人物的不透明度
chr_saying[i]=false //人物是否在说话
chr_xscale[i]=1
chr_stat[i]=0       //人物的状态


//0:入场
//1:在场
//2:离场
//3:倒下

chr_relative_x[i]=0
chr_relative_y[i]=0
}
chr_sprite[0] = sprVillager
chr_sprite[1] = sprOrant
chr_sprite[2] = sprDoremy
chr_sprite[3] = sprTokiko
chr_sprite[4] = sprRaiko
chr_sprite[5] = sprWakasagihime
chr_sprite[6] = sprCuerzor
chr_sprite[7] = sprSekibanki
chr_sprite[8] = sprSeija
chr_sprite[9] = sprKagerou
chr_sprite[10] = sprNazrin
chr_sprite[11] = sprShou
chr_sprite[12] = sprMiko
chr_sprite[13] = sprFuto
chr_sprite[14] = sprToziko
chr_sprite[15] = sprSeiga
chr_sprite[16] = sprMarisa
chr_sprite[17] = sprSeigaWithoutChisel
chr_sprite[18] = sprAkyuu
chr_sprite[19] = sprYoshikaWounded
chr_sprite[20] = sprMamizou

showBubble=false    //是否显示对话气泡
bubble_x=0          //对话气泡的X值
bubble_y=0          //对话气泡的Y值
bubble_xscale=0
bubble_yscale=0
bubble_image=0      //对话气泡的样式
bubble_position=-1
talking = 0

interval_timer = 300
saying_timer = 0
txt=""
order=1
place=-4
time=-4
position=-4
persistent=1

character_init()