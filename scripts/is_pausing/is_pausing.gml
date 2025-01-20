var result = false;
with LevelMain{
	if (death or pausing or choosing) and other.pausable
		result = 1
}
return result ;
