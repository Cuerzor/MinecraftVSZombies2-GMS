var numerator,denominator,result;
numerator = argument0;
denominator = argument1;
result = 0;

if (numerator >= denominator){
    result += (numerator div denominator)
    numerator -= denominator * (numerator div denominator)
}
result += (random(1) <= numerator/denominator);

return result;
