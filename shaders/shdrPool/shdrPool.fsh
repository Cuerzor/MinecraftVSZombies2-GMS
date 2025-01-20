
//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec2 warp_Offset;

const float pai = 3.14159;

float Parabola(float value, float h, float k)
{
	float c = - k / pow(h, 2.0);
	return c * pow(value - h, 2.0) + k;
}

float saturate(float value)
{
	return clamp(value, 0.0, 1.0);
}

void main()
{
	vec2 coord = v_vTexcoord;
	
	float warp_size = 1.0 / 32.0;
	vec2 warp = vec2(sin(coord.y * 12.0 * pai) * sin(warp_Offset.x) * warp_size, 
					sin(coord.x * 12.0 * pai) * sin(warp_Offset.y) * warp_size);
	warp.x *= saturate(Parabola(coord.x, 0.5, 1.0));
	warp.y *= saturate(Parabola(coord.y, 0.5, 1.0));
	
	
					
	coord += warp;
	
    gl_FragColor = v_vColour * texture2D( gm_BaseTexture, coord );
}
