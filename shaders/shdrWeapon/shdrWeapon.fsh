//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float Command;
uniform float WhiteAlpha;
uniform float MagentaAlpha;
uniform float BlackAlpha;

void main()
{
    vec4 col = texture2D( gm_BaseTexture, v_vTexcoord );
	
	if(Command >= 1.0)
	{
	    float _texGray = dot(col.rgb, vec3(0.5, 0.5, 0.5));
	    col.rgb = vec3(_texGray, _texGray, _texGray);
	}
	
	col.r = 1.0 * MagentaAlpha + col.r * (1.0 - MagentaAlpha);
	col.g = col.g * (1.0 - MagentaAlpha);
	col.b = 1.0 * MagentaAlpha + col.b * (1.0 - MagentaAlpha);
	//col.a = col.a + (1.0 - col.a) * MagentaAlpha;
	
	col.r = col.r * (1.0 - BlackAlpha);
	col.g = col.g * (1.0 - BlackAlpha);
	col.b = col.b * (1.0 - BlackAlpha);
	//col.a = col.a + (1.0 - col.a) * BlackAlpha;
	
	col.r = 1.0 * WhiteAlpha + col.r * (1.0 - WhiteAlpha);
	col.g = 1.0 * WhiteAlpha + col.g * (1.0 - WhiteAlpha);
	col.b = 1.0 * WhiteAlpha + col.b * (1.0 - WhiteAlpha);
	//col.a = col.a + (1.0 - col.a) * WhiteAlpha;
	
	gl_FragColor = v_vColour * col;
}
