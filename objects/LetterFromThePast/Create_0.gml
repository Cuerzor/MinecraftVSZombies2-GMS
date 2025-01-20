alpha=0
quit=0
timeDistance=current_year-2016
if current_month<5 or (current_month=5 and current_day<20){
    timeDistance-=1
}
save_write_users(UsersSave.TimeRoad,1)