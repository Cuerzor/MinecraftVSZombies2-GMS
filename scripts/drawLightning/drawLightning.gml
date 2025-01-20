{
  if (argument4 < 40) {//40һֱˣԶֵԸоֵһȽϺʡ
    draw_line_width(argument0,argument1,argument2,argument3,1.5);
  }
  else {
  var mid_x;
  var mid_y;
  mid_x = (argument2+argument0)/2;
  mid_y = (argument3+argument1)/2;
    mid_x+=(random_range(0,1)-0.5)*argument4;
    mid_y += (random_range(0,1)-0.5)*argument4;
    drawLightning(argument0,argument1,mid_x,mid_y,argument4/2);
    drawLightning(argument2,argument3,mid_x,mid_y,argument4/2);
  }
}
