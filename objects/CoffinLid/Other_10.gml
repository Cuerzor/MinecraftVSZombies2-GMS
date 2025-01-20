/// @description 出棺
if handed=0{
    owner=enemy_create(x-16,y+8,1)
    owner.row=row
    owner.charmed = charmed
    owner.mind_clearable = mind_clearable
    owner.controller = controller
	with owner{
		position_init(other.z,other.height)
	}
    handed=1
    type=2
    with coffinRoom{
		coffinLid=-4
	}
    coffinRoom=-4
}