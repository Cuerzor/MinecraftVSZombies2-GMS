var i,j;
with Character{
    for(i = 0;i<=maxNumber - 1;i+=1){
        if chr_order[i] = argument0{
            for(j = i-1; j>=0; j-=1){
                chr_order[j+1]= chr_order[j]
            }
            chr_order[0]= argument0
            break;
        }
    }
}
