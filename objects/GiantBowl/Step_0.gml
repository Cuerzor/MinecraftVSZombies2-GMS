event_inherited()

if stopped exit;

nobean = store >=5

if !is_time_stopping(){
	progress += store/4+0.75
	if progress >= 4500{
		progress-=4500
		instance_create_depth(x,y,-720,StarShard)
	}
}

if bean=1 {
    bean=0
    store += 1
}
if store <=0 progress = 0
angle += 10
angle = angle mod 360
dis_a += 0.1
dis_a = dis_a mod (2*pi)
private_white_alpha = (sin(power(progress/600,3))+1)/2 * (progress-2250)/4500
if store <=0 or progress<2250 private_white_alpha=0

private_white_alpha= max(private_white_alpha,0)