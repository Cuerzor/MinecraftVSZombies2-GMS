event_inherited()
type=1
page = 0
pointing = 0
var allow1,allow2,allow,i;
    allow=0
    allow1=0
    allow2=0
    for (i=5;i<=12;i+=1) if get_level_cards(i)>=1 allow1=1
    for (i=0;i<16;i+=1) if global.Taboo[i]=1 allow2=1
    if allow1 or allow2 allow=1

    if allow{
        with (instance_create_depth(218-20,507-15,0,PageButton))
		{
			turnto=-1
			page_type=1
		}
        with (instance_create_depth(218,507-15,0,PageButton))
		{
			turnto=1
			page_type=1
		}
        
    }

