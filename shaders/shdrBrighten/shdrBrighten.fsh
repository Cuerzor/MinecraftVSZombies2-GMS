//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec4 Color;

void main()
{
    vec4 col = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	
	float red = max(Color.r * Color.a, col.r);
	float green = max(Color.g * Color.a, col.g);
	float blue = max(Color.b * Color.a, col.b);
	gl_FragColor = vec4(red, green, blue, col.a);
}
