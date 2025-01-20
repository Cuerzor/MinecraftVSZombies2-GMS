//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec2 uv;
uniform float seed;

// noise
float noise(vec2 pos)
{
	return fract( sin( dot(pos*0.001 ,vec2(24.12357, 36.789) ) + seed) * 12345.123);	
}

void main()
{
    vec2	pos = v_vTexcoord.xy * uv;		
	float	c = noise(pos);
	gl_FragColor = vec4(c, c, c, 1.0);
}
