

globalvar usersPath,userPath;
usersPath = ""
userPath = ""

enum game_mode{
	PVE,
	PVP
}

enum game_difficulty{
	Easy,
	Normal,
	Hard
}

global.Version = "0.14.0 Beta"

save_load_users()
save_load_user()

var noticed;
noticed=save_read_users(UsersSave.TimeRoad,0)

if date_compare_datetime(date_current_datetime(),date_create_datetime(2021,5,20,0,0,0))=1 and !noticed{
    room_goto(roomLetter)
}else{
    room_goto(roomLogo)
}