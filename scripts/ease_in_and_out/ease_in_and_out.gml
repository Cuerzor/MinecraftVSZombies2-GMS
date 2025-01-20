/// @param amount

var result,amount;
amount = argument0;
if (amount<=0.5) 
{
    result = 2 * sqr(amount);
}
else
{
    result = 1 - 2*sqr(1-amount);
}
return result;
