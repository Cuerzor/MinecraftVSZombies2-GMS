if MainMenu.dark{
    image_index=2
}

stop = instance_exists(FirstDialog) or instance_exists(SecondDialog)

clickable = MainMenu.dark=0 and !stop