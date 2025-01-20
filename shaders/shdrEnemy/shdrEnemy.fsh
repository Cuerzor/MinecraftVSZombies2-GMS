//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float RedAlpha;
uniform float GreenAlpha;
uniform float BlueAlpha;
uniform float MagentaAlpha;

void main()
{
    vec4 col = texture2D( gm_BaseTexture, v_vTexcoord );

	col.r = 1.0 * MagentaAlpha + col.r * (1.0 - MagentaAlpha);
	col.g = col.g * (1.0 - MagentaAlpha);
	col.b = 1.0 * MagentaAlpha + col.b * (1.0 - MagentaAlpha);
	
	col.r = col.r * (1.0 - GreenAlpha);
	col.g = 1.0 * GreenAlpha + col.g * (1.0 - GreenAlpha);
	col.b = col.b * (1.0 - GreenAlpha);
	
	col.r = col.r * (1.0 - BlueAlpha);
	col.g = col.g * (1.0 - BlueAlpha);
	col.b = 1.0 * BlueAlpha + col.b * (1.0 - BlueAlpha);
	
	col.r = 1.0 * RedAlpha + col.r * (1.0 - RedAlpha);
	col.g = col.g * (1.0 - RedAlpha);
	col.b = col.b * (1.0 - RedAlpha);
	
	gl_FragColor = v_vColour * col;
}
